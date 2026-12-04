
CREATE DATABASE electrodomesticos_0359;
USE electrodomesticos_0359;


CREATE TABLE clientes_i (
    id_cliente_i INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo_i VARCHAR(100) NOT NULL,
    correo_i VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE facturas_i (
    numero_factura_i VARCHAR(20) PRIMARY KEY,
    articulo_i VARCHAR(100) NOT NULL,
    total_i DECIMAL(10,2) NOT NULL CHECK (total_i > 0),
    fk_cliente_i INT NOT NULL,
    CONSTRAINT rel_fact_cli FOREIGN KEY (fk_cliente_i) REFERENCES clientes_i(id_cliente_i)
);

ALTER TABLE facturas_i ADD garantia_meses_i INT;
ALTER TABLE facturas_i DROP COLUMN garantia_meses_i;


INSERT INTO clientes_i (nombre_completo_i, correo_i)
VALUES ('Carlos Alberto Albornoz Perez', 'carlos.albornoz.31690359@gmail.com');

INSERT INTO facturas_i (numero_factura_i, articulo_i, total_i, fk_cliente_i)
VALUES ('FAC-0359-001', 'Licuadora Industrial 2 Velocidades', 65.00, 1);

INSERT INTO facturas_i (numero_factura_i, articulo_i, total_i, fk_cliente_i)
VALUES ('FAC-0359-002', 'Horno Microondas Digital 20L', 120.50, 1);