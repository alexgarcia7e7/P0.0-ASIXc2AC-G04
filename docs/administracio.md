# Manual tècnic de l'administrador (RA3)

## Arquitectura final
La proposta inicial de sis nodes es va simplificar a quatre per reduir consum de RAM. DNS i DHCP comparteixen el gateway; FTP manté un node propi. Aquesta concentració també crea un punt únic de fallada: no és alta disponibilitat redundant.

```mermaid
flowchart TD
 WAN[Internet] --> GW[gw-ncc · .1 · NAT DNS DHCP]
 GW --- LAN[LAN 192.168.10.0/24]
 LAN --- W[W-NCC · .10]
 LAN --- B[B-NCC · .20]
 LAN --- F[F-NCC · .30]
 LAN --- C[Clients Windows i Linux · DHCP]
 W -->|TCP 3306| B
```

Màscara 255.255.255.0, broadcast .255, gateway i DNS .1, domini ncc.cat. Pool .100–.200 (101 adreces), servidors amb IP estàtica fora del pool. Les interfícies WAN/LAN i els recursos finals de cada VM s'han de confirmar amb ip -br a, lscpu, free -h i lsblk; el dimensionament de cinc nodes de la memòria és històric.

| Servei | Port | Accés |
|---|---|---|
| DNS | 53 TCP/UDP | LAN |
| DHCP | 67/68 UDP | LAN |
| HTTP | 80 TCP | LAN |
| MariaDB | 3306 TCP | Només W-NCC |
| FTP | 21 TCP i ports de dades | LAN |
| SSH | 22 TCP | Administració autoritzada |

## Operació i recuperació
1. Comprovar gateway i interfícies: [router](../router/README.md).
2. Validar sintaxi i estat de [DHCP](../dhcp/configuracio-final.md) i [DNS](../dns/configuracio-final.md).
3. Comprovar MariaDB, UFW, permisos i [backup](../bbdd/auditoria-backup.md).
4. Verificar Apache i [API](../web/aplicacio-final.md).
5. Validar transferències i confinament [FTP](../ftp/README.md).

En cas de caiguda, consultar journalctl -u SERVEI -b, revisar configuració, recuperar una còpia coneguda i validar abans de tancar la incidència. No substituir configuracions en calent per fitxers antics del Git. Guardar una còpia prèvia i mantenir accés de consola.

## Control de canvis i riscos
Git sobre SSH per versionar configuracions sense secrets. El portal actual no és el sistema de login de la memòria inicial. Els fitxers de Git de la fase anterior encara no representen la versió desplegada: cal exportar els fitxers reals, sanejar secrets i revisar les diferències. El 99,9% és un objectiu, no disponibilitat acreditada. HTTP i FTP sense TLS no protegeixen el trànsit; limitar a la LAN de laboratori.

## Instal·lació i dependències (guia de reconstrucció)
Procediment de referència per a Debian, no executat des de Git. Confirmar versió del SO, repositoris i paquets disponibles, i fer snapshot/còpia abans de modificar una VM existent.

| Node | Paquets orientatius | Fitxers / dependències |
|---|---|---|
| gw-ncc | bind9, bind9-utils, isc-dhcp-server, iptables, iptables-persistent, dnsutils | Xarxa WAN/LAN, sysctl, zones BIND9, dhcpd.conf |
| W-NCC | apache2, php, libapache2-mod-php, php-mysql, mariadb-client | IP fixa, accés SQL, index.php i api.php reals |
| B-NCC | mariadb-server, ufw, gzip, cron | Esquema real, compte SQL, backup i definers |
| F-NCC | vsftpd | Compte local, directori i permisos chroot |
| Clients Linux | curl, dnsutils, client FTP, openssh-client | Adaptador LAN automàtic |

Instal·lar només els paquets del node corresponent amb apt update i apt install. Configurar IP estàtica i gateway abans dels serveis; validar NAT i DNS/DHCP abans d'incorporar clients. A B-NCC, importar esquema real revisat i dataset amb el mètode documentat per l'equip, definir usuari restringit i aplicar firewall sense perdre SSH. A W-NCC, desplegar codi real, credencials fora del document root i validar PHP/Apache. A F-NCC, crear directori autoritzat i comprovar chroot. Habilitar serveis necessaris amb systemctl enable --now SERVEI després de validar configuració. No fer servir l'esquema buit ni el PHP MVP del Git per reconstruir la versió final.

## Manteniment programat
| Periodicitat proposada | Tasca | Evidència |
|---|---|---|
| Diària | Revisar còpia, log i espai lliure | ls, gzip -t, df -h |
| Setmanal | Verificar serveis, errors i actualitzacions disponibles | systemctl, journalctl, apt list --upgradable |
| Setmanal | Prova HTTP/DNS i revisió UFW | Joc de proves |
| Mensual o abans del lliurament | Restauració aïllada i verificació funcional | Temps, codi de sortida, recompte i triggers |
| Cada canvi | Còpia, validació sintàctica, commit i rollback | Fitxa ProofHub |

No aplicar actualitzacions ni reinicis sense finestra acordada. Abans de substituir fitxers, guardar còpia amb permisos i propietari originals. Exportar configuracions efectives, DDL i codi després de sanejar secrets; revisar que la documentació coincideixi amb el desplegament.

## Diagnòstic per capes
1. Xarxa: ip -br a, ip route, ping gateway.
2. DNS/DHCP: named-checkconf -z, dhcpd -t, journalctl.
3. Web: apache2ctl configtest, curl, /var/log/apache2/error.log.
4. SQL: ss -lntp, ufw status verbose, SHOW GRANTS i consulta de prova.
5. FTP: systemctl status vsftpd, logs i prova de transferència.
6. Recuperació: [procediment i diagnòstic E10](evidencies-captures.md#e10--intent-de-recuperació-0912).

## Models de reconstrucció
[Fitxers de referència de laboratori](referencia-laboratori.md), [monitorització](monitoritzacio.md) i [contingència](procediments-contingencia.md). No substituir configuracions reals per models sense revisar-los.
