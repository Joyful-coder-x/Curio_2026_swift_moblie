# Curio Supabase local development

The first migration implements the data model and the database-side join, deadline and read boundaries. See the [schema specification](../docs/backend/Curio_Supabase_Schema_2026-12-03.md). The iOS integration, upload verification endpoint, edit RPC, feed RPCs and rendering worker are follow-up implementation.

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
