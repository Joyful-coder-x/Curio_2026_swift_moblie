"""Run with python3 journal_stress.py /path/to/postgres/bin. No external DB."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory
from threading import Barrier
from time import perf_counter
from uuid import uuid4
import json
import os
import subprocess
import sys
import uuid


def exercise(run):
    def sql(query, user=None):
        if user is not None:
            query = f"set role authenticated; set request.jwt.claim.sub = '{auth[user]}'; " + query
        result = run("psql", "-XAtq", "-v", "ON_ERROR_STOP=1", "-c", query,
                     capture_output=True, check=False)
        if result.returncode:
            for reason in ("revision_conflict", "element_unavailable", "membership_required"):
                if "ERROR:  " + reason in result.stderr:
                    return reason
            raise RuntimeError(result.stderr)
        return result.stdout.strip()

    # Only the Supabase dependencies are stand-ins. Use unmodified Curio migrations.
    sql("""
        create role anon; create role authenticated; create role service_role;
        create schema auth; create table auth.users(id uuid primary key);
        create function auth.uid() returns uuid language sql stable as
            $$select current_setting('request.jwt.claim.sub',true)::uuid$$;
        create schema storage;
        create table storage.buckets(id text primary key,name text,public boolean,
            file_size_limit bigint, allowed_mime_types text[]);
        create table storage.objects(bucket_id text,name text,owner_id text);
    """)
    for path in sorted((Path(__file__).resolve().parents[1] / "migrations").glob("*.sql")):
        run("psql", "-Xq", "-v", "ON_ERROR_STOP=1", "-f", str(path))

    run("psql", "-Xq", "-v", "ON_ERROR_STOP=1", "-f", str(Path(__file__).with_name("follower_audiences.sql")))
    print("Follower and audience checks passed")
    auth, profiles, marks = [[uuid4() for _ in range(10)] for _ in range(3)]
    for i in range(10):
        sql(f"""insert into auth.users values ('{auth[i]}');
            insert into curio.profiles(id,auth_user_id,display_name)
            values ('{profiles[i]}','{auth[i]}','member{i}')""")
    journal = sql(f"select curio.publish_journal('{profiles[0]}','Stress','public','{{}}','0.jpg','cover.jpg')")
    for i in range(1, 9):
        sql(f"select curio.join_journal('{journal}','{profiles[i]}','{uuid4()}','{i}.jpg')")
    read = f"select public.curio_journal_interior('{journal}')"
    photos = json.loads(sql(read, 0))["photos"]
    assert len(photos) == 9
    anchor = photos[0]["id"]

    def edit(i, rev, action="save", actor=None, label=None):
        # All nine authors place a separate note on the same photo.
        payload = json.dumps(dict(id=str(marks[i]), author=str(profiles[i]),
                                  photoOwner=str(photos[0]["author_id"]),
                                  art={"note": {"text": label or f"{i}-{rev}"}}))
        return sql(f"""select public.curio_phone_edit('{journal}','{marks[i]}',
            '{anchor}','text',{rev},'{payload}','{action}')""", i if actor is None else actor)

    with ThreadPoolExecutor(max_workers=9) as pool:
        def wave(fn):
            gate = Barrier(9, timeout=15)

            def worker(i):
                gate.wait()
                return fn(i)
            return list(pool.map(worker, range(9)))

        def snapshot():
            views = wave(lambda i: sql(read, i))
            assert len(set(views)) == 1, "Readers diverged"
            rows = json.loads(views[0])["elements"]
            assert len({row["layer_order"] for row in rows}) == len(rows)
            return {row["id"]: row for row in rows}

        start = perf_counter()
        for rev in range(30):
            replies = wave(lambda i: edit(i, rev))
            assert replies == [str(rev + 1)] * 9, replies
        print(f"270 independent saves in {perf_counter()-start:.2f}s including psql startup")
        rows = snapshot()
        assert len(rows) == 9
        for i in range(9):
            row = rows[str(marks[i])]
            assert row["revision"] == 30 and row["payload"]["art"]["note"]["text"] == f"{i}-29"
        print("Nine readers agree on all nine notes and their order at revision 30")
        assert wave(lambda i: edit(i, 30, actor=(i+1) % 9)) == ["element_unavailable"] * 9
        assert edit(0, 30, actor=9) == "membership_required"
        assert snapshot() == rows
        print("Nine cross-author edits and one outsider rejected without mutation")
        replies = wave(lambda i: edit(0, 30, label=f"winner-{i}"))
        assert replies.count("31") == 1 and replies.count("revision_conflict") == 8, replies
        winner = snapshot()[str(marks[0])]
        assert winner["payload"]["art"]["note"]["text"] == f"winner-{replies.index('31')}"
        print("Same author, same version: one winner verified, eight conflicts")
        # Eight writers, with a ninth member polling during each wave.
        for rev in range(30, 40):
            results = wave(lambda i: sql(read, 0) if i == 0 else edit(i, rev))
            assert results[1:] == [str(rev + 1)] * 8
            observed = json.loads(results[0])["elements"]
            assert len(observed) == 9
            for row in observed:
                i = marks.index(uuid.UUID(row["id"]))
                if i:
                    assert row["revision"] in (rev, rev + 1)
                    assert row["payload"]["art"]["note"]["text"] == f"{i}-{row['revision'] - 1}"
        rows = snapshot()
        assert all(rows[str(marks[i])]["revision"] == 40 for i in range(1, 9))
        print("80 saves with ten overlapping read attempts: consistent payloads and versions")
        actions = ["delete", "front", "back"] * 3
        assert wave(lambda i: edit(i, 31 if i == 0 else 40, actions[i])) == ["32"] + ["41"] * 8
        final = snapshot()
        assert set(final) == {str(marks[i]) for i in range(9) if actions[i] != "delete"}
        assert max(final[str(marks[i])]["layer_order"] for i in (2,5,8)) < min(
            final[str(marks[i])]["layer_order"] for i in (1,4,7))
        assert edit(0, 31) == "element_unavailable"
        print("Three deletes, three front, three back: all readers agree on six notes, no resurrection")
        race = wave(lambda i: edit(1, 41, "delete" if i % 2 else "save", label=f"race-{i}"))
        assert race.count("42") == 1, race
        deleted = race.index("42") % 2 == 1
        assert race.count("element_unavailable" if deleted else "revision_conflict") == 8
        final = snapshot()
        assert (str(marks[1]) not in final) == deleted
        if not deleted:
            assert final[str(marks[1])]["payload"]["art"]["note"]["text"] == f"race-{race.index('42')}"
        print("Delete vs save: one winner, eight rejected. Winner:", "delete" if deleted else "save")


def main():
    if not __debug__:
        raise RuntimeError("Tests require Python assertions")
    binaries = Path(sys.argv[1]).resolve()
    with TemporaryDirectory(prefix="curio-stress-", dir="/tmp") as directory:
        env = {k: v for k, v in os.environ.items() if not k.startswith("PG")}
        env.update(PGHOST=directory, PGPORT="55489", PGUSER="postgres", PGDATABASE="postgres",
                   PGOPTIONS="-c statement_timeout=10000", LC_ALL="C")

        def run(program, *args, check=True, **kwargs):
            return subprocess.run([str(binaries / program), *args], env=env, text=True,
                                  check=check, timeout=45, **kwargs)

        data = directory + "/data"
        run("initdb", "-D", data, "-U", "postgres", "-A", "trust", "--no-locale", "-E", "UTF8",
            stdout=subprocess.DEVNULL)
        run("pg_ctl", "-D", data, "-l", directory + "/server.log",
            "-o", f"-k {directory} -h '' -p 55489", "-w", "start")
        try:
            exercise(run)
        finally:
            run("pg_ctl", "-D", data, "-m", "fast", "-w", "stop")


if __name__ == "__main__":
    main()
