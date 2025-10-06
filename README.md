# PostgreSQL Stack (Docker Compose)

This folder contains a self-contained PostgreSQL setup.

## Files/Dirs
- `docker-compose.yml` – Postgres + optional pgAdmin
- `.env` – credentials & ports
- `data/` – persistent database files (bind mount)
- `pgadmin-data/` – persistent pgAdmin data
- `init/` – SQL scripts executed on first container start
- `backups/` – backup files
- `scripts/backup.sh` – dump DB to `backups/`
- `scripts/restore.sh` – restore from a dump

## First-time setup
```bash
# create a shared network once (so your other stacks can connect)
docker network create appnet

# start Postgres (and pgAdmin)
docker compose up -d
```

## Connection string for other services (inside the appnet network)
```
postgresql://postgres:postgres@postgres:5432/appdb?schema=public
```
(Use the **service name** `postgres` as host)

## pgAdmin (optional)
Open http://localhost:5050, login with `PGADMIN_EMAIL` / `PGADMIN_PASSWORD` from `.env`,
then add a server with these values:
- Host: `postgres`
- Port: `5432`
- User: `POSTGRES_USER`
- Password: `POSTGRES_PASSWORD`

## Backups
```bash
# create a dump in backups/
./scripts/backup.sh

# restore from a dump
./scripts/restore.sh backups/appdb_YYYY-MM-DD_HHMMSS.sql.gz
```
