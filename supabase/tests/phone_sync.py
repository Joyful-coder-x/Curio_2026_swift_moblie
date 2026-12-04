"""Exercise the real Curio Auth, RPC and Storage HTTP flow on a disposable local stack."""
import argparse
import json
import os
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import urlparse
from urllib.request import Request, urlopen
import uuid


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("jpeg", type=Path)
    parser.add_argument("--url", default="http://127.0.0.1:54321")
    args = parser.parse_args()
    if urlparse(args.url).hostname not in {"localhost", "127.0.0.1", "::1"}:
        parser.error("This test creates synthetic journals and requires a disposable local stack.")
    key = os.environ["CURIO_TEST_PUBLISHABLE_KEY"]

    def request(path, body=None, auth=None, kind="application/json", status=200):
        headers = {"apikey": key}
        if auth:
            headers["Authorization"] = "Bearer " + auth
        if body is not None:
            headers["Content-Type"] = kind
            if kind == "application/json":
                body = json.dumps(body).encode()
        try:
            with urlopen(Request(args.url + path, data=body, headers=headers), timeout=30) as response:
                assert response.status == status, (path, response.status, status)
                data = response.read()
                if response.headers.get_content_type() == "application/json":
                    return json.loads(data)
                return data
        except HTTPError as error:
            detail = error.read().decode()
            assert error.code == status, (path, error.code, status, detail)
            return json.loads(detail)

    def rpc(name, args, token, status=200):
        return request("/rest/v1/rpc/" + name, args, token, status=status)

    def new_session():
        session = request("/auth/v1/signup", {}, status=200)
        return session["access_token"], session["user"]["id"]

    def upload(token, identity):
        path = f"{identity}/{uuid.uuid4()}.jpg"
        request("/storage/v1/object/curio-media/" + path, args.jpeg.read_bytes(),
                token, kind="image/jpeg")
        return path

    creator, creator_user = new_session()
    contributor, contributor_user = new_session()
    visitor, _ = new_session()
    creator_id = rpc("curio_phone_feed", {}, creator)["viewer"]
    contributor_id = rpc("curio_phone_feed", {}, contributor)["viewer"]
    first_photo = upload(creator, creator_user)
    publish = {"operation": str(uuid.uuid4()), "question": "Phone integration fixture",
               "theme": {}, "photo": first_photo}
    journal = rpc("curio_phone_publish", publish, creator)
    assert rpc("curio_phone_publish", publish, creator) == journal
    assert any(entry["id"] == journal for entry in rpc("curio_phone_feed", {}, contributor)["entries"])
    target = {"target": journal}
    cover = rpc("curio_invitation", target, visitor)
    assert cover[0]["invitation_path"] == first_photo
    assert rpc("curio_journal_interior", target, visitor) is None
    other_photo = upload(contributor, contributor_user)
    joined = rpc("curio_phone_join", {**target, "operation": str(uuid.uuid4()), "photo": other_photo}, contributor)
    storage = "/storage/v1/object/authenticated/curio-media/"
    assert request(storage + first_photo, auth=visitor) == args.jpeg.read_bytes()
    try:
        request(storage + other_photo, auth=visitor)
    except AssertionError as error:
        assert error.args[0][1] in {400, 403, 404}, error
    else:
        raise AssertionError("Visitor could download the contributor photo")

    def mark(owner, anchor):
        element = str(uuid.uuid4())
        return {**target, "element": element, "anchor": anchor, "element_kind": "text",
                "expected": 0, "action": "save", "mark": {
                    "id": element, "author": owner, "photoOwner": owner,
                    "art": {"note": {"text": "Hello", "style": "paper", "rect": [[0, 0], [12, 12]]}}
                }}

    owner_view = rpc("curio_journal_interior", target, creator)
    assert len(owner_view["photos"]) == 2
    assert request(storage + other_photo, auth=creator) == args.jpeg.read_bytes()
    first = mark(creator_id, owner_view["photos"][0]["id"])
    second = mark(contributor_id, joined)
    assert rpc("curio_phone_edit", first, creator) == 1
    assert rpc("curio_phone_edit", second, contributor) == 1
    assert rpc("curio_phone_edit", first, creator, status=400)["message"] == "revision_conflict"
    assert rpc("curio_phone_edit", first, contributor, status=400)["message"] == "element_unavailable"
    collaborator_view = rpc("curio_journal_interior", target, contributor)
    assert {entry["id"] for entry in collaborator_view["elements"]} == {first["element"], second["element"]}
    assert rpc("curio_phone_edit", {**second, "action": "delete", "expected": 1}, contributor) == 2
    assert len(rpc("curio_journal_interior", target, creator)["elements"]) == 1
    print("PASS: three anonymous sessions, publish retry, join, visitor and Storage permissions, independent edits, conflict and deletion.")


if __name__ == "__main__":
    main()
