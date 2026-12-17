# AGENTS.md

Infra-only repo for the supply-chain-ops project. No application code, tests, or lint tooling here.

## Structure

- `docker-compose.yml` — currently defines only a Postgres 17 service (`postgres:17`, container `supply-chain-postgres`), with a named volume `postgres_data` for persistence.
- `postgres/init.sql` — empty placeholder; intended for first-boot schema init (mounted via docker-entrypoint-initdb.d when wired up).
- `nginx/nginx.conf`, `redis/redis.conf`, `scripts/init.sh` — empty placeholders, not yet used by compose.
- `.env` supplies `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_PORT` (copy from `.env.example`). `.env` is gitignored — never commit it.

## Commands

- Start/stop infra: `docker compose up -d` / `docker compose down`
- Reset DB state (destructive): `docker compose down -v` removes `postgres_data`
- Connect: `psql -h localhost -p $POSTGRES_PORT -U $POSTGRES_USER -d $POSTGRES_DB`

## Gotchas

- compose requires `.env` to exist (vars have no defaults); the stack fails to start without it.
- Sibling app repos live under `../` — application env/connection settings must match the ports and credentials defined here.
