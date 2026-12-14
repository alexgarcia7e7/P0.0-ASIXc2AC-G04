# Manual funcional del client (RA3/RA4)

## 1. Connexió
Connectar l'equip Windows o Linux a la LAN virtual NCC. Configurar IPv4 i DNS automàtics. A Windows executar ipconfig /all; a Linux ip -br a i ip route. La IP ha d'estar entre 192.168.10.100 i .200, màscara /24 i gateway/DNS 192.168.10.1.

## 2. Portal
Obrir http://web.ncc.cat o http://192.168.10.10. Comprovar el banner de connexió. Consultar la taula d'equipaments; emplenar els camps del formulari superior per crear-ne un. Verificar que apareix a la taula i al registre ALTA. Per eliminar-lo, comprovar que s'ha seleccionat el registre correcte i prémer Eliminar; verificar BAIXA. No eliminar dades reals durant les proves. La llista mostra fins a 50 equipaments i la caixa d'auditoria fins a 8 operacions. No hi ha edició de registres ni canvi de contrasenya en aquesta versió.

## 3. FTP
Obrir FileZilla o un client FTP. Host ftp.ncc.cat o 192.168.10.30; port 21; credencials assignades per l'administrador. Usar mode passiu si està habilitat. Pujar un fitxer de prova, descarregar-lo i verificar-ne el contingut. El confinament chroot evita navegar fora del directori autoritzat. FTP sense TLS transmet credencials sense xifrat; només per a la LAN de pràctiques.

## 4. Incidències habituals
| Símptoma | Acció |
|---|---|
| IP 169.254.x.x | Revisar adaptador LAN i renovar DHCP |
| Web per IP funciona però per nom no | nslookup web.ncc.cat 192.168.10.1 |
| Web no carrega per IP | Comprovar IP, gateway i comunicar incidència |
| Error d'alta o baixa | No repetir indiscriminadament; revisar camps i comunicar l'error |
| FTP no connecta | Revisar host .30, port 21, mode i credencials |
| Port 3306 inaccessible des del client | Comportament esperat: només W-NCC pot accedir-hi |

En notificar una incidència, indicar hora, IP del client, servei afectat, acció realitzada i missatge d'error; ocultar secrets.

## 5. Instal·lació i preparació del client
No cal instal·lar cap aplicació pròpia per al portal: navegador actual i connexió LAN. A Windows, Configuració > Xarxa i Internet > Ethernet > assignació IP i DNS automàtiques per a l'adaptador LAN. A Linux amb NetworkManager, seleccionar la connexió LAN i IPv4 automàtic (DHCP). No modificar l'adaptador WAN o de gestió de la VM. Comprovar els paràmetres abans d'obrir el portal.

Per FTP, instal·lar FileZilla Client des de la font oficial o utilitzar el client autoritzat pel centre. Crear una connexió amb host ftp.ncc.cat, port 21 i credencials assignades; si el DNS final encara no està disponible, fer servir la IP .30. No desar credencials en equips compartits.

## 6. Manteniment i ús quotidià
Mantenir navegador i client FTP actualitzats. Comprovar la connexió abans de treballar; evitar dades reals en proves, tancar les sessions FTP i conservar una còpia dels fitxers importants. Si canvia el domini o la IP, consultar l'administrador. No desactivar el firewall per resoldre errors.

## 7. Guia visual
![Portal i formulari d'alta](../web/img/2026-12-09-portal-equipaments.png)
Els camps visibles són ID Registre i Nom Equipament obligatoris, carrer, número, barri i districte. Prémer Afegir i verificar la fila; per eliminar, usar el botó de la fila corresponent.
![Connexió FTP](../ftp/img/2026-12-09-login-ftp-windows.png)
La captura acredita login amb el domini anterior; no és la configuració final. [Interpretació de les evidències](evidencies-captures.md).

## 8. Acceptació per part del client
Fer una prova amb cada sistema operatiu: connexió, accés web, alta/baixa de prova, consulta d'auditoria i transferència d'un fitxer de prova. Registrar data, sistema, resultat i incidència. No s'ha acreditat encara la prova completa amb Linux.
