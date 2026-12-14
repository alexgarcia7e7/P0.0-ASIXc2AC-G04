# Monitorització operativa

Proposta de manteniment, no servei de monitorització desplegat. Mesurar sobre la configuració real i conservar registres sense secrets.

| Node | Comandes | Indicador |
|---|---|---|
| gw-ncc | systemctl is-active named isc-dhcp-server; journalctl -u named -u isc-dhcp-server --since today | Consultes, errors, concessions |
| W-NCC | systemctl is-active apache2; sudo tail -n 50 /var/log/apache2/error.log | Errors PHP/HTTP |
| B-NCC | systemctl is-active mariadb; sudo journalctl -u mariadb --since today; sudo tail -n 30 /var/log/mariadb_backup.log | Motor, còpies i incidències |
| F-NCC | systemctl is-active vsftpd; sudo journalctl -u vsftpd --since today | Connexions i errors |
| Tots | free -h; df -h; uptime; ss -lntup | RAM, disc, càrrega i ports |

Exemple de mostreig HTTP des d'un client autoritzat, 10 comprovacions separades per 60 s (no executat):
```bash
for i in $(seq 1 10); do
  printf '%s ' "$(date -Is)"
  curl -sS --max-time 5 -o /dev/null -w '%{http_code} %{time_total}\n' http://web.ncc.cat/index.php || echo ERROR
  [ "$i" = 10 ] || sleep 60
done | tee http-monitor.log
```
Disponibilitat observada = respostes HTTP 200 / comprovacions totals ×100. Un 100% en deu mostres no acredita 99,9% anual; tampoc acredita el conjunt de serveis. Registrar finestra, errors i resolució. Proposta d'alerta: qualsevol error HTTP o DNS, disc >80%, còpia fallida o servei inactive; confirmar i escalar al responsable real. No publicar logs complets amb secrets.
