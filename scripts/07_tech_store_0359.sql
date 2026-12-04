
CREATE DATABASE tech_store_0359;
USE tech_store_0359;


CREATE TABLE marcas_i (
    id_marca_i INT AUTO_INCREMENT PRIMARY KEY,
    nombre_marca_i VARCHAR(50) NOT NULL UNIQUE,
    pais_origen_i VARCHAR(50) NOT NULL
);


CREATE TABLE equipos_i (
    sku_i VARCHAR(25) PRIMARY KEY,
    modelo_i VARCHAR(100) NOT NULL,
    precio_i DECIMAL(10,2) NOT NULL CHECK (precio_i > 0),
    fk_marca_i INT NOT NULL,
    CONSTRAINT rel_eq_marca FOREIGN KEY (fk_marca_i) REFERENCES marcas_i(id_marca_i)
);

ALTER TABLE equipos_i ADD color_i VARCHAR(20);
ALTER TABLE equipos_i DROP COLUMN color_i;


INSERT INTO marcas_i (nombre_marca_i, pais_origen_i)
VALUES ('Albornoz Tech 31690359', 'Venezuela');

INSERT INTO equipos_i (sku_i, modelo_i, precio_i, fk_marca_i)
VALUES ('SKU-0359-LAP01', 'Ultrabook Pro 15 Ryzen 7', 780.00, 1);

INSERT INTO equipos_i (sku_i, modelo_i, precio_i, fk_marca_i)
VALUES ('SKU-0359-MON02', 'Monitor IPS 27 Pulgadas 144Hz', 240.00, 1);