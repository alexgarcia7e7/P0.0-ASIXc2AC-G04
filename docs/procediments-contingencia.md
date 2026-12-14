# Procediments de contingència i recuperació

Guia de referència no executada. No provocar caigudes en el desplegament compartit. Treballar sobre còpies/VM aïllades i conservar accés de consola.

## DNS/DHCP
Guardar configuració real i leases abans del canvi; validar named-checkconf -z i dhcpd -t -cf /etc/dhcp/dhcpd.conf. Si falla, revisar journalctl, restaurar la còpia coneguda i reiniciar el servei pertinent. Confirmar A/PTR i concessió des del client. No buidar leases actius. Verificar Restart amb systemctl show SERVEI -p Restart. Cronometrar des de la incidència simulada fins a la prova funcional.

## Web
Revisar apache2ctl configtest, logs i connexió SQL. Recuperar la versió real validada del codi, no l'MVP antic. Comprovar php -l, HTTP i operació de prova. No executar git reset --hard sobre treball no desat.

## MariaDB
E10 mostra Permission denied i fitxer no trobat. La còpia s'ha de traslladar amb permisos adequats a una instància aïllada, amb mvp_db creada, comptes DEFINER revisats i sense dades actives. En consola root de la instància de recuperació:
```bash
set -euo pipefail
LATEST_BACKUP=$(ls -t /var/backups/mariadb/mvp_db_*.sql.gz | head -n 1)
test -s "$LATEST_BACKUP"
gzip -t "$LATEST_BACKUP"
time (gunzip -c "$LATEST_BACKUP" | mariadb mvp_db)
mariadb mvp_db -e 'SELECT COUNT(*) FROM equipaments; SHOW TRIGGERS; SHOW CREATE VIEW v_equipaments_resum;'
```
Si qualsevol ordre falla, aturar i diagnosticar; no continuar amb una prova de servei com si s'hagués restaurat. Comparar recompte amb el de referència de la còpia, verificar vista i alta/baixa en laboratori. Registrar inici, final i temps total de recuperació; RTO <30 min. El RPO diari és nominal, condicionat a còpies correctes.

## FTP i gateway
Revisar estat, logs i configuració vsftpd; recuperar permisos/directori i comprovar transferència. Al gateway recuperar regles i xarxa des de consola amb una còpia verificada, no buidar iptables. Validar ruta, DNS i sortida des del client. Registrar causa, acció, resultat, responsable i evidència real.
