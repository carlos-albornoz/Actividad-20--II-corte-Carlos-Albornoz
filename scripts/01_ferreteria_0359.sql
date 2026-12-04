CREATE DATABASE ferreteria_0359;
USE ferreteria_0359;


CREATE TABLE proveedores_i (
    id_proveedor_i INT AUTO_INCREMENT PRIMARY KEY,
    nombre_empresa_i VARCHAR(80) NOT NULL UNIQUE,
    telefono_i VARCHAR(20) NOT NULL
);

CREATE TABLE productos_i (
    codigo_producto_i VARCHAR(20) PRIMARY KEY,
    nombre_i VARCHAR(100) NOT NULL,
    precio_i DECIMAL(10,2) NOT NULL CHECK (precio_i > 0),
    stock_i INT NOT NULL DEFAULT 59,
    fk_proveedor_i INT NOT NULL,
    CONSTRAINT rel_prod_prov FOREIGN KEY (fk_proveedor_i) REFERENCES proveedores_i(id_proveedor_i)
);

ALTER TABLE productos_i ADD marca_i VARCHAR(50);
ALTER TABLE productos_i DROP COLUMN marca_i;

INSERT INTO proveedores_i (nombre_empresa_i, telefono_i)
VALUES ('Ferreteria Carlos Albornoz 31690359', '0414-7001122');

INSERT INTO productos_i (codigo_producto_i, nombre_i, precio_i, stock_i, fk_proveedor_i)
VALUES ('FER-0359-01', 'Taladro Percutor 650W', 45.50, 59, 1);

INSERT INTO productos_i (codigo_producto_i, nombre_i, precio_i, stock_i, fk_proveedor_i)
VALUES ('FER-0359-02', 'Juego de Destornilladores 12 Piezas', 14.99, 59, 1);