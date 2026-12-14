# B-NCC — dades, auditoria i contingència
MariaDB a 192.168.10.20, mvp_db (utf8mb4, InnoDB). Dataset Equipaments d'Educació de Barcelona (Open Data BCN). equipaments té id_intern INT AUTO_INCREMENT PRIMARY KEY i índexs idx_register_id, idx_district i idx_name. v_equipaments_resum facilita consultes.

## Seguretat
UFW deny incoming, SSH administratiu i 3306 només des de W-NCC (.10). Usuari bchecker@192.168.10.10 amb SELECT, INSERT, UPDATE, DELETE sobre mvp_db.* segons l'estat comunicat.
```bash
sudo ufw status verbose
sudo ss -lntp | grep 3306
sudo mariadb -e "SHOW GRANTS FOR 'bchecker'@'192.168.10.10';"
```
Els permisos globals sobre l'esquema permeten modificar l'auditoria: no es pot afirmar que sigui immutable. Millora proposada: permisos SELECT sobre auditoria, SELECT/INSERT/DELETE sobre equipaments i triggers amb DEFINER controlat; revisar altres necessitats abans de revocar.

## Traçabilitat
auditoria_equipaments conté id_log, accio (ALTA/BAIXA), register_id, nom_equipament, usuari_bd, ip_origen VARCHAR(45), data_registre TIMESTAMP. trg_audit_insert (AFTER INSERT) i trg_audit_delete (AFTER DELETE) registren USER() i IFNULL(@client_ip,'Local/CLI'). PHP estableix la variable a la mateixa connexió SQL abans de la mutació. La IP correspon al peer HTTP directe, no al port SQL ni a una identitat autenticada.

Exportar l'esquema real per completar schema.sql (actualment buit):
```bash
sudo mariadb-dump --no-data --triggers --routines --events mvp_db > /tmp/mvp_schema.sql
sudo mariadb mvp_db -e 'SHOW CREATE TABLE equipaments; SHOW CREATE TABLE auditoria_equipaments; SHOW TRIGGERS; SHOW CREATE VIEW v_equipaments_resum;'
```
Revisar definers i secrets abans de publicar. No es recrea un esquema complet amb columnes desconegudes.

## Backup i restauració
Script comunicat: /usr/local/sbin/backup_mariadb.sh (750), cron root 02:00 diari, sortida /var/backups/mariadb/mvp_db_YYYY-MM-DD_HHMM.sql.gz i log /var/log/mariadb_backup.log. mysqldump --single-transaction --triggers --routines --events. Retenció implementada amb find -mtime +7 (dies complets arrodonits; no exactament 168 h).

Comprovar cron, fitxers i integritat:
```bash
sudo crontab -l
sudo ls -lh /var/backups/mariadb/
sudo tail -n 30 /var/log/mariadb_backup.log
```
Com a root en una consola controlada, seleccionar i comprovar la còpia:
```bash
LATEST_BACKUP=$(ls -t /var/backups/mariadb/mvp_db_*.sql.gz | head -n 1)
gzip -t "$LATEST_BACKUP"
```
Restaurar preferentment en VM aïllada amb mvp_db creada, sense substituir dades actives; revisar el dump i els definers. Amb Bash:
```bash
set -o pipefail
time (gunzip -c "$LATEST_BACKUP" | mariadb mvp_db)
mariadb mvp_db -e 'SHOW TABLES; SHOW TRIGGERS; SELECT COUNT(*) FROM equipaments;'
```
La captura del 09/12 mostra un intent fallit per permisos i fitxer no trobat. Els 0,039 s no acrediten cap restauració. Repetir com a root en entorn aïllat (RTO objectiu <30 min). RPO nominal fins a 24 h si les còpies són correctes; no s'han acreditat binlogs ni còpia externa. Millores: pipefail, gzip -t, fitxer temporal abans de publicar la còpia i còpia fora del node.

## Captures del 09/12

![Script](img/2026-12-09-script-backup.png)

![Cron i fitxer de 256K](img/2026-12-09-execucio-backup-cron.png)

![Intent fallit](img/2026-12-09-restauracio-error-permisos.png)

[Interpretació i procediment de repetició](../docs/evidencies-captures.md#e10--intent-de-recuperació-0912).
