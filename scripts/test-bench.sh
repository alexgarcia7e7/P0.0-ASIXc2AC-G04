#!/usr/bin/env bash
# Executar des d'un client Linux de la LAN. No modifica serveis ni dades.
# Els resultats són reals NOMÉS quan s'executa a la xarxa del projecte.
set -u
export LC_ALL=C
WEB=${WEB_URL:-http://web.ncc.cat/index.php}
DNS=${DNS_SERVER:-192.168.10.1}
HOST=${DNS_NAME:-web.ncc.cat}
fail=0
for tool in curl dig awk; do command -v "$tool" >/dev/null || { echo "Falta $tool"; exit 2; }; done
echo "Data: $(date -Is)"
echo 'HTTP: codi i temps total (s); llindar 0.200'
for i in 1 2 3 4 5; do
 if out=$(curl --connect-timeout 3 --max-time 5 -sS -o /dev/null -w '%{http_code} %{time_total}' "$WEB"); then
   echo "$i $out"
   awk -v x="$out" 'BEGIN {split(x,a," "); exit !(a[1]==200 && a[2]<0.200)}' || fail=1
 else fail=1; fi
done
echo 'DNS: resposta A i Query time (ms); llindar 50'
for i in 1 2 3 4 5; do
 out=$(dig @"$DNS" "$HOST" A +time=2 +tries=1)
 printf '%s\n' "$out"
 printf '%s\n' "$out" | awk -v name="$HOST." '$1==name && $4=="A" && $5=="192.168.10.10" {ok=1} /Query time:/ {t=$4; measured=1} END {exit !(ok && measured && t<50)}' || fail=1
done
echo 'DNS invers: resultat esperat web.ncc.cat.'
out=$(dig @"$DNS" -x 192.168.10.10 +short +time=2 +tries=1)
printf '%s\n' "$out"
test "$out" = "$HOST." || fail=1
echo 'DHCP, SQL, FTP, UFW i restauració: proves manuals al joc de proves.'
exit "$fail"
