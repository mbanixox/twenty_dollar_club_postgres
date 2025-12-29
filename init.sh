#!/bin/sh
set -e

# Ensure PGDATA directory exists
mkdir -p "$PGDATA"

# Fix permissions so postgres user can write
chown -R postgres:postgres /data

# Continue with normal postgres startup
exec docker-entrypoint.sh postgres
