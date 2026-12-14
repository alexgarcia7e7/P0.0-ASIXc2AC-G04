# DHCP — configuració final
Servei isc-dhcp-server a gw-ncc (.1). Fitxer /etc/dhcp/dhcpd.conf. Fragment de referència basat en l'estat comunicat:
```conf
authoritative;
subnet 192.168.10.0 netmask 255.255.255.0 {
  range 192.168.10.100 192.168.10.200;
  option routers 192.168.10.1;
  option domain-name-servers 192.168.10.1;
  option domain-name "ncc.cat";
  option broadcast-address 192.168.10.255;
}
```
A /etc/default/isc-dhcp-server, INTERFACESv4 ha de correspondre a la LAN; conservar els temps de concessió reals. Validar:
```bash
sudo dhcpd -t -cf /etc/dhcp/dhcpd.conf
systemctl is-active isc-dhcp-server
sudo tail -n 40 /var/lib/dhcp/dhcpd.leases
sudo journalctl -u isc-dhcp-server -b -n 50
```
La concessió confirma l'assignació, però no el temps DORA: mesurar Discover–ACK amb captura de paquets. No esborrar leases actius per solucionar lentitud. El fitxer dhcpd.conf versionat és històric i té un pool diferent.
