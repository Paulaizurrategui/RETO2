-- Script de creación de la base de datos para Sede Electrónica GF
-- Base de datos: sede (según requisitos)

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS sede 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_spanish_ci;

USE sede;

-- Tabla de entidades administrativas
CREATE TABLE IF NOT EXISTS entidades (
    id_entidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre_entidad VARCHAR(200) NOT NULL,
    UNIQUE KEY uk_nombre_entidad (nombre_entidad)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- Tabla de registros de trámites
CREATE TABLE IF NOT EXISTS registros (
    numero_registro VARCHAR(20) PRIMARY KEY,
    dni_solicitante VARCHAR(10) NOT NULL,
    nombre_solicitante VARCHAR(100) NOT NULL,
    apellidos_solicitante VARCHAR(200) NOT NULL,
    tramite VARCHAR(200) NOT NULL,
    id_entidad INT NOT NULL,
    fecha_registro DATETIME NOT NULL,
    FOREIGN KEY (id_entidad) REFERENCES entidades(id_entidad),
    INDEX idx_dni (dni_solicitante),
    INDEX idx_fecha (fecha_registro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- Insertar las entidades administrativas
INSERT INTO entidades (nombre_entidad) VALUES
('INSPECCIÓN EDUCATIVA INFANTIL'),
('INSPECCIÓN EDUCATIVA PRIMARIA'),
('INSPECCIÓN EDUCATIVA SECUNDARIA'),
('INSPECCIÓN EDUCATIVA BACHILLERATO'),
('INSPECCIÓN EDUCATIVA FP'),
('CONSEJERÍA EDUCACIÓN'),
('MINISTERIO DE EDUCACIÓN Y CIENCIA');

-- Datos de ejemplo (opcional)
-- INSERT INTO registros (numero_registro, dni_solicitante, nombre_solicitante, apellidos_solicitante, tramite, id_entidad, fecha_registro)
-- VALUES ('REG_00000001', '00000020A', 'RUTH', 'FERNANDEZ FERNANDEZ', 'BECA MEC FP', 8, NOW());
