# Actividad Práctica: Bases de Datos en MySQL (20% - II Corte)

* **Institución:** Instituto Universitario Politécnico "Santiago Mariño" (PSM)
* **Asignatura:** Bases de Datos (SAIA)
* **Docente:** Ing. Franck Flores
* **Estudiante:** Carlos Alberto Albornoz Pérez
* **Cédula de Identidad:** V-31.690.359

---

## Llaves Personales de Individualización

| Parámetro | Valor Aplicado | Regla |
| :--- | :--- | :--- |
| **`[CI]`** | `31690359` | Cédula de identidad completa sin puntos ni guiones |
| **`[U4]`** | `0359` | Últimos 4 dígitos de la cédula |
| **`[U2]`** | `59` | Últimos 2 dígitos de la cédula |
| **`[P_I]`** | `_i` | Sufijo aplicado a todas las tablas y columnas (cédula terminada en número impar: `9`) |

---

## Estructura del Repositorio (Scripts SQL)

Todos los scripts siguen estrictamente la metodología vista en clase (`CREATE DATABASE`, `USE`, creación e inserción en orden **Padre -> Hija**, declaración explícita de `CONSTRAINT ... FOREIGN KEY`, remodelación con `ALTER TABLE` antes de insertar, y registro de auditoría):

1. [01_ferreteria_0359.sql](scripts/01_ferreteria_0359.sql) — Ferretería: Proveedores (1) y Productos (N)
2. [02_tienda_ropa_0359.sql](scripts/02_tienda_ropa_0359.sql) — Tienda de Ropa: Vendedores (1) y Ventas (N)
3. [03_electrodomesticos_0359.sql](scripts/03_electrodomesticos_0359.sql) — Tienda de Electrodomésticos: Clientes (1) y Facturas (N)
4. [04_clinica_dental_0359.sql](scripts/04_clinica_dental_0359.sql) — Consultorio Dental: Odontólogos (1) y Citas (N)
5. [05_centro_medico_0359.sql](scripts/05_centro_medico_0359.sql) — Centro Médico: Pacientes (1) y Consultas (N)
6. [06_hospital_0359.sql](scripts/06_hospital_0359.sql) — Hospitalización: Habitaciones (1) e Ingresos (N)
7. [07_tech_store_0359.sql](scripts/07_tech_store_0359.sql) — Tienda Tecnológica: Marcas (1) y Equipos (N)
8. [08_libreria_0359.sql](scripts/08_libreria_0359.sql) — Librería Online: Autores (1) y Libros (N)
9. [09_academia_0359.sql](scripts/09_academia_0359.sql) — Academia Digital: Cursos (1) y Lecciones (N)
10. [10_delivery_0359.sql](scripts/10_delivery_0359.sql) — Delivery de Comida: Repartidores (1) y Pedidos (N)