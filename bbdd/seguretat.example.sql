-- Referència de mínim privilegi per al model de laboratori.
-- Crear prèviament bchecker_lab@192.168.10.10 amb secret gestionat fora de Git.
-- No executar sobre el compte real sense revisar SHOW GRANTS i dependències.
GRANT SELECT, INSERT, DELETE ON mvp_db_example.equipaments TO 'bchecker_lab'@'192.168.10.10';
GRANT SELECT ON mvp_db_example.v_equipaments_resum TO 'bchecker_lab'@'192.168.10.10';
GRANT SELECT ON mvp_db_example.auditoria_equipaments TO 'bchecker_lab'@'192.168.10.10';
SHOW GRANTS FOR 'bchecker_lab'@'192.168.10.10';
-- No concedir INSERT/UPDATE/DELETE directes a auditoria.
-- Els triggers escriuen amb els privilegis del DEFINER.
-- Els permisos globals preexistents NO queden revocats per aquests GRANT.
