# DNS — configuració final
BIND9 a gw-ncc (192.168.10.1). Zona directa ncc.cat i inversa 10.168.192.in-addr.arpa. Exemple de configuració (confirmar nom real del fitxer invers i serial abans de desplegar):
```conf
zone "ncc.cat" { type master; file "/etc/bind/db.ncc.cat"; };
zone "10.168.192.in-addr.arpa" { type master; file "/etc/bind/db.192.168.10"; };
```
Zona directa de referència:
```dns
$TTL 3600
@ IN SOA gw-ncc.ncc.cat. admin.ncc.cat. (2026121401 3600 900 604800 3600)
@ IN NS gw-ncc.ncc.cat.
gw-ncc IN A 192.168.10.1
web IN A 192.168.10.10
db IN A 192.168.10.20
ftp IN A 192.168.10.30
```
Zona inversa de referència:
```dns
$TTL 3600
@ IN SOA gw-ncc.ncc.cat. admin.ncc.cat. (2026121401 3600 900 604800 3600)
@ IN NS gw-ncc.ncc.cat.
1 IN PTR gw-ncc.ncc.cat.
10 IN PTR web.ncc.cat.
20 IN PTR db.ncc.cat.
30 IN PTR ftp.ncc.cat.
```
Serials i TTL són exemples; incrementar el serial real en canvis. Restringir consultes i recursió a localhost/LAN.
```bash
sudo named-checkconf -z
dig @192.168.10.1 web.ncc.cat
dig @192.168.10.1 -x 192.168.10.30
```
Resultats esperats: .10 i ftp.ncc.cat. Query time inferior a 50 ms. Els fitxers intranet.local del repositori corresponen a la fase anterior.
