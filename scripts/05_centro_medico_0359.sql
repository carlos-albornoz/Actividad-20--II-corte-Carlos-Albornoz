
CREATE DATABASE centro_medico_0359;
USE centro_medico_0359;


CREATE TABLE pacientes_i (
    historia_clinica_i VARCHAR(20) PRIMARY KEY,
    nombre_paciente_i VARCHAR(100) NOT NULL,
    edad_i INT NOT NULL CHECK (edad_i > 0)
);


CREATE TABLE consultas_i (
    id_consulta_i INT AUTO_INCREMENT PRIMARY KEY,
    diagnostico_i VARCHAR(200) NOT NULL,
    fecha_i DATE NOT NULL,
    fk_paciente_i VARCHAR(20) NOT NULL,
    CONSTRAINT rel_cons_pac FOREIGN KEY (fk_paciente_i) REFERENCES pacientes_i(historia_clinica_i)
);


ALTER TABLE consultas_i ADD peso_i DECIMAL(5,2);
ALTER TABLE consultas_i DROP COLUMN peso_i;


INSERT INTO pacientes_i (historia_clinica_i, nombre_paciente_i, edad_i)
VALUES ('HC-31690359', 'Carlos Alberto Albornoz Perez', 21);

INSERT INTO consultas_i (diagnostico_i, fecha_i, fk_paciente_i)
VALUES ('Evaluacion cardiovascular preventiva sin alteraciones', '2026-12-04', 'HC-31690359');

INSERT INTO consultas_i (diagnostico_i, fecha_i, fk_paciente_i)
VALUES ('Control oftalmologico de rutina', '2026-12-10', 'HC-31690359');