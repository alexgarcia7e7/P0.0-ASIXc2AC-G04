# Router i serveis core — gw-ncc
IP LAN 192.168.10.1/24; WAN amb sortida a Internet. El [netplan original](netplan-router.yaml) indica enp1s0 WAN i enp2s0 LAN; confirmar amb ip -br a abans de canviar res.

## Verificació
```bash
ip -br a
ip route
sysctl net.ipv4.ip_forward
sudo iptables -t nat -S
sudo iptables -S FORWARD
```
El reenviament ha de valer 1 i la regla MASQUERADE ha d'afectar la sortida WAN. Exemple de regla de referència (no còpia certificada):
```bash
sudo iptables -t nat -A POSTROUTING -s 192.168.10.0/24 -o enp1s0 -j MASQUERADE
```
Comprovar abans si ja existeix. No buidar les regles del firewall. Persistir amb el mecanisme instal·lat i revisar després d'un reinici controlat. Des d'un client, comprovar gateway, accés a Internet i resolució DNS. DHCP i DNS s'executen ara en aquest node, no en F-NCC.
