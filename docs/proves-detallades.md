# Proves detallades i sortides orientatives — RA2/RA3/RA4

**Llegenda:** totes les sortides de text d'aquest document són exemples ficticis de format i resultat esperat, NO captures transcrites ni resultats mesurats. Els valors numèrics són il·lustratius. Les úniques evidències observades són les del [registre de captures](evidencies-captures.md). No s'ha executat cap prova contra les VMs durant aquesta ampliació.

## P01/P04 — DHCP
Objectiu: client al pool .100–.200, DNS i gateway .1, domini ncc.cat. A Windows executar ipconfig /all després de renovar només l'adaptador LAN. A gw-ncc, identificar la interfície i capturar DORA amb tcpdump -ni INTERFICIE_LAN -tttt 'udp port 67 or udp port 68'. Correlacionar Discover i ACK de la mateixa transacció (XID).

Exemple esperat (no mesurat):
```text
IPv4: 192.168.10.101
Mask: 255.255.255.0
Gateway: 192.168.10.1
DNS: 192.168.10.1
Suffix: ncc.cat
Discover 10:00:00.000
ACK      10:00:00.350
Elapsed: 350 ms
```
Acceptació: paràmetres correctes i DORA <2 s. E03 mostra .51 i intranet.local; no supera la configuració objectiu.

## P02 — HTTP
Des del client: curl -sS -o /dev/null -w 'HTTP=%{http_code} total=%{time_total} TTFB=%{time_starttransfer}\n' http://web.ncc.cat/index.php.

Exemple esperat (no mesurat):
```text
HTTP=200 total=0.043 TTFB=0.035
```
43 ms <200 ms. Repetir cinc vegades; conservar errors i màxim/mediana. E05 acredita accés per IP, no latència ni DNS.

## P03 — DNS
Executar dig @192.168.10.1 web.ncc.cat i dig @192.168.10.1 -x 192.168.10.10.
Exemple esperat (no mesurat):
```text
web.ncc.cat. 3600 IN A 192.168.10.10
;; Query time: 4 msec
;; SERVER: 192.168.10.1#53
10.10.168.192.in-addr.arpa. 3600 IN PTR web.ncc.cat.
```
Acceptació: A i PTR correctes, temps <50 ms. E04 acredita només la zona anterior a .30.

## P05 — SQL
Des de W-NCC, mariadb -h 192.168.10.20 -u bchecker -p mvp_db. A la sessió executar SELECT * FROM v_equipaments_resum LIMIT 50; i EXPLAIN SELECT * FROM equipaments WHERE register_id='PROVA';. Verificar columnes reals amb SHOW CREATE TABLE. No publicar dades personals ni secrets.

Exemple de format esperat (no mesurat):
```text
50 rows in set (0.008 sec)
EXPLAIN: key=idx_register_id
```
Acceptació: consulta <50 ms. L'índex escollit depèn de l'optimitzador i les dades; no es garanteix aquest pla. No confondre connexió amb temps de consulta.

## P06/P16 — Seguretat SQL
Windows: Test-NetConnection -ComputerName 192.168.10.20 -Port 3306. B-NCC: sudo ufw status verbose i SHOW GRANTS del compte real. W-NCC: connexió positiva amb mariadb. E07 ja mostra PingSucceeded True i TcpTestSucceeded False des de .51.
Exemple de configuració esperada (no transcripció):
```text
Default: deny (incoming)
3306/tcp ALLOW IN 192.168.10.10
```
Acceptació: accés des de W-NCC, bloqueig des del client i absència de privilegis administratius innecessaris. El bloqueig sol no acredita la causa exacta.

## P07 — Triggers i auditoria
Crear i eliminar un equipament de prova des del portal, identificar IP del client, consultar auditoria en B-NCC. No eliminar dades originals. Exemple il·lustratiu:
```text
accio  register_id  nom_equipament  ip_origen       usuari_bd
ALTA   PROVA-001    Prova NCC       192.168.10.101  bchecker@192.168.10.10
BAIXA  PROVA-001    Prova NCC       192.168.10.101  bchecker@192.168.10.10
```
Acceptació: dues operacions coherents amb el client i timestamps. El banner E05 i noms de triggers E10 no substitueixen aquesta prova.

## P08/P09 — Backup i recuperació
E08/E09 acrediten script, cron i còpia de 256K. E10 és fallida per permisos. Executar la [recuperació aïllada](procediments-contingencia.md).
Exemple esperat (no mesurat):
```text
gzip -t: codi 0
Importació: codi 0
Recompte: coincideix amb referència de la còpia
Triggers: trg_audit_insert, trg_audit_delete
RTO total: 45 s
```
Acceptació: importació i servei correctes, RTO <30 min. 45 s és només un exemple; 0,039 s de la captura és temps de la fallada.

## P10/P17 — FTP
Autenticar-se, pujar un fitxer de prova, descarregar-lo amb nom diferent, comparar SHA256 (sha256sum o Get-FileHash), i verificar chroot amb pwd i cd /etc. E06 acredita login i llistat, no transferència completa.
Exemple esperat (no mesurat):
```text
230 Login successful
226 Transfer complete
SHA256 original = SHA256 descarregat
550 Failed to change directory
```
Acceptació: contingut idèntic i accés exterior al directori denegat.

## P11/P13/P14/P15 — Automatització, contingència i monitorització
Comprovar systemctl is-enabled i is-active dels serveis al node corresponent; journalctl -u SERVEI --since today. Simular fallada únicament en entorn aïllat. Vegeu [monitorització](monitoritzacio.md).
Exemple esperat (no mesurat):
```text
enabled
active
Restart=always
ActiveState=active
```
Acceptació: arrencada persistent, recuperació i prova funcional posterior; logs amb hora i esdeveniment. Les proves 24/11 són de la topologia anterior.

## P12 — NAT
Comprovar ip route, sysctl net.ipv4.ip_forward al gateway i iptables -t nat -S. Des del client fer una connexió HTTP/HTTPS a una destinació externa autoritzada; comprovar que la ruta surt per la LAN, no per una segona NIC WAN. Exemple esperat: ruta default via 192.168.10.1; ip_forward=1; resposta HTTP externa correcta. Pendent d'execució.

## Registre de resultats
Per a cada prova, anotar data, node, versió/configuració, comanda, sortida real, resultat, llindar i incidència. Les sortides de text reals poden substituir una captura si el docent les accepta; aquests exemples no acrediten execució.
