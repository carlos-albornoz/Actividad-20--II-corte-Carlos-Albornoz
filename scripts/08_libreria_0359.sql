CREATE DATABASE libreria_0359;
USE libreria_0359;


CREATE TABLE autores_i (
    id_autor_i INT AUTO_INCREMENT PRIMARY KEY,
    nombre_autor_i VARCHAR(100) NOT NULL UNIQUE,
    nacionalidad_i VARCHAR(50) NOT NULL
);


CREATE TABLE libros_i (
    isbn_i VARCHAR(20) PRIMARY KEY,
    titulo_i VARCHAR(120) NOT NULL,
    precio_i DECIMAL(10,2) NOT NULL CHECK (precio_i > 0),
    copias_i INT NOT NULL DEFAULT 59,
    fk_autor_i INT NOT NULL,
    CONSTRAINT rel_lib_autor FOREIGN KEY (fk_autor_i) REFERENCES autores_i(id_autor_i)
);


ALTER TABLE libros_i ADD editorial_i VARCHAR(60);
ALTER TABLE libros_i DROP COLUMN editorial_i;


INSERT INTO autores_i (nombre_autor_i, nacionalidad_i)
VALUES ('Carlos Alberto Albornoz Perez - 31690359', 'Venezolana');

INSERT INTO libros_i (isbn_i, titulo_i, precio_i, copias_i, fk_autor_i)
VALUES ('978-980-0359-01-4', 'Fundamentos de Econometria Aplicada', 28.50, 59, 1);

INSERT INTO libros_i (isbn_i, titulo_i, precio_i, copias_i, fk_autor_i)
VALUES ('978-980-0359-02-1', 'Arquitectura de Bases de Datos Relacionales', 32.00, 59, 1);