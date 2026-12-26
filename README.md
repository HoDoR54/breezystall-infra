# BreezyStall Infra

Runtime stack for BreezyStall: Postgres, backend API, and the three frontends
behind a single nginx. All application images come from GHCR
(`ghcr.io/hodorr54/...`) — nothing is built here.

## Run

```bash
./run.sh
```

First run copies `.env.example` to `.env` — fill in `JWT_SECRET`,
`SUPER_ADMIN_EMAIL`, and `SUPER_ADMIN_PASSWORD`, then run `./run.sh` again.

## URLs

| App            | URL                          |
| -------------- | ---------------------------- |
| Landing page   | http://localhost:8080        |
| Admin dashboard| http://localhost:8081        |
| Tenant app     | http://localhost:8082        |

Ports are configurable via `HTTP_PORT`, `ADMIN_PORT`, `TENANT_PORT` in `.env`.
Each port proxies `/api/` to the backend, so the frontends use same-origin
API calls — no extra configuration needed.

## Commands

```bash
docker compose logs -f      # follow logs
docker compose down         # stop (data persists in the postgres_data volume)
docker compose down -v      # stop and DELETE all data
docker compose pull && docker compose up -d   # update to latest images
```

## Requirements

- Docker with the compose plugin
- If the GHCR packages are private: `docker login ghcr.io` first
  (GitHub → Settings → Developer settings → Personal access tokens,
  `read:packages` scope)
