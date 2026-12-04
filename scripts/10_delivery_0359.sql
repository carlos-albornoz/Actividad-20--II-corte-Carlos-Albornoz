
CREATE DATABASE delivery_0359;
USE delivery_0359;


CREATE TABLE repartidores_i (
    cedula_repartidor_i VARCHAR(15) PRIMARY KEY,
    nombre_i VARCHAR(100) NOT NULL,
    vehiculo_i VARCHAR(30) NOT NULL DEFAULT 'Moto'
);


CREATE TABLE pedidos_i (
    id_pedido_i INT AUTO_INCREMENT PRIMARY KEY,
    direccion_entrega_i VARCHAR(150) NOT NULL,
    costo_envio_i DECIMAL(10,2) NOT NULL CHECK (costo_envio_i > 0),
    fk_repartidor_i VARCHAR(15) NOT NULL,
    CONSTRAINT rel_ped_rep FOREIGN KEY (fk_repartidor_i) REFERENCES repartidores_i(cedula_repartidor_i)
);


ALTER TABLE pedidos_i ADD propina_i DECIMAL(10,2);
ALTER TABLE pedidos_i DROP COLUMN propina_i;


INSERT INTO repartidores_i (cedula_repartidor_i, nombre_i, vehiculo_i)
VALUES ('31690359', 'Carlos Alberto Albornoz Perez', 'Moto');

INSERT INTO pedidos_i (direccion_entrega_i, costo_envio_i, fk_repartidor_i)
VALUES ('Avenida Las Americas, Residencias El Rosario, Merida', 3.50, '31690359');

INSERT INTO pedidos_i (direccion_entrega_i, costo_envio_i, fk_repartidor_i)
VALUES ('Urbanizacion El Campito, Calle Principal, Merida', 4.00, '31690359');