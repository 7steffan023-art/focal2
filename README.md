Focalboard + Chat (Full Source Build)
====================================

This package contains a full-source build setup for Focalboard (Personal Server)
with an integrated simple chat feature (PostgreSQL backend).

How to build & run
------------------

1. Unzip the package and change into the directory:
   ```bash
   cd focalboard-chat
   ```

2. Build and run with Docker Compose:
   ```bash
   docker compose up --build -d
   ```

3. Open the app in your browser:
   http://localhost:8000

Notes
-----

- Database: PostgreSQL (the compose file spins up a postgres:15 container).
- The server reads DB config from the environment variable `DB_DATASOURCE`.
- Migrations are included in `server/services/sqlstore/migrations/` and are applied at startup by the server (basic approach in this simple setup).
- For production: configure TLS (reverse proxy), proper secrets, backups, and multi-instance pub/sub for websockets (Redis).
