# W-NCC — portal i API
Apache2 + PHP mysqli a 192.168.10.10. DocumentRoot /var/www/html. Fitxers PHP amb permisos 644 i propietari www-data:www-data segons desplegament comunicat. Recomanació: codi no modificable pel procés web i secrets fora del document root.

## Funcionalitat final
index.php mostra estat de connexió, formulari d'alta, últims 50 equipaments i botó Eliminar. El registre inferior mostra els últims 8 esdeveniments d'auditoria (ALTA/BAIXA, ID, nom, IP i usuari SQL). No hi ha edició ni login en l'abast final.

api.php rep action add/delete amb fetch i JSON. Captura $_SERVER['REMOTE_ADDR'], estableix SET @client_ip = ? amb sentència preparada a la mateixa connexió mysqli i executa INSERT o DELETE preparats. Els triggers de B-NCC registren automàticament l'acció i l'API retorna els últims registres. Cal comprovar errors HTTP/JSON i evitar mostrar detalls SQL al navegador.

## Verificació i desplegament
```bash
sudo apache2ctl configtest
systemctl is-active apache2
php -m | grep mysqli
php -l /var/www/html/index.php
php -l /var/www/html/api.php
mariadb -h 192.168.10.20 -u bchecker -p mvp_db
```
Des d'un client, obrir http://web.ncc.cat, donar d'alta un equipament de prova identificable i eliminar-lo. Comparar IP amb el registre SQL. El codi index.php versionat és el MVP inicial i api.php encara no hi és; exportar la versió real sense credencials abans de desplegar des de Git. No s'ha inventat el contracte exacte dels camps JSON.
