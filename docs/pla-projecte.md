# Pla de projecte, recursos i logística — RA2/RA3

## Abast i criteris de tancament
Quatre nodes Debian i dos clients de prova. L'abast final és xarxa, portal d'equipaments, BBDD, auditoria, FTP i contingència. No inclou alta disponibilitat redundant, HTTPS/FTPS ni autenticació del portal com a funcionalitats acreditades. La configuració de destinació és ncc.cat amb DHCP/DNS a gw-ncc; les captures del 09/12 encara mostren intranet.local. Abans del lliurament cal conciliar desplegament i Git.

## Cronograma retrospectiu i pla de tancament
Les dates històriques procedeixen de la bitàcora i commits; no constitueixen una planificació original acreditada. Les darreres dues files són una proposta de treball, no sessions executades.

| Fase | Període | Dependència | Producte / acceptació |
|---|---|---|---|
| Anàlisi i prototip | 07–21/10 | Accés a virtualització | Repositori, prototip web/BBDD i xarxa |
| Disseny i depuració | 27/10–11/11 | Prototip | Necessitats, comparativa, riscos i correccions |
| Integració | 17–24/11 | Xarxa operativa | MVP, DNS/DHCP, FTP, logs i proves inicials |
| Consolidació i validació | 25/11–09/12 (dates aproximades excepte evidències) | Integració | Portal, auditoria, backup, captures |
| Tancament tècnic proposat | 15/12 | Accés a nodes | Inventari real, reconciliació DNS/DHCP, proves HTTP/DNS/SQL/DORA, recuperació |
| Revisió i defensa proposades | 16/12 | Resultats de proves | Captures, Git sincronitzat, ProofHub revisat i assaig |

## Recursos i pressupost de capacitat
Dimensionament inicial de referència, no inventari mesurat: gw 1 vCPU / 1,5 GiB RAM / 16 GiB disc; web 2 / 2 / 32; BBDD 2 / 4 / 64; FTP 1 / 1 / 62. Total servidors 6 vCPU, 8,5 GiB RAM, 174 GiB disc. Aquests valors són una proposta ajustable, derivada del pla de cinc nodes i no una afirmació de capacitat disponible. Afegir els dos clients i marge de l'amfitrió; no desplegar si la reserva supera la RAM o disc disponibles.

| Equip | RAM real | vCPU reals | Disc real | NIC |
|---|---|---|---|---|
| gw-ncc | Pendent | Pendent | Pendent | WAN + LAN |
| W-NCC | Pendent | Pendent | Pendent | LAN |
| B-NCC | Pendent | Pendent | Pendent | LAN |
| F-NCC | Pendent | Pendent | Pendent | LAN |
| Windows/Linux | Pendent | Pendent | Pendent | LAN de prova |

En cada Debian: `hostname; lscpu; free -h; lsblk; df -h; ip -br a; ip route`. En Windows: `Get-ComputerInfo` i `Get-NetIPConfiguration` (seleccionar dades rellevants i no publicar identificadors o secrets innecessaris). Registrar també la capacitat disponible de l'amfitrió des de la consola de virtualització.

Recursos: virtualitzador, switch LAN, WAN, Debian, client Windows i Linux, SSH, Git, ProofHub, paquet de dades BCN i espai de backup independent. Cost de llicències dels components lliures: sense cost de llicència per aquests paquets; llicència Windows, allotjament, electricitat i hores de treball no quantificats. No equival a cost total zero.

## Responsabilitats proposades
Confirmar amb els tres membres abans de donar-les per assignades. R = executa; A = valida; C = consultat.

| Tasca | Rol xarxa | Rol web/SQL | Rol validació/documentació |
|---|---|---|---|
| NAT, DHCP, DNS | R/A | C | C |
| Apache, API, MariaDB i UFW | C | R/A | C |
| FTP, captures i joc de proves | R | C | A/R |
| Backup i restauració | C | R | A |
| ProofHub, lliurament i defensa | R | R | R/A |

## Control de dependències i canvis
No migrar DNS/DHCP sense confirmar interfície LAN, configuració antiga i accés de consola. Fer còpia de configuracions, aplicar un canvi per vegada, validar sintaxi, provar des del client i revertir si falla. No reiniciar serveis durant una prova d'un company. Reservar finestres de laboratori per contingència. Després de cada canvi registrar tasca, responsable real, data, commit i resultat a ProofHub. Vegeu [registre de seguiment](seguiment-tasques.md).
