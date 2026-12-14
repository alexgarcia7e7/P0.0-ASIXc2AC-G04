# Projecte 0.0 — ASIXc2A · G04

Infraestructura NCC de quatre nodes Debian i dos clients de prova. Aquesta portada descriu l'estat final comunicat per l'equip; els fitxers originals de configuració corresponen en part a fases anteriors i no s'han de desplegar directament sense contrastar-los amb els servidors.

| Node | IP | Servei |
|---|---|---|
| gw-ncc | 192.168.10.1 | NAT, encaminament, DNS i DHCP |
| W-NCC | 192.168.10.10 | Apache2, PHP i API |
| B-NCC | 192.168.10.20 | MariaDB, auditoria, UFW i backups |
| F-NCC | 192.168.10.30 | VSFTPD |

LAN 192.168.10.0/24 · Domini ncc.cat · DHCP .100–.200.

## Com començar

- [Resum executiu](docs/resum-executiu.md)
- [Guia ràpida de lliurament i demostració](docs/guia-lliurament.md)
- [Inventari tècnic](docs/inventari-tecnic.md)

![Arquitectura de destinació](docs/arquitectura-final.svg)

## Documentació de lliurament

- [Manual tècnic i arquitectura final](docs/administracio.md)
- [Manual funcional del client](docs/manual-client.md)
- [Joc de proves final i RA1–RA4](docs/joc-proves-final.md)
- [Evidències gràfiques i interpretació](docs/evidencies-captures.md)
- [Diari de sessions i incidències](docs/bitacora-final.md)
- [Memòria i diari originals](documentaci_n_del_proyecto%20%281%29.md)
- [Validació anterior i captures](docs/validacion.md)

## Documentació per servei

- [Router i NAT](router/README.md)
- [DHCP: configuració final](dhcp/configuracio-final.md) · [fase anterior](dhcp/README.md)
- [DNS: configuració final](dns/configuracio-final.md) · [fase anterior](dns/README.md)
- [BBDD: auditoria i contingència](bbdd/auditoria-backup.md) · [MVP inicial](bbdd/documentacio%20general%20bbdd.md)
- [Web: aplicació final](web/aplicacio-final.md) · [MVP inicial](web/documentacio%20web.md)
- [FTP](ftp/README.md) · [SSH](ssh/README.md) · [systemd](systemd/)

Els resultats comunicats per l'equip es distingeixen de les proves pendents d'evidència. No es publiquen credencials noves. Cal revisar i rotar les credencials que hagin aparegut en fitxers o commits antics.

## Revisió de la rúbrica SP2
- [Matriu de criteris RA1–RA4](docs/matriu-rubrica.md)
- [Pla de projecte i recursos](docs/pla-projecte.md)
- [Seguiment de tasques i ProofHub](docs/seguiment-tasques.md)
- [Pla de prevenció](docs/pla-prevencio.md)
- [Fonts tècniques](docs/fonts-tecniques.md)
- [Guió de defensa](docs/defensa-projecte.md)

## Referències reproduïbles i proves textuals
- [Models de configuració i codi](docs/referencia-laboratori.md)
- [Proves detallades amb sortides orientatives](docs/proves-detallades.md)
- [Monitorització](docs/monitoritzacio.md)
- [Contingència](docs/procediments-contingencia.md)
Els exemples no són resultats executats ni exportacions de les màquines.
