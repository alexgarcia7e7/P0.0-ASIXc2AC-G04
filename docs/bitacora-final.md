# Bitàcora de sessions, incidències i conclusions
Curs 2026–27. Sessions habituals dimarts i dimecres. Les dates amb commits acrediten activitat de Git, no assistència ni execució de totes les tasques. Les dates marcades com a reconstrucció són propostes retrospectives que l'equip ha de confirmar amb ProofHub o les seves notes abans de lliurar-les.

| Data | Treball | Font / estat |
|---|---|---|
| 07/10 dc | Inici del repositori | Git 71c0085 |
| 13/10 dt | Preparació de la prova web i entorn | Reconstrucció; hi ha una captura web datada 13/10 |
| 14/10 dc | Prototip PHP i BBDD; detecció de problemes de connexió i esquema | Diari original |
| 20/10 dt | Router, esquema BBDD, xarxa W-NCC i estructura Git | Git c03e005, ae1fe0b, fc68c72; diari |
| 21/10 dc | Dataset educatiu, FTP, DHCP i configuració inicial | Git 0db2892, 8fc2dd6, d61df32 |
| 27/10 dt | Depuració DHCP/DNS i documentació | Diari; Git d757e6b |
| 28/10 dc | Definició del problema, objectius i client | Diari original |
| 03/11 dt | Comparativa de tecnologies | Diari original |
| 04/11 dc | Justificació de la pila tecnològica | Diari original |
| 10/11 dt | Prevenció de riscos laborals | Diari original |
| 11/11 dc | Riscos tècnics, RPO/RTO i RACI | Diari original |
| 17/11 dt | SLO/SLA; documentació MVP de BBDD i web | Diari; Git 6ca3c14, 1c82f79 |
| 18/11 dc | Pla d'infraestructura, BIND9, chroot FTP i logging | Git a84bcd5, bf1cda7; diari |
| 24/11 dt | Automatització, contingència, monitorització i evidències | Git 978bb52, 1ca532f i validacion.md |
| 25/11 dc | Revisió de topologia i proposta de consolidació de serveis | Reconstrucció, data pendent de confirmar |
| 01/12 dt | Adaptació de DHCP i DNS al gateway i revisió d'IPs | Reconstrucció, data pendent de confirmar |
| 02/12 dc | Ajust del dataset, índexs i permisos de MariaDB | Reconstrucció, data pendent de confirmar |
| 09/12 dc | API asíncrona, triggers i IP del client; còpies de seguretat i restauració | Reconstrucció, data pendent de confirmar |

No s'assigna activitat al 08/12 sense constància de classe. No s'han inventat captures, valors de proves ni assistències. L'estat final de les darreres tasques deriva del resum proporcionat per l'equip, no del contingut encara versionat.

## Incidències i decisions
| Incidència | Resolució comunicada | Seguiment |
|---|---|---|
| Consum de RAM amb sis nodes | Consolidació a quatre, DNS/DHCP a gw-ncc | Mesurar recursos finals; risc de punt únic de fallada |
| Connexió MariaDB rebutjada | Configurar escolta i usuari restringit per host | Verificar UFW i grants |
| DHCP/DNS inconsistents | Corregir interfície i zones | Repetir proves A/PTR i DORA |
| IP registrada era la del servidor web | Passar REMOTE_ADDR a @client_ip abans de les mutacions | Captura alta/baixa i consulta SQL |
| Escriptura de fitxers protegits amb SSH | Utilitzar sudo tee quan calgui escriure com root | Revisar propietaris i permisos |
| Recuperació de dades | Backup diari comprimit i prova de restauració | Intent fallit observat el 09/12; RTO pendent de repetir |
| Git desactualitzat | Separar configuració final documentada de fitxers històrics | Exportar configuracions i codi reals sense secrets |

## Conclusions
La separació web, BBDD i FTP facilita manteniment i limita l'accés directe a MariaDB; la consolidació redueix nodes però concentra dependències. Els triggers aporten traçabilitat automàtica, no immutabilitat amb els permisos actuals. El backup diari millora la recuperació, però cal verificar integritat i còpia externa. La finalització del projecte requereix les evidències del joc de proves i la sincronització del codi real.

## Fonts internes
[Diari i memòria originals](../documentaci_n_del_proyecto%20%281%29.md), [validació anterior](validacion.md), [historial Git](https://github.com/alexgarcia7e7/P0.0-ASIXc2AC-G04/commits/main/), documentació Sprint aportada per l'equip i resum tècnic final comunicat el 14/12/2026.

## Actualització a partir de captures

El 24/11 hi ha evidència de l'edició d'api.php (exclosa de Git per credencial visible). El 09/12 es documenten renovació DHCP, DNS i FTP amb intranet.local, portal web, bloqueig de 3306 i backup de 256K. L'intent de restauració falla per permisos. Això acredita activitat en aquestes dates, no la data exacta de cada canvi de topologia. [Evidències](evidencies-captures.md).

## Revisió documental del 14/12
S'incorpora la matriu de la rúbrica, el pla de recursos, el pla preventiu, la guia de defensa i el registre de seguiment. És una actualització de documentació, no una sessió de classe ni evidència d'execució de les proves pendents. Vegeu [pla de tancament](pla-projecte.md) i [seguiment](seguiment-tasques.md).
