# Evidències gràfiques de configuració i validació

Captures originals aportades pel grup des de Drive. Dates dels fitxers segons metadades de Drive. Les captures del 9 de desembre de 2026 no acrediten totes les característiques de l'arquitectura final comunicada: s'indiquen els resultats observables i les discrepàncies.

## E01 — Topologia inicial (07/10)
![Disseny inicial](../router/img/2026-10-07-topologia-inicial.png)

Proposta inicial amb DMZ 172.22.5.0/24 i intranet 172.22.10.0/24, R-NCC amb tres interfícies i Nginx. És un disseny històric, no el desplegament final.

## E02 — Client Windows (27/10)
![Configuració IP](../dhcp/img/2026-10-27-client-windows-ip.png)

Ethernet 3: 192.168.10.51/24, porta d'enllaç 192.168.10.1 i sufix example.org. No correspon al pool final comunicat.

## E03 — DHCP Windows (09/12)
![Alliberament](../dhcp/img/2026-12-09-ipconfig-release.png)
![Renovació](../dhcp/img/2026-12-09-ipconfig-renew.png)

La renovació recupera 192.168.10.51/24, gateway .1 i sufix intranet.local a Ethernet 3. També hi ha un adaptador d'una altra xarxa. Es comprova la renovació d'IP, però no el rang final .100–.200, el DNS .1, ni el temps DORA.

## E04 — DNS Windows (09/12)
![Consulta DNS](../dns/img/2026-12-09-nslookup-intranet.png)

nslookup F-NCC.intranet.local 192.168.10.30 retorna 192.168.10.30. Confirma la resolució de la zona anterior al servidor .30, no la zona ncc.cat a gw-ncc. No mostra temps de consulta.

## E05 — Aplicació web (09/12)
![Portal d'equipaments](../web/img/2026-12-09-portal-equipaments.png)

Accés a http://192.168.10.10/index.php. S'observa el banner de connexió correcta amb B-NCC i triggers actius, formulari d'alta, taula i botons Eliminar. El banner no és una prova independent del funcionament dels triggers ni de la IP registrada. No es mostra el registre d'auditoria ni el temps HTTP.

## E06 — FTP Windows (09/12)
![Autenticació FTP](../ftp/img/2026-12-09-login-ftp-windows.png)
![Llistat FTP](../ftp/img/2026-12-09-llistat-ftp-windows.png)

Connexió a F-NCC.intranet.local, resposta 230 Login successful i llistat de directoris completat amb 226 Directory send OK. El client utilitza PORT (mode actiu). No acredita una pujada/baixada de fitxer, ni FTPS, ni el domini final.

## E07 — Bloqueig MariaDB (09/12)
![Bloqueig de 3306](img/2026-12-09-bloqueig-port-3306.png)

Test-NetConnection des de 192.168.10.51 cap a 192.168.10.20:3306: PingSucceeded=True i TcpTestSucceeded=False. Es confirma que la connexió TCP des d'aquest client és rebutjada o filtrada. Cal complementar amb ufw status verbose i la prova positiva des de W-NCC per acreditar la regla exacta.

## E08 — Script de còpia i retenció (09/12)
![Script de backup](../bbdd/img/2026-12-09-script-backup.png)

Creació del directori /var/backups/mariadb amb permisos 700, script backup_mariadb.sh amb permisos 750, mysqldump --single-transaction --triggers --routines --events, compressió gzip, verificació de fitxer no buit, log i retenció -mtime +7. No hi ha pipefail ni gzip -t en aquesta versió.

## E09 — Cron i execució de la còpia (09/12)
![Cron i còpia generada](../bbdd/img/2026-12-09-execucio-backup-cron.png)

Crontab de root: 0 2 * * * /usr/local/sbin/backup_mariadb.sh. Execució manual amb fitxer mvp_db_2026-12-09_1646.sql.gz de 256K i entrada de log OK a les 16:46:27. Confirma creació del fitxer i programació, no una execució automàtica a les 02:00 ni la integritat SQL.

## E10 — Intent de recuperació (09/12)
![Intent de restauració amb error](../bbdd/img/2026-12-09-restauracio-error-permisos.png)

L'ordre ls falla amb Permission denied perquè el directori és de root. La variable LATEST_BACKUP no rep un camí vàlid i gzip informa No such file or directory. El temps real de 0,039 s correspon a l'intent fallit. La consulta posterior mostra els noms dels triggers existents, però no acredita una restauració ni el recompte de dades restaurades.

### Repetició correcta de la prova

En una VM de recuperació aïllada, amb l'esquema creat i una còpia accessible per root, executar:

```bash
sudo -i
set -o pipefail
LATEST_BACKUP=$(ls -t /var/backups/mariadb/mvp_db_*.sql.gz | head -n 1)
test -n "$LATEST_BACKUP" && gzip -t "$LATEST_BACKUP" && time (gunzip -c "$LATEST_BACKUP" | mariadb mvp_db)
echo "Codi de sortida: $?"
mariadb mvp_db -e 'SELECT COUNT(*) AS registres_restaurats FROM equipaments; SHOW TRIGGERS;'
```

Cal capturar una importació amb codi de sortida 0 i validar el recompte contra una referència de la còpia, els triggers i el servei web. No sobreescriure la base de dades activa.

## Evidències no incorporades i pendents

La captura de creació de l'API del 24/11 mostra una credencial SQL en clar; s'ha exclòs de la publicació. Cal preparar una versió anonimitzada i rotar la contrasenya exposada. Les captures antigues amb noms ja presents al repositori es mantenen a les carpetes originals, sense duplicar-les.

La resta de proves finals s'han de completar: DNS ncc.cat a .1, DHCP del pool final, temps HTTP/DNS/DHCP/SQL, auditoria ALTA/BAIXA amb IP, restauració correcta, transferència FTP de fitxers i client Linux.
