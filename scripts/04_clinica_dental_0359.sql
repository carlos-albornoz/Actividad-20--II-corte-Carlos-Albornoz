
CREATE DATABASE clinica_dental_0359;
USE clinica_dental_0359;

CREATE TABLE odontologos_i (
    id_odontologo_i INT AUTO_INCREMENT PRIMARY KEY,
    nombre_doctor_i VARCHAR(100) NOT NULL,
    especialidad_i VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE citas_i (
    id_cita_i INT AUTO_INCREMENT PRIMARY KEY,
    paciente_i VARCHAR(100) NOT NULL,
    fecha_cita_i DATE NOT NULL,
    costo_i DECIMAL(10,2) NOT NULL DEFAULT 59,
    fk_odontologo_i INT NOT NULL,
    CONSTRAINT rel_cita_odon FOREIGN KEY (fk_odontologo_i) REFERENCES odontologos_i(id_odontologo_i)
);


ALTER TABLE odontologos_i ADD consultorio_i VARCHAR(10);
ALTER TABLE odontologos_i DROP COLUMN consultorio_i;

INSERT INTO odontologos_i (nombre_doctor_i, especialidad_i)
VALUES ('Dr. Carlos Alberto Albornoz Perez - 31690359', 'Ortodoncia General');

INSERT INTO citas_i (paciente_i, fecha_cita_i, costo_i, fk_odontologo_i)
VALUES ('Juan Diego Moreno', '2026-12-05', 59.00, 1);

INSERT INTO citas_i (paciente_i, fecha_cita_i, costo_i, fk_odontologo_i)
VALUES ('Maria Fernanda Rivas', '2026-12-06', 75.00, 1);