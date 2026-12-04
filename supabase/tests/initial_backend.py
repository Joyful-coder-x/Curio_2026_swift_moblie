"""Exercise the first migration against a disposable local Supabase database."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import subprocess
from threading import Barrier
import uuid
from urllib.parse import urlparse


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--psql", default="psql")
    parser.add_argument("--url", default="postgresql://postgres:postgres@127.0.0.1:54322/postgres")
    args = parser.parse_args()
    if urlparse(args.url).hostname not in {"localhost", "127.0.0.1", "::1"}:
        parser.error("These fixtures must run against a disposable local database.")

    def sql(statement, error=None):
        result = subprocess.run(
            [args.psql, args.url, "-XAtq", "-v", "ON_ERROR_STOP=1", "-c", statement],
            text=True, capture_output=True, check=False,
        )
        if error:
            assert result.returncode and error in result.stderr, result.stderr
        else:
            assert result.returncode == 0, result.stderr
        return result.stdout.strip()

    run = uuid.uuid4()
    identities = [(uuid.uuid4(), uuid.uuid4()) for _ in range(11)]
    profile = [entry[1] for entry in identities]
    for index, (auth, actor) in enumerate(identities, 1):
        sql(f"""
            insert into auth.users(id, email) values ('{auth}', 'tester{index}-{run}@example.test');
            insert into curio.profiles(id, auth_user_id, display_name)
              values ('{actor}', '{auth}', 'tester{index}');
        """)
    sql(f"""insert into curio.follows
             select '{profile[0]}', id from curio.profiles
             where id in ({','.join(f"'{member}'" for member in profile[1:])});""")

    def publish(suffix, visibility="public"):
        return sql(f"""select curio.publish_journal('{profile[0]}', 'A test prompt',
            '{visibility}', '{{}}', '{run}/{suffix}/creator.jpg', '{run}/{suffix}/cover.jpg');""")

    def join(journal, index, operation):
        return f"""select curio.join_journal('{journal}', '{profile[index]}',
            '{operation}', '{run}/{journal}/{index}.jpg');"""

    journal = publish("open")
    assert sql(f"""select closes_at - published_at from curio.journals where id = '{journal}'""") == "01:00:00"
    for index in range(1, 8):
        sql(join(journal, index, uuid.uuid4()))

    competitors = [(index, uuid.uuid4()) for index in (8, 9)]
    start = Barrier(2)

    def compete(entry):
        start.wait()
        statement = join(journal, *entry)
        return subprocess.run(
            [args.psql, args.url, "-XAtq", "-v", "ON_ERROR_STOP=1", "-c", statement],
            text=True, capture_output=True, check=False,
        )

    with ThreadPoolExecutor(max_workers=2) as executor:
        outcomes = list(executor.map(compete, competitors))
    winners = [index for index, result in enumerate(outcomes) if result.returncode == 0]
    assert len(winners) == 1, [result.stderr for result in outcomes]
    winner = winners[0]
    assert "journal_full" in outcomes[1 - winner].stderr, outcomes[1 - winner].stderr
    assert sql(join(journal, *competitors[winner])) == outcomes[winner].stdout.strip()
    assert sql(f"""select count(*) from curio.contributions where journal_id = '{journal}'""") == "9"
    print("PASS: last-seat race and idempotent retry", flush=True)

    expired = publish("expired")
    element = uuid.uuid4()
    sql(f"""insert into curio.canvas_elements
        (id, journal_id, author_id, kind, layer_order, payload)
        values ('{element}', '{expired}', '{profile[0]}', 'text', 1, '{{"text":"before"}}');
        update curio.canvas_elements set payload = '{{"text":"edited"}}', revision = 2
          where id = '{element}';""")
    # Age the fixture by a full hour without changing the production clock.
    sql(f"""update curio.journals set published_at = statement_timestamp() - interval '1 hour',
        closes_at = statement_timestamp() where id = '{expired}';""")
    sql(join(expired, 1, uuid.uuid4()), error="journal_closed")
    sql(f"""update curio.canvas_elements set revision = 3 where id = '{element}'""",
        error="journal_closed")
    print("PASS: one-hour deadline and archived write rejection", flush=True)

    private = publish("private", "private")

    def read_as(index, query, error=None):
        return sql(f"""set role authenticated;
          set request.jwt.claim.sub = '{identities[index][0]}';
          {query}""", error)

    cover = f"{run}/open/cover.jpg"
    collage = f"{run}/open/collage.jpg"
    archived = f"{run}/expired/archive.pdf"
    sql(f"""update curio.journal_covers set member_collage_path = '{collage}', member_collage_version = 9
        where journal_id = '{journal}';
      insert into curio.journal_archives values ('{expired}', 'ready', 'pdf', '{archived}', now(), 'test');
      insert into storage.objects(bucket_id, name) values
        ('curio-media', '{cover}'), ('curio-media', '{collage}'), ('curio-media', '{archived}');""")
    assert read_as(10, f"select invitation_path from public.curio_invitation('{journal}');") == cover
    assert read_as(10, f"select count(*) from public.curio_invitation('{private}');") == "0"
    assert read_as(10, f"select public.curio_journal_interior('{journal}') is null;") == "t"
    assert read_as(10, f"select public.curio_journal_interior('{expired}') is null;") == "t"
    assert read_as(0, f"select public.curio_journal_interior('{expired}') is not null;") == "t"
    read_as(10, "select * from curio.contributions;", error="permission denied")
    objects = f"select name from storage.objects where bucket_id = 'curio-media' and name like '{run}/%' order by name;"
    assert read_as(10, objects).splitlines() == [cover]
    assert set(read_as(0, objects).splitlines()) == {cover, collage, archived}
    assert read_as(10, f"select public from storage.buckets where id = 'curio-media';") in {"f", ""}
    print("PASS: visitor cover, private invite, member interior, and storage isolation", flush=True)


if __name__ == "__main__":
    main()
