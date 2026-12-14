# Guia ràpida de lliurament i demostració

## Lectura recomanada
1. [Resum executiu](resum-executiu.md) i [arquitectura](arquitectura-final.svg): abast i serveis.
2. [Memòria principal](../documentaci_n_del_proyecto%20%281%29.md): desenvolupament, sessions, decisions i annexos.
3. [Matriu RA1–RA4](matriu-rubrica.md): correspondència amb la rúbrica.
4. [Evidències gràfiques](evidencies-captures.md) i [validació inicial](validacion.md): resultats disponibles.
5. [Joc de proves](joc-proves-final.md) i [sortides orientatives](proves-detallades.md): procediments i criteris.
6. [Inventari](inventari-tecnic.md), [manual tècnic](administracio.md), [manual client](manual-client.md), [models](referencia-laboratori.md).
7. [Planificació](pla-projecte.md), [seguiment](seguiment-tasques.md), [bitàcora](bitacora-final.md), [prevenció](pla-prevencio.md) i [defensa](defensa-projecte.md).

## Demostració proposada
| Ordre | Acció | Evidència disponible / pendent |
|---|---|---|
| 1 | Mostrar topologia, IP i serveis | Diagrama de destinació; inventari real pendent |
| 2 | Validar DHCP/DNS des del client | E03/E04 són de configuració anterior; repetir |
| 3 | Obrir portal i fer alta/baixa de prova | E05 accés; logs d'auditoria pendents |
| 4 | Comprovar 3306 des del client i W-NCC | E07 bloqueig; accés positiu i UFW pendents |
| 5 | Autenticar FTP i transferir fitxer | E06 login/llistat; transferència pendent |
| 6 | Mostrar cron, backup i recuperació | E08/E09 acreditats; E10 fallida, repetir aïllat |
| 7 | Mostrar mètriques i ProofHub | Mesures i tauler real pendents |

Sense accés a les VMs es pot explicar la solució amb captures i models, però no presentar exemples com a proves executades. No fer una restauració sobre la BBDD activa ni provocar caigudes en serveis compartits.

## Revisió del repositori (14/12/2026)
S'han revisat l'arbre de fitxers, els Markdown principals, els enllaços relatius a fitxers i alguns indicadors de credencials. S'ha detectat un enllaç SSH a un fitxer no versionat i un enllaç d'imatge web amb un espai inicial al nom. Es corregeixen en aquesta revisió. No s'han verificat tots els ancoratges ni les imatges externes de GitHub, ni s'ha fet una auditoria exhaustiva de secrets o del seu historial.

- token.txt conté únicament un caràcter en blanc en la revisió inspeccionada; ja figura a .gitignore. Es retira de l'arbre actual per evitar confusions. Això no elimina versions històriques.
- web/index.php és el prototip antic i contenia una assignació de contrasenya en clar. Es substitueix per una lectura de variable d'entorn; no és el codi final desplegat.
- Les captures antigues amb possibles credencials s'han de revisar i anonimitzar; no es reprodueixen secrets. Revocar/rotar qualsevol credencial publicada i acordar amb el grup la neteja de l'historial si cal.
- schema.sql és buit: es manté reservat a l'exportació real; schema.example.sql és només un model de laboratori.
- Els fitxers DNS/DHCP antics i el PHP inicial es conserven com a antecedents. No utilitzar-los per desplegar la versió final.

## Checklist final
- [ ] Confirmar inventari i configuració efectiva.
- [ ] Executar proves pendents, inclosa restauració aïllada i auditoria amb IP.
- [ ] Verificar secrets, rotar credencials i sincronitzar codi/configuracions reals.
- [ ] Contrastar responsables i historial de ProofHub.
- [ ] Assajar defensa amb resultats verificats.

Aquesta guia tanca l'organització documental, no certifica que totes les proves hagin estat superades.
