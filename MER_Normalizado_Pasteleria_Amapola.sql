-- Pastelería Amapola | MER normalizado | DDL para MySQL
-- Cardinalidad: CLIENTE (1) a ENCARGO (0..N).
-- Cada encargo pertenece a un cliente mediante encargo.cliente_id.
-- Las claves primarias son cliente.id y encargo.codigo.
--
-- 1FN: cada columna almacena un valor individual.
-- 2FN: los atributos dependen de una clave primaria simple en cada tabla.
-- 3FN: los datos de contacto se almacenan en cliente y los encargos
-- solo guardan su referencia. Precio y días se calculan en Java.
-- El campo tipo identifica los subtipos; sus atributos están en encargo
-- para coincidir con las consultas y escrituras del DAO del proyecto.
-- Ejecutar sobre una instalación sin el esquema pasteleria_amapola.

CREATE DATABASE pasteleria_amapola
    CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE pasteleria_amapola;

-- Entidad relacionada (C4): un cliente puede tener muchos encargos.
CREATE TABLE cliente (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    nombre   VARCHAR(80)  NOT NULL,
    telefono VARCHAR(20)  NOT NULL,
    correo   VARCHAR(100) NOT NULL
);

-- Elemento principal (C1). El tipo distingue la subclase.
CREATE TABLE encargo (
    codigo        VARCHAR(12) PRIMARY KEY,
    tipo          VARCHAR(10) NOT NULL,
    descripcion   VARCHAR(200) NOT NULL,
    fecha_entrega DATE NOT NULL,
    porciones     INT NOT NULL,
    estado        VARCHAR(20) NOT NULL DEFAULT 'RECIBIDO',
    cliente_id    INT NOT NULL,

    -- Datos propios de la torta personalizada
    pisos      INT NULL,
    cobertura  VARCHAR(20) NULL,

    -- Datos propios de la bandeja dulce
    variedades INT NULL,
    empaque    VARCHAR(20) NULL,

    CONSTRAINT fk_encargo_cliente
        FOREIGN KEY (cliente_id) REFERENCES cliente(id),
    CONSTRAINT ck_tipo   CHECK (tipo IN ('TORTA', 'BANDEJA')),
    CONSTRAINT ck_estado CHECK (estado IN ('RECIBIDO', 'EN_PREPARACION', 'LISTO', 'ENTREGADO')),
    CONSTRAINT ck_porciones CHECK (porciones BETWEEN 4 AND 120)
);
