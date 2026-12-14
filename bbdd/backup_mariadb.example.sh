#!/usr/bin/env bash
# Proposta millorada, no còpia del script desplegat. Executar com a root.
set -euo pipefail
umask 077
DB=mvp_db
DIR=/var/backups/mariadb
LOG=/var/log/mariadb_backup.log
install -d -m 700 "$DIR"
exec 9>"$DIR/.backup.lock"
flock -n 9 || exit 1
stamp=$(date +%F_%H%M%S)
final="$DIR/${DB}_$stamp.sql.gz"
tmp=$(mktemp "$DIR/.backup.XXXXXX")
trap 'rm -f -- "$tmp"' EXIT
if mariadb-dump --single-transaction --triggers --routines --events "$DB" | gzip > "$tmp" && test -s "$tmp" && gzip -t "$tmp"; then
  mv -- "$tmp" "$final"
  printf '%s OK %s\n' "$(date -Is)" "$final" >> "$LOG"
  # Retenció aproximada de 168 hores; només després d'una còpia correcta.
  find "$DIR" -maxdepth 1 -type f -name "${DB}_*.sql.gz" -mmin +10080 -delete
else
  printf '%s ERROR backup %s\n' "$(date -Is)" "$DB" >> "$LOG"
  exit 1
fi
# Cron proposat: 0 2 * * * /usr/local/sbin/backup_mariadb.sh
