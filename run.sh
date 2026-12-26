#!/usr/bin/env bash
# Start the BreezyStall stack. First run creates .env from .env.example —
# fill in JWT_SECRET, SUPER_ADMIN_EMAIL and SUPER_ADMIN_PASSWORD, then re-run.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  cp .env.example .env
  echo "Created .env — edit JWT_SECRET, SUPER_ADMIN_EMAIL and SUPER_ADMIN_PASSWORD, then run ./run.sh again."
  exit 1
fi

docker compose pull
docker compose up -d

cat <<EOF

BreezyStall is running:
  Landing page     http://localhost:${HTTP_PORT:-8080}
  Admin dashboard  http://localhost:${ADMIN_PORT:-8081}
  Tenant app       http://localhost:${TENANT_PORT:-8082}

Logs: docker compose logs -f
Stop: docker compose down
EOF
