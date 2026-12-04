
CREATE DATABASE academia_0359;
USE academia_0359;


CREATE TABLE cursos_i (
    id_curso_i INT AUTO_INCREMENT PRIMARY KEY,
    titulo_curso_i VARCHAR(100) NOT NULL UNIQUE,
    instructor_i VARCHAR(100) NOT NULL
);


CREATE TABLE lecciones_i (
    id_leccion_i INT AUTO_INCREMENT PRIMARY KEY,
    nombre_leccion_i VARCHAR(100) NOT NULL,
    duracion_minutos_i INT NOT NULL CHECK (duracion_minutos_i > 0),
    fk_curso_i INT NOT NULL,
    CONSTRAINT rel_lec_curso FOREIGN KEY (fk_curso_i) REFERENCES cursos_i(id_curso_i)
);

ALTER TABLE cursos_i ADD nivel_i VARCHAR(20);
ALTER TABLE cursos_i DROP COLUMN nivel_i;


INSERT INTO cursos_i (titulo_curso_i, instructor_i)
VALUES ('Analisis de Datos con SQL y Power BI', 'Carlos Alberto Albornoz Perez - 31690359');

INSERT INTO lecciones_i (nombre_leccion_i, duracion_minutos_i, fk_curso_i)
VALUES ('Modelado Entidad Relacion e Integridad Referencial', 59, 1);

INSERT INTO lecciones_i (nombre_leccion_i, duracion_minutos_i, fk_curso_i)
VALUES ('Consultas Avanzadas y Optimización en MySQL', 45, 1);