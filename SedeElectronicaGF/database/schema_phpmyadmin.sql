-- ============================================
-- SEDE ELECTRÓNICA GF - Script para phpMyAdmin
-- Base de datos: sede
-- ============================================

-- 1. CREAR BASE DE DATOS
CREATE DATABASE IF NOT EXISTS `sede` 
DEFAULT CHARACTER SET utf8mb4 
COLLATE utf8mb4_spanish_ci;

-- 2. USAR LA BASE DE DATOS
USE `sede`;

-- ============================================
-- 3. TABLA: entidades
-- ============================================
CREATE TABLE IF NOT EXISTS `entidades` (
  `id_entidad` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre_entidad` VARCHAR(200) NOT NULL,
  PRIMARY KEY (`id_entidad`),
  UNIQUE KEY `uk_nombre_entidad` (`nombre_entidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- ============================================
-- 4. TABLA: registros
-- ============================================
CREATE TABLE IF NOT EXISTS `registros` (
  `numero_registro` VARCHAR(20) NOT NULL,
  `dni_solicitante` VARCHAR(10) NOT NULL,
  `nombre_solicitante` VARCHAR(100) NOT NULL,
  `apellidos_solicitante` VARCHAR(200) NOT NULL,
  `tramite` VARCHAR(200) NOT NULL,
  `id_entidad` INT(11) NOT NULL,
  `fecha_registro` DATETIME NOT NULL,
  PRIMARY KEY (`numero_registro`),
  KEY `idx_dni` (`dni_solicitante`),
  KEY `idx_fecha` (`fecha_registro`),
  KEY `fk_entidad` (`id_entidad`),
  CONSTRAINT `fk_registros_entidades` FOREIGN KEY (`id_entidad`) 
    REFERENCES `entidades` (`id_entidad`) 
    ON DELETE RESTRICT 
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- ============================================
-- 5. INSERTAR DATOS EN entidades
-- ============================================
-- Si ya existen datos, primero elimínalos:
-- TRUNCATE TABLE `entidades`;

-- Insertar o actualizar las entidades (evita duplicados)
INSERT INTO `entidades` (`nombre_entidad`) VALUES
('INSPECCIÓN EDUCATIVA INFANTIL'),
('INSPECCIÓN EDUCATIVA PRIMARIA'),
('INSPECCIÓN EDUCATIVA SECUNDARIA'),
('INSPECCIÓN EDUCATIVA BACHILLERATO'),
('INSPECCIÓN EDUCATIVA FP'),
('CONSEJERÍA EDUCACIÓN'),
('MINISTERIO DE EDUCACIÓN Y CIENCIA')
ON DUPLICATE KEY UPDATE `nombre_entidad` = VALUES(`nombre_entidad`);

-- ============================================
-- 6. DATOS DE EJEMPLO (OPCIONAL)
-- ============================================
-- Descomenta las siguientes líneas para insertar un registro de ejemplo:

-- INSERT INTO `registros` 
-- (`numero_registro`, `dni_solicitante`, `nombre_solicitante`, `apellidos_solicitante`, 
--  `tramite`, `id_entidad`, `fecha_registro`)
-- VALUES 
-- ('REG_00000001', '12345678A', 'JUAN', 'GARCÍA LÓPEZ', 
--  'SOLICITUD BECA', 1, NOW());

-- ============================================
-- 7. VERIFICAR INSTALACIÓN
-- ============================================
-- Ejecuta estas consultas para verificar:
-- SELECT * FROM entidades;
-- SELECT * FROM registros;
-- SHOW CREATE TABLE registros;
