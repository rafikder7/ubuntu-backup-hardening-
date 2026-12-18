#!/usr/bin/env bash
set -euo pipefail

# backup.sh - Backup MariaDB database and Nginx web files.
# Safe defaults: fails fast, clear paths, retention cleanup.

DB_NAME="${DB_NAME:-company_db}"
BACKUP_DIR="${BACKUP_DIR:-$HOME/linux-admin-lab/backups}"
WEB_SRC="${WEB_SRC:-/var/www/html}"
RETENTION_DAYS="${RETENTION_DAYS:-7}"
DATE="$(date +%F_%H-%M-%S)"

mkdir -p "$BACKUP_DIR"

# 1) MariaDB dump. In production, use /root/.my.cnf or a least-privilege backup user.
mariadb-dump --databases "$DB_NAME" > "$BACKUP_DIR/db_${DB_NAME}_${DATE}.sql"

# 2) Archive web root.
tar -czf "$BACKUP_DIR/web_${DATE}.tar.gz" -C "$(dirname "$WEB_SRC")" "$(basename "$WEB_SRC")"

# 3) Remove old backups.
find "$BACKUP_DIR" -type f \( -name "db_*.sql" -o -name "web_*.tar.gz" \) -mtime +"$RETENTION_DAYS" -delete

echo "Backup OK: $DATE"
echo "DB:  $BACKUP_DIR/db_${DB_NAME}_${DATE}.sql"
echo "WEB: $BACKUP_DIR/web_${DATE}.tar.gz"
