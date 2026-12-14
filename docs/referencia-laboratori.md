# Fitxers de referència i reproducció

Els fitxers .example són models nous basats en l'arquitectura comunicada, no exportacions de les VMs. No s'han provat contra la infraestructura. El codi i les configuracions històriques es mantenen. El model SQL usa mvp_db_example per evitar confondre'l amb mvp_db; noms i tipus de columnes s'han triat per a l'exemple a partir de la interfície visible. No inclou el dataset real.

| Fitxer | Finalitat |
|---|---|
| [schema.example.sql](../bbdd/schema.example.sql) | Model de laboratori separat |
| [triggers.example.sql](../bbdd/triggers.example.sql) | Auditoria ALTA/BAIXA |
| [seguretat.example.sql](../bbdd/seguretat.example.sql) | Privilegis per taula |
| [backup_mariadb.example.sh](../bbdd/backup_mariadb.example.sh) | Còpia millorada amb comprovació |
| [api.example.php](../web/api.example.php) | Exemple parcial add/delete i context IP |
| [dhcpd.final.example.conf](../dhcp/dhcpd.final.example.conf) | Pool i opcions de destinació |
| [named.conf.local.example](../dns/named.conf.local.example) | Declaració de zones |
| [db.ncc.cat.example](../dns/db.ncc.cat.example) | Zona directa |
| [db.192.168.10.example](../dns/db.192.168.10.example) | Zona inversa |
| [test-bench.sh](../scripts/test-bench.sh) | Proves HTTP i DNS de lectura |

Ordre de laboratori: revisar fitxers i versions, validar sintaxi, crear instància MariaDB buida separada, aplicar schema.example.sql i triggers.example.sql, crear compte de laboratori amb secret extern, aplicar seguretat.example.sql. L'API és un fragment autònom parcial: requereix autenticació del servidor, autorització d'accés, sessió i token CSRF generat per una interfície compatible; només implementa els dos camps obligatoris d'alta. No és un portal complet ni s'ha de desplegar directament.

Validació local orientativa: bash -n scripts/test-bench.sh bbdd/backup_mariadb.example.sh (validar cadascun per separat), php -l web/api.example.php, named-checkzone ncc.cat dns/db.ncc.cat.example, named-checkzone 10.168.192.in-addr.arpa dns/db.192.168.10.example, dhcpd -t -cf dhcp/dhcpd.final.example.conf. Requereix eines instal·lades. Executar test-bench amb bash scripts/test-bench.sh dins de la LAN; no fabrica resultats. El script de backup apunta a mvp_db real per a una futura implantació revisada: no executar-lo sense autorització i espai adequat.

Els exemples no acrediten configuració real ni execució de la rúbrica. Vegeu [proves detallades](proves-detallades.md).
