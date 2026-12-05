#!/bin/bash

set -e

cd "$(dirname "$0")/.."

mkdir -p backups

cp db.sqlite3 backups/db_$(date +%Y-%m-%d_%H-%M-%S).sqlite3

echo "Database backup completed successfully!"
