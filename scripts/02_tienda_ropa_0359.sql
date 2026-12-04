
CREATE DATABASE tienda_ropa_0359;
USE tienda_ropa_0359;


CREATE TABLE vendedores_i (
    cedula_i VARCHAR(15) PRIMARY KEY,
    nombre_vendedor_i VARCHAR(100) NOT NULL,
    turno_i VARCHAR(20) NOT NULL DEFAULT 'Manana'
);


CREATE TABLE ventas_i (
    id_venta_i INT AUTO_INCREMENT PRIMARY KEY,
    fecha_i DATE NOT NULL,
    monto_i DECIMAL(10,2) NOT NULL CHECK (monto_i > 0),
    fk_vendedor_i VARCHAR(15) NOT NULL,
    CONSTRAINT rel_venta_vend FOREIGN KEY (fk_vendedor_i) REFERENCES vendedores_i(cedula_i)
);

ALTER TABLE ventas_i ADD metodo_pago_i VARCHAR(30);
ALTER TABLE ventas_i DROP COLUMN metodo_pago_i;


INSERT INTO vendedores_i (cedula_i, nombre_vendedor_i, turno_i)
VALUES ('31690359', 'Carlos Alberto Albornoz Perez', 'Manana');

INSERT INTO ventas_i (fecha_i, monto_i, fk_vendedor_i)
VALUES ('2026-12-04', 59.50, '31690359');

INSERT INTO ventas_i (fecha_i, monto_i, fk_vendedor_i)
VALUES ('2026-12-04', 85.00, '31690359');