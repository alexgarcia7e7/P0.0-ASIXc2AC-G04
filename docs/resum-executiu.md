# Resum executiu — Projecte 0.0 NCC · G04

## Necessitat i objectiu
El projecte centralitza els serveis informàtics d'una organització simulada: configuració automàtica de xarxa, resolució de noms, portal web, dades i transferència de fitxers. El destinatari és l'usuari de la LAN i l'equip administrador. Es prioritzen la separació de responsabilitats, el manteniment i la recuperació de dades amb recursos de virtualització limitats.

## Solució
La proposta final comunicada integra quatre nodes Debian a 192.168.10.0/24: gw-ncc (.1, NAT/DNS/DHCP), W-NCC (.10, Apache/PHP), B-NCC (.20, MariaDB/UFW) i F-NCC (.30, FTP). El portal gestiona equipaments educatius de Barcelona procedents d'Open Data BCN; els triggers registren altes i baixes amb context IP del client. El backup diari es programa a les 02:00.

![Arquitectura de destinació](arquitectura-final.svg)

## Resultats acreditats
Les captures del 09/12 mostren el portal per IP, bloqueig TCP 3306 des de Windows, autenticació i llistat FTP, renovació DHCP, resolució DNS de la zona anterior i creació manual d'una còpia de 256 KiB amb cron configurat. Les proves inicials documenten automatització i monitorització. La restauració capturada falla per permisos; no acredita l'RTO. DNS i DHCP encara requereixen reconciliar les captures amb la configuració final comunicada.

## Límits i tancament
Els objectius HTTP <200 ms, DNS/SQL <50 ms, DHCP <2 s, RTO <30 min i disponibilitat 99,9% no estan acreditats per mesuraments complets. No hi ha redundància demostrada; HTTP/FTP sense TLS i els permisos globals SQL són aspectes millorables. Els fitxers de referència no substitueixen el codi real.

La [guia de lliurament](guia-lliurament.md) ordena les evidències per a l'avaluació; la [matriu de rúbrica](matriu-rubrica.md) relaciona els criteris RA1–RA4. Vegeu [evidències](evidencies-captures.md) i [inventari](inventari-tecnic.md).
