#!/bin/sh
set -eu
# Run from project root. Credentials are read inside the database container.
mkdir -p backups
stamp=$(date -u +%Y%m%dT%H%M%SZ)
docker compose exec -T db sh -c 'export MYSQL_PWD="$MYSQL_ROOT_PASSWORD"; exec mysqldump -u root --single-transaction --routines --triggers --events --hex-blob --source-data=2 bsr_system' > "backups/bsr-$stamp.sql"
test -s "backups/bsr-$stamp.sql"
gzip "backups/bsr-$stamp.sql"
echo "Backup created: backups/bsr-$stamp.sql.gz"
