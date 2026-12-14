# Pla de prevenció de riscos laborals i tècnics — RA3

Complement de la memòria, apartats 4–5. Valoració qualitativa proposada: probabilitat baixa/mitjana/alta i impacte lleu/moderat/greu. Els responsables són rols proposats, no assignacions personals verificades.

| Risc | Prob. / impacte | Mesura preventiva | Mitjans | Responsable / control |
|---|---|---|---|---|
| Fatiga visual | Alta / lleu | Pauses periòdiques, llum sense reflexos, ajustar monitor | Pantalla i il·luminació | Cada membre, cada sessió |
| Postura mantinguda | Alta / moderat | Cadira regulada, peus recolzats, teclat i ratolí accessibles | Cadira, taula, reposapeus si cal | Cada membre, inici de sessió |
| Risc elèctric | Baixa / greu | No manipular connexions energitzades ni equips oberts; informar docent | Preses i cables revisats | Responsable aula |
| Ensopegades | Mitjana / moderat | Ordenar cablejat i deixar pas lliure | Brides i canaletes | Equip, abans de treballar |
| Sobrecàrrega de feina | Mitjana / moderat | Repartir tasques i pauses; prioritzar bloquejos | Kanban i revisió de tasques | Equip, cada sessió |
| Pèrdua de dades | Mitjana / greu | Còpia, comprovació gzip i restauració aïllada | Backup i VM de recuperació | Rol BBDD |
| Pèrdua d'accés SSH | Mitjana / moderat | Consola disponible, còpia de configuració i validació abans de reiniciar | Consola virtual i accés administratiu | Rol xarxa |
| Exposició de credencials | Mitjana / greu | Rotació de secrets publicats, sanejar captures, permisos mínims | Gestió de secrets i Git | Tots |
| Caiguda de gw-ncc | Mitjana / greu | Configuracions versionades, còpia i procediment de recuperació | Consola, backup i systemd | Rol xarxa |
| Esgotament RAM/disc | Mitjana / greu | Mesurar recursos, controlar espai i evitar desplegament excessiu | free, df, inventari host | Rol infraestructura |

Davant incident físic: aturar el treball, avisar el docent i seguir el protocol del centre. Davant incident tècnic: preservar evidència, informar el grup, aïllar el servei si correspon, recuperar configuració coneguda i validar. No executar proves destructives en producció. Revisar la matriu en canvis d'arquitectura i abans de la defensa.
