# Curio Supabase local development

The first migration implements the data model and the database-side join, deadline and read boundaries. The second adds anonymous test profiles, a public-invitation feed, authenticated photo uploads, publish/join RPCs, and revision-checked canvas edits. Both are deployed to the designated Curio test project. See the [schema specification](../docs/backend/Curio_Supabase_Schema_2026-12-03.md).

## Start locally

Use the official Supabase CLI 3.5.0 or a verified compatible version. The Apple Silicon development run used the CLI's experimental native runtime, which does not require Docker. The developer-local executable at `supabase/.tools/supabase` is ignored by Git. If using a globally installed CLI, substitute `supabase` for that path.

```sh
export DO_NOT_TRACK=1 SUPABASE_EXPERIMENTAL_STACK=1
supabase/.tools/supabase stack start --runtime native --preparation on-demand
```

Start on an empty local database to replay migrations. For a disposable local stack already used with earlier migration contents, `supabase/.tools/supabase db reset` replays from scratch and removes local test rows.

## Run database acceptance

```sh
python3 supabase/tests/initial_backend.py --psql /path/to/local/psql
```

The native runtime downloads a bundled `psql` under its local PostgreSQL cache. The runner defaults to the disposable local database at `127.0.0.1:54322`; use `--url` for another local port. Each run inserts synthetic profiles and rows. It uses two concurrent PostgreSQL connections for the last-seat race and the authenticated role plus test JWT subject for SQL and Storage RLS assertions.

## Hosted test rollout

Use a separately identified Supabase test project and authorized scoped account. Verify the linked project reference and preview pending migrations before applying. Apply the migration only, then verify the remote migration history and repeat the focused checks with real test Auth sessions and HTTP downloads. The local runner is intentionally local-only. It does not provision hosted users.

## Test app scope

Normal launch connects to the hosted Curio test project with a public client key. The signed-in phone keeps its email session in Keychain. Opening or returning from the background waits for the current profile, feed, member interiors and photos. The app polls again three seconds after each refresh while active and reuses complete sealed interiors between foreground checks. Pass `-CurioLocalDemo` as an Xcode launch argument to use the earlier on-device fixtures and saved files.

The cloud test covers public invitations, following, adjacent layer moves and ten provisioned tester personas. See the [current Debug account switcher](../README.md#current-native-app--december-11-2026). Private invites, server-rendered cover collages, archive file rendering/export and TestFlight distribution are separate implementation work. After the deadline members can still read the stored journal.

To exercise real Auth, REST and Storage locally, enable anonymous Auth in the local stack and run:

```sh
CURIO_TEST_PUBLISHABLE_KEY=<local-publishable-key> python3 supabase/tests/phone_sync.py /path/to/fixture.jpg
```

For the physical acceptance test, run the same connected Xcode build on two iPhones. On phone A publish a photo invitation. On phone B open Discover, wait for that invitation, and join with a second photo. Open the journal on both, add a mark on A and a different mark on B, and check both marks and both photos after a refresh interval. Test an unjoined account separately to check that it sees the invitation cover.

## Following directory (Round 2.9)

The follow directory and mutation migration `20261206150000_curio_following.sql` passed on the local test database. The [December 6 deployment record](../VERSION_HISTORY.md#2026-12-06--repair-hosted-profile-save) confirms application to the hosted test project. The directory returns only authenticated profile IDs, display names and the caller’s relationship state, with up to 50 results. Run `supabase/tests/following.sql` with local `psql` after applying the migration to verify access, search and follow/unfollow. Its fixture rows roll back.

## Email accounts and profile (Round 2.10)

The connected build uses email and password sign-in. When Supabase requires signup confirmation, confirm via email and return to the app to sign in. Mine → Edit profile lets an account change its display name and choose or remove its avatar. The display name is not a unique sign-in identifier; the email remains private. The native app downsamples avatars before sending them to the account-scoped RPC.

The December 6 hosted test applied `20261206160000_curio_account_profile.sql` and verified a display name and JPEG avatar round trip. Confirmation email delivery and destination still need verification. Local HTTP signup, password sign-in, profile read/write and sign-out passed with local confirmation disabled. `supabase/tests/account_profile.sql` checks profile ownership and avatar behavior using rolled-back local fixtures. Existing anonymous test data is not transferred automatically to email accounts. The Week 12 peer-testing branch retains its previous auth flow.
