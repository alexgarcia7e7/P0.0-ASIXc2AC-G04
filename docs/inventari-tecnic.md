# Inventari tècnic consolidat

Configuració de destinació comunicada, no inventari extret de les VMs. Les captures del 09/12 mostren DNS a .30, intranet.local i IP client .51; cal verificar la migració. No es confonen recursos estimats amb recursos assignats.

| Node | IP / NIC | SO | vCPU / RAM / disc de referència | Dades reals |
|---|---|---|---|---|
| gw-ncc | .1/24; WAN + LAN | Debian | 1 / 1,5 GiB / 16 GiB | Versió i recursos pendents |
| W-NCC | .10/24; LAN | Debian | 2 / 2 GiB / 32 GiB | Versió i recursos pendents |
| B-NCC | .20/24; LAN | Debian | 2 / 4 GiB / 64 GiB | Versió i recursos pendents |
| F-NCC | .30/24; LAN | Debian | 1 / 1 GiB / 62 GiB | Versió i recursos pendents |
| Client Windows | DHCP; LAN | Windows | No dimensionat | E03: .51, no pool final |
| Client Linux | DHCP; LAN | Linux | No dimensionat | Prova final pendent |

Total estimat servidors: 6 vCPU, 8,5 GiB RAM i 174 GiB disc, excloent clients i marge de l'amfitrió. Font: [pla de projecte](pla-projecte.md).

## Serveis, ports i fitxers

| Node / servei | Ports | Fitxers o ubicació | Dependència |
|---|---|---|---|
| gw-ncc NAT | Encaminament IP | /etc/sysctl.conf; regles iptables; xarxa segons gestor real | WAN/LAN |
| gw-ncc BIND9 | TCP/UDP 53 | /etc/bind/named.conf.local, db.ncc.cat, zona inversa | IP fixa |
| gw-ncc ISC DHCP | UDP 67/68 | /etc/dhcp/dhcpd.conf, /etc/default/isc-dhcp-server, /var/lib/dhcp/dhcpd.leases | LAN |
| W-NCC Apache/PHP | TCP 80 | /etc/apache2/, /var/www/html/index.php i api.php | B-NCC TCP 3306 |
| B-NCC MariaDB | TCP 3306 només W-NCC | /etc/mysql/mariadb.conf.d/, mvp_db | IP fixa, UFW |
| B-NCC còpies | Local | /usr/local/sbin/backup_mariadb.sh, /var/backups/mariadb/, /var/log/mariadb_backup.log, cron root | MariaDB, gzip, espai lliure |
| F-NCC VSFTPD | TCP 21 + canal de dades | /etc/vsftpd.conf | Comptes/directoris autoritzats |
| Administració SSH | TCP 22 segons node | /etc/ssh/sshd_config i fragments | Claus autoritzades |

El pool de destinació és .100–.200, gateway/DNS .1, domini ncc.cat. El rang passiu FTP real i els noms de les interfícies s'han de confirmar. HTTPS i FTPS no s'han acreditat.

## Recollida d'inventari
En cada Debian: hostnamectl, cat /etc/os-release, lscpu, free -h, lsblk, df -h, ip -br a, ip route, dpkg-query -W dels paquets rellevants i systemctl is-active dels serveis del node. Anotar data i versió, sense secrets. En Windows, ipconfig /all i informació de sistema; en Linux client, les mateixes comprovacions de xarxa. Contrastar capacitat de l'amfitrió al virtualitzador.

[Manual administrador](administracio.md) · [Models de configuració](referencia-laboratori.md) · [Evidències](evidencies-captures.md).
