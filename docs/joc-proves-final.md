# Joc de proves final — RA1–RA4
Objectius d'acceptació i procediment reproduïble. No s'han executat aquestes comandes des del connector Git. La [validació anterior](validacion.md) conserva captures de l'etapa del 24/11; no acredita automàticament la topologia actual.

| ID | Prova i ubicació | Acceptació | Estat |
|---|---|---|---|
| P01 | Client: IP, ruta i DNS | Pool .100–.200; GW/DNS .1 | Renovació acreditada; IP .51 i sufix intranet.local, no pool final |
| P02 | Client: curl HTTP | HTTP 200 i time_total <0,200 s | Pendent mesura |
| P03 | Client: dig A i PTR | Resposta correcta i <50 ms | Pendent mesura |
| P04 | Client/GW: captura DORA | Discover–ACK <2 s | Pendent mesura |
| P05 | W-NCC: consulta SQL | Connexió correcta; consulta <50 ms | Pendent mesura |
| P06 | Windows: Test-NetConnection .20 -Port 3306 | TcpTestSucceeded False | Acreditat des de Windows .51 (E07) |
| P07 | Web + SQL: alta i baixa | Dos logs i IP del client coincident | Funcionament comunicat; captura pendent |
| P08 | B-NCC: cron, backup i gzip -t | Còpia vàlida i cron diari | Cron i creació manual de 256K acreditats (E09); integritat pendent |
| P09 | B-NCC: restauració en entorn controlat | RTO <30 min; taules i triggers | Intent fallit (E10); RTO no acreditat |
| P10 | Client: FTP | Pujada/baixada, chroot | Evidència anterior; repetir |
| P11 | Nodes: systemctl is-enabled/is-active | Serveis pertinents actius i habilitats | Repetir en 4 nodes |
| P12 | Client: sortida WAN | Connexió externa via NAT | Pendent evidència |

## Comandes
```bash
# Client Linux
curl -sS -o /dev/null -w 'HTTP=%{http_code} total=%{time_total} TTFB=%{time_starttransfer}\n' http://web.ncc.cat/index.php
dig @192.168.10.1 web.ncc.cat
dig @192.168.10.1 -x 192.168.10.30
# En gw-ncc, identificar interfície LAN i capturar DORA mentre es renova IP des del client
sudo tcpdump -ni INTERFICIE_LAN -tttt 'udp port 67 or udp port 68'
# En B-NCC
sudo mariadb mvp_db -e 'SELECT id_log,accio,register_id,nom_equipament,usuari_bd,ip_origen,data_registre FROM auditoria_equipaments ORDER BY id_log DESC LIMIT 8;'
```
Windows PowerShell: Test-NetConnection -ComputerName 192.168.10.20 -Port 3306. Per SQL, registrar temps de la consulta real (no confondre amb temps de connexió). Fer cinc mesures HTTP/DNS i conservar totes les sortides. Captures amb data, node, comanda i resultat; evitar secrets.

## Correspondència orientativa amb RA
| RA | Evidència |
|---|---|
| RA1 | Memòria original: necessitat, mercat, justificació de tecnologia |
| RA2 | Riscos, SLO, RPO/RTO, planificació i ProofHub |
| RA3 | Manuals tècnics per servei, configuracions i desplegament |
| RA4 | Joc de proves, manual client, incidències i conclusions |

La correspondència s'ha de contrastar amb la rúbrica oficial. El 99,9% requereix monitorització continuada; no es dedueix de proves puntuals. ProofHub: revisar tasques i adjuntar evidències abans de marcar Done; no s'ha accedit al tauler.

## Evidències incorporades

[Captures i interpretació](evidencies-captures.md). Les proves de DNS i FTP del 09/12 utilitzen intranet.local; la prova de recuperació falla. Cal repetir les comprovacions sobre la configuració final.

## Proves addicionals exigides per la rúbrica
| ID | Categoria | Procediment | Acceptació | Estat |
|---|---|---|---|---|
| P13 | Automatització | systemctl is-enabled/is-active als nodes, abans i després d'un reinici acordat | Serveis pertinents actius i habilitats | Pendent final |
| P14 | Contingència | En VM de laboratori, comprovar Restart amb systemctl show i simular fallada controlada de DNS/DHCP | Procés recuperat, consulta/lease funcional, temps anotat | Evidència anterior; repetir |
| P15 | Monitorització | journalctl -u named, isc-dhcp-server, apache2, mariadb, vsftpd segons node | Registre amb hora i esdeveniment identificable | Pendent final |
| P16 | Seguretat | ufw status verbose, SHOW GRANTS i connexió SQL positiva des de W-NCC | 3306 restringit i compte sense privilegis administratius | Pendent |
| P17 | Seguretat / FTP | pwd, intent cd /etc, pujada i baixada d'un fitxer de prova | Confinament, fitxer idèntic | Evidència parcial |

### Full de resultats de rendiment
Executar cinc repeticions en condicions comparables; guardar sortides originals. No inventar mesures ni substituir errors per zeros.

| Mètrica | M1 | M2 | M3 | M4 | M5 | Mediana | Màxim | Llindar |
|---|---|---|---|---|---|---|---|---|
| HTTP total (ms) | — | — | — | — | — | — | — | <200 |
| DNS Query time (ms) | — | — | — | — | — | — | — | <50 |
| DHCP Discover–ACK (ms) | — | — | — | — | — | — | — | <2000 |
| SQL consulta (ms) | — | — | — | — | — | — | — | <50 |

HTTP: `for i in 1 2 3 4 5; do curl -sS -o /dev/null -w '%{http_code} %{time_total}\\n' http://web.ncc.cat/index.php; done` (segons, multiplicar per 1000). DNS: `for i in 1 2 3 4 5; do dig @192.168.10.1 web.ncc.cat | grep 'Query time'; done`. DHCP: correlacionar Discover i ACK de la mateixa transacció a la captura. SQL: a MariaDB interactiu des de W-NCC, repetir SELECT de la consulta real de la vista, registrar temps que mostra el client i indicar consulta exacta; no cronometrar una connexió nova com si fos temps SQL.

### Disponibilitat
Proposta de mesurament cada 60 segons durant una finestra acordada: registrar data/hora, codi HTTP i èxit de DNS; conservar els errors. Disponibilitat observada = comprovacions correctes / comprovacions totals × 100. Indicar durada i limitacions del mostreig; una finestra curta no acredita SLA anual. RTO: temps des de l'inici de la incidència simulada fins a la recuperació funcional, no només importació SQL.

### Fitxa d'execució
ID prova / data i hora / node i client / configuració o commit / responsable real / comanda / resultat brut / valor mesurat / criteri / superada o fallida / captura / acció correctora / revalidació. Adjuntar la sortida al Git sense secrets.

## Annex textual i automatització
[Proves detallades i exemples de sortida](proves-detallades.md). [Script de comprovació HTTP i DNS](../scripts/test-bench.sh). Les sortides il·lustratives no són evidències d'execució. [Monitorització](monitoritzacio.md) i [contingència](procediments-contingencia.md).
