# AGENTS.md

Runtime stack for BreezyStall — compose-only, no application code. Pulls prebuilt
images from GHCR (`ghcr.io/hodorr54/...`); nothing is built here.

## Structure

- `docker-compose.yml` — postgres:17 + backend + admin-dashboard + tenant-app +
  landing (all GHCR images) + nginx reverse proxy.
- `nginx/nginx.conf` — three server blocks: `:8080` landing, `:8081` admin
  dashboard, `:8082` tenant app. Each proxies `/api/` to `backend:8080`, so
  frontends use same-origin API calls (`VITE_API_BASE_URL` empty).
- `.env.example` — all vars the backend requires (empty `${VAR}` placeholders
  in `application.yml` fail startup if absent). `.env` is gitignored.
- `run.sh` — creates `.env` from the example on first run, pulls images,
  starts the stack.

## Commands

- Run: `./run.sh` (or `docker compose up -d` once `.env` exists)
- Logs: `docker compose logs -f`
- Stop: `docker compose down` (`-v` also deletes all data)

## Gotchas

- GHCR packages are private by default — `docker login ghcr.io` (PAT with
  `read:packages`) is required before `docker compose pull` works.
- Backend env comes from `env_file: .env`; compose overrides only
  `DB_HOST=postgres` / `DB_PORT=5432` so it reaches the compose Postgres.
- Frontend images must listen on port 80 and serve SPA fallback; landing must
  listen on 3000 and honor `BACKEND_URL`.
- Postgres data lives in the `postgres_data` volume (project-prefixed name
  `breezystall-infra_postgres_data` — same volume the backend's local
  `docker/docker-compose.yml` uses via `external: true`, so dev data is shared).
