-- Model de referència, NO exportació de B-NCC.
-- Només en una instància MariaDB de laboratori buida.
-- Els tipus, longituds i noms de columnes són decisions de l'exemple.
CREATE DATABASE IF NOT EXISTS mvp_db_example CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mvp_db_example;
CREATE TABLE equipaments (
 id_intern INT AUTO_INCREMENT PRIMARY KEY,
 register_id VARCHAR(64) NOT NULL,
 name VARCHAR(255) NOT NULL,
 street VARCHAR(255),
 street_number VARCHAR(32),
 neighbourhood VARCHAR(128),
 district VARCHAR(128),
 INDEX idx_register_id (register_id),
 INDEX idx_district (district),
 INDEX idx_name (name)
) ENGINE=InnoDB;
CREATE VIEW v_equipaments_resum AS
 SELECT id_intern,register_id,name,district FROM equipaments;
CREATE TABLE auditoria_equipaments (
 id_log BIGINT AUTO_INCREMENT PRIMARY KEY,
 accio ENUM('ALTA','BAIXA') NOT NULL,
 register_id VARCHAR(64) NOT NULL,
 nom_equipament VARCHAR(255) NOT NULL,
 usuari_bd VARCHAR(288) NOT NULL,
 ip_origen VARCHAR(45) NOT NULL,
 data_registre TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
-- Aplicar triggers.example.sql amb un administrador de laboratori.
-- schema.sql continua reservat a l'exportació real.
