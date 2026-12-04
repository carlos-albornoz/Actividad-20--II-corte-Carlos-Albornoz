
CREATE DATABASE hospital_0359;
USE hospital_0359;


CREATE TABLE habitaciones_i (
    num_habitacion_i INT PRIMARY KEY,
    piso_i INT NOT NULL,
    tipo_i VARCHAR(30) NOT NULL DEFAULT 'Individual'
);


CREATE TABLE ingresos_i (
    id_ingreso_i INT AUTO_INCREMENT PRIMARY KEY,
    nombre_paciente_i VARCHAR(100) NOT NULL,
    dias_estimados_i INT NOT NULL CHECK (dias_estimados_i > 0),
    fk_habitacion_i INT NOT NULL,
    CONSTRAINT rel_ing_hab FOREIGN KEY (fk_habitacion_i) REFERENCES habitaciones_i(num_habitacion_i)
);


ALTER TABLE ingresos_i ADD observaciones_i VARCHAR(150);
ALTER TABLE ingresos_i DROP COLUMN observaciones_i;


INSERT INTO habitaciones_i (num_habitacion_i, piso_i, tipo_i)
VALUES (359, 3, 'Individual');

INSERT INTO ingresos_i (nombre_paciente_i, dias_estimados_i, fk_habitacion_i)
VALUES ('Carlos Alberto Albornoz Perez - 31690359', 2, 359);

INSERT INTO ingresos_i (nombre_paciente_i, dias_estimados_i, fk_habitacion_i)
VALUES ('Luis Eduardo Mendez', 4, 359);