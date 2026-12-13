#!/usr/bin/env bash
# Henter databasens backups fra app-dropletten til monitoring-dropletten.
# Backups må ikke kun ligge på samme server som databasen: hvis app-dropletten
# forsvinder, forsvinder backups derovre også.
#
# Kører på monitoring-dropletten som root, af cron hver nat kl. 02:30
# (efter backup-db.sh kl. 02:00 på app-dropletten).
#
# Monitoring-dropletten HENTER (pull). App-dropletten kan ikke skrive eller slette
# her, så en angriber på app-dropletten kan ikke slette de gamle kopier.
# SSH-nøglen må kun læse db-backups/ (rrsync -ro i deploy's authorized_keys).
set -euo pipefail

app=deploy@10.110.0.2   # app-dropletten over det private netværk
dest=/opt/backups/whoknows
keep_days=60

mkdir -p "$dest"
chmod 700 "$dest"

rsync -a -e "ssh -i /root/.ssh/backup_key -o BatchMode=yes" "$app:./" "$dest/"

# Tjek at den nyeste backup ikke er i stykker
newest=$(ls -t "$dest"/whoknows-*.sql.gz | head -1)
gzip -t "$newest"

# Vi gemmer længere her (60 dage) end på app-dropletten (14 dage)
find "$dest" -name 'whoknows-*.sql.gz' -mtime +"$keep_days" -delete

echo "$(date -Is) kopi ok: $newest ($(du -h "$newest" | cut -f1)), $(ls "$dest" | wc -l) filer i alt"
