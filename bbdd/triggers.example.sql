-- Executar després de schema.example.sql, només en laboratori.
USE mvp_db_example;
DELIMITER //
CREATE TRIGGER trg_audit_insert AFTER INSERT ON equipaments
FOR EACH ROW BEGIN
 INSERT INTO auditoria_equipaments(accio,register_id,nom_equipament,usuari_bd,ip_origen)
 VALUES ('ALTA',NEW.register_id,NEW.name,USER(),COALESCE(@client_ip,'Local/CLI'));
END//
CREATE TRIGGER trg_audit_delete AFTER DELETE ON equipaments
FOR EACH ROW BEGIN
 INSERT INTO auditoria_equipaments(accio,register_id,nom_equipament,usuari_bd,ip_origen)
 VALUES ('BAIXA',OLD.register_id,OLD.name,USER(),COALESCE(@client_ip,'Local/CLI'));
END//
DELIMITER ;
-- El DEFINER ha de ser un compte administrat amb privilegis necessaris.
-- USER() identifica el compte de connexió; @client_ip és context de sessió,
-- no identitat autenticada ni prova criptogràfica.
