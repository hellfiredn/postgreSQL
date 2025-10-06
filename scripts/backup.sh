#!/usr/bin/env bash
set -euo pipefail
# Load .env if present (for POSTGRES_USER/DB)
if [ -f .env ]; then
  set -o allexport
  source .env
  set +o allexport
fi

DB_USER="${POSTGRES_USER:-postgres}"
DB_NAME="${POSTGRES_DB:-appdb}"

mkdir -p backups
TS=$(date +%F_%H%M%S)
OUT="backups/${DB_NAME}_${TS}.sql.gz"

echo "Creating backup -> $OUT"
docker compose exec -T postgres pg_dump -U "$DB_USER" "$DB_NAME" | gzip > "$OUT"
echo "Done."
