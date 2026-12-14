# Guió de defensa davant del tribunal — RA2

Proposta de 10 minuts, adaptable al temps oficial. Repartir els blocs entre els tres membres segons el treball real.

| Temps | Contingut | Evidència |
|---|---|---|
| 0–1 min | Necessitat, client i objectius | Memòria 1–3 |
| 1–3 min | Arquitectura, sis a quatre nodes, flux de trànsit | Diagrama final i E01 com a antecedent |
| 3–5 min | Portal, BBDD, índexs i auditoria | E05 i demostració alta/baixa si validada |
| 5–7 min | Seguretat, FTP i còpies | E06–E09; bloqueig 3306 |
| 7–9 min | Joc de proves i incidències | Resultats reals, E10 i repetició si disponible |
| 9–10 min | Conclusions, limitacions i tasques | ProofHub, manuals i matriu RA |

## Preguntes previsibles
**Per què quatre nodes?** Per reduir consum i manteniment; el gateway concentra dependències i no hi ha redundància.

**Com es registra la IP del client?** PHP estableix @client_ip amb REMOTE_ADDR a la mateixa connexió abans de la mutació. USER() identifica el compte SQL, no la persona.

**L'auditoria és immutable?** No amb permisos DML globals. Proposem permisos per taula i DEFINER controlat.

**Per què 3306 no respon des de Windows?** La captura mostra ping correcte i TCP fallit; cal mostrar UFW i connexió positiva des de W-NCC per acreditar la regla.

**Quin RTO heu aconseguit?** L'objectiu és <30 min. E10 és una prova fallida per permisos; només indicar el temps real d'una restauració reeixida després de repetir-la.

**Quin SLA podeu garantir?** 99,9% és l'objectiu; no es disposa de monitorització contínua suficient per acreditar-lo.

**Per què les captures mostren intranet.local?** Corresponen a una configuració anterior o no reconciliada. Mostrar configuració final real després de verificar-la.

## Preparació
Obrir les pestanyes i terminals abans de començar, comprovar accés a les VMs, no mostrar secrets, preparar dades de prova i una alternativa amb captures si falla la demo. Assajar cada bloc i registrar qui l'ha preparat. No afirmar que una prova pendent ha superat el criteri.
