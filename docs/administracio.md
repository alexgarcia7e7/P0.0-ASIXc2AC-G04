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
