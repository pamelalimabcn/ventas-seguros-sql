-- Proyecto: ventas de seguros (datos ficticios). MySQL 8.
DROP DATABASE IF EXISTS ventas_seguros;
CREATE DATABASE ventas_seguros;
USE ventas_seguros;

CREATE TABLE agentes (
  id_agente INT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  zona VARCHAR(50) NOT NULL
);
CREATE TABLE productos (
  id_producto INT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  prima_anual DECIMAL(8,2) NOT NULL
);
CREATE TABLE clientes (
  id_cliente INT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  ciudad VARCHAR(50) NOT NULL,
  edad INT NOT NULL,
  canal VARCHAR(20) NOT NULL
);
CREATE TABLE oportunidades (
  id_oportunidad INT PRIMARY KEY,
  id_cliente INT NOT NULL,
  id_agente INT NOT NULL,
  id_producto INT NOT NULL,
  fecha_contacto DATE NOT NULL,
  estado VARCHAR(20) NOT NULL,
  FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
  FOREIGN KEY (id_agente) REFERENCES agentes(id_agente),
  FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO agentes VALUES
  (1, 'Laura', 'Barcelona'),
  (2, 'Marc', 'Barcelona'),
  (3, 'Sofía', 'Badalona'),
  (4, 'Javier', 'Terrassa'),
  (5, 'Nuria', 'Sabadell');

INSERT INTO productos VALUES
  (1, 'Hogar', 220.0),
  (2, 'Vida', 310.0),
  (3, 'Salud', 640.0),
  (4, 'Decesos', 180.0),
  (5, 'Accidentes', 95.0),
  (6, 'Mascotas', 130.0);

INSERT INTO clientes VALUES
  (1, 'Cliente 01', 'Terrassa', 29, 'Web'),
  (2, 'Cliente 02', 'Barcelona', 24, 'Referido'),
  (3, 'Cliente 03', 'Barcelona', 43, 'Referido'),
  (4, 'Cliente 04', 'Barcelona', 52, 'Teléfono'),
  (5, 'Cliente 05', 'Barcelona', 25, 'Web'),
  (6, 'Cliente 06', 'Sabadell', 24, 'Teléfono'),
  (7, 'Cliente 07', 'Barcelona', 55, 'Web'),
  (8, 'Cliente 08', 'Barcelona', 72, 'Referido'),
  (9, 'Cliente 09', 'Barcelona', 34, 'Referido'),
  (10, 'Cliente 10', 'Mataró', 23, 'Referido'),
  (11, 'Cliente 11', 'Mataró', 45, 'Teléfono'),
  (12, 'Cliente 12', 'Badalona', 22, 'Referido'),
  (13, 'Cliente 13', 'Badalona', 38, 'Web'),
  (14, 'Cliente 14', 'Badalona', 54, 'Teléfono'),
  (15, 'Cliente 15', 'Mataró', 39, 'Referido'),
  (16, 'Cliente 16', 'Badalona', 26, 'Referido'),
  (17, 'Cliente 17', 'Mataró', 60, 'Teléfono'),
  (18, 'Cliente 18', 'Terrassa', 26, 'Referido'),
  (19, 'Cliente 19', 'Barcelona', 56, 'Teléfono'),
  (20, 'Cliente 20', 'Mataró', 33, 'Web'),
  (21, 'Cliente 21', 'Mataró', 47, 'Web'),
  (22, 'Cliente 22', 'Sabadell', 57, 'Web'),
  (23, 'Cliente 23', 'Terrassa', 39, 'Teléfono'),
  (24, 'Cliente 24', 'Badalona', 64, 'Teléfono'),
  (25, 'Cliente 25', 'Barcelona', 56, 'Web'),
  (26, 'Cliente 26', 'Mataró', 51, 'Web'),
  (27, 'Cliente 27', 'Sabadell', 38, 'Referido'),
  (28, 'Cliente 28', 'Barcelona', 27, 'Referido'),
  (29, 'Cliente 29', 'Sabadell', 30, 'Web'),
  (30, 'Cliente 30', 'Badalona', 51, 'Web'),
  (31, 'Cliente 31', 'Barcelona', 62, 'Teléfono'),
  (32, 'Cliente 32', 'Mataró', 56, 'Web'),
  (33, 'Cliente 33', 'Terrassa', 64, 'Web'),
  (34, 'Cliente 34', 'Mataró', 51, 'Referido'),
  (35, 'Cliente 35', 'Sabadell', 24, 'Teléfono'),
  (36, 'Cliente 36', 'Terrassa', 50, 'Referido'),
  (37, 'Cliente 37', 'Barcelona', 23, 'Referido'),
  (38, 'Cliente 38', 'Terrassa', 61, 'Referido'),
  (39, 'Cliente 39', 'Sabadell', 38, 'Referido'),
  (40, 'Cliente 40', 'Sabadell', 62, 'Web');

INSERT INTO oportunidades VALUES
  (1, 30, 3, 2, '2026-01-12', 'Perdida'),
  (2, 4, 2, 3, '2026-09-10', 'Ganada'),
  (3, 26, 4, 4, '2026-05-07', 'Ganada'),
  (4, 26, 3, 2, '2026-08-18', 'Pendiente'),
  (5, 18, 4, 3, '2026-10-09', 'Perdida'),
  (6, 15, 2, 1, '2026-07-14', 'Ganada'),
  (7, 15, 1, 4, '2026-04-29', 'Pendiente'),
  (8, 17, 3, 1, '2026-04-04', 'Ganada'),
  (9, 24, 3, 2, '2026-10-01', 'Perdida'),
  (10, 4, 4, 5, '2026-09-21', 'Ganada'),
  (11, 26, 1, 4, '2026-07-24', 'Perdida'),
  (12, 13, 1, 2, '2026-02-01', 'Perdida'),
  (13, 22, 1, 1, '2026-02-26', 'Ganada'),
  (14, 35, 1, 3, '2026-03-19', 'Perdida'),
  (15, 14, 4, 2, '2026-02-06', 'Perdida'),
  (16, 24, 4, 1, '2026-06-27', 'Ganada'),
  (17, 30, 4, 4, '2026-09-07', 'Ganada'),
  (18, 7, 3, 3, '2026-03-15', 'Perdida'),
  (19, 34, 1, 2, '2026-03-24', 'Pendiente'),
  (20, 24, 2, 5, '2026-09-28', 'Pendiente'),
  (21, 20, 1, 3, '2026-09-28', 'Perdida'),
  (22, 23, 2, 5, '2026-03-27', 'Perdida'),
  (23, 22, 2, 5, '2026-09-15', 'Pendiente'),
  (24, 16, 4, 2, '2026-04-10', 'Ganada'),
  (25, 23, 1, 1, '2026-09-10', 'Perdida'),
  (26, 17, 2, 5, '2026-08-30', 'Pendiente'),
  (27, 23, 3, 1, '2026-08-17', 'Ganada'),
  (28, 31, 2, 3, '2026-04-27', 'Ganada'),
  (29, 1, 4, 3, '2026-11-16', 'Perdida'),
  (30, 8, 4, 2, '2026-02-13', 'Perdida'),
  (31, 28, 3, 1, '2026-04-02', 'Pendiente'),
  (32, 30, 4, 1, '2026-07-22', 'Perdida'),
  (33, 9, 1, 2, '2026-03-29', 'Perdida'),
  (34, 10, 4, 3, '2026-08-27', 'Ganada'),
  (35, 9, 1, 1, '2026-10-08', 'Perdida'),
  (36, 7, 2, 4, '2026-11-29', 'Pendiente'),
  (37, 14, 1, 3, '2026-04-10', 'Ganada'),
  (38, 16, 3, 3, '2026-09-14', 'Perdida'),
  (39, 4, 3, 4, '2026-03-09', 'Perdida'),
  (40, 27, 2, 5, '2026-09-22', 'Ganada'),
  (41, 2, 4, 2, '2026-09-19', 'Perdida'),
  (42, 12, 2, 4, '2026-03-18', 'Perdida'),
  (43, 36, 1, 3, '2026-03-03', 'Perdida'),
  (44, 36, 4, 1, '2026-09-29', 'Pendiente'),
  (45, 16, 2, 3, '2026-01-30', 'Ganada'),
  (46, 33, 4, 5, '2026-02-20', 'Ganada'),
  (47, 29, 3, 5, '2026-02-02', 'Pendiente'),
  (48, 33, 2, 3, '2026-11-07', 'Perdida'),
  (49, 31, 2, 5, '2026-10-01', 'Pendiente'),
  (50, 36, 2, 4, '2026-05-13', 'Ganada'),
  (51, 26, 4, 3, '2026-03-04', 'Ganada'),
  (52, 28, 1, 2, '2026-05-04', 'Perdida'),
  (53, 10, 3, 2, '2026-03-04', 'Ganada'),
  (54, 30, 2, 1, '2026-03-12', 'Ganada'),
  (55, 11, 2, 2, '2026-09-07', 'Perdida'),
  (56, 26, 3, 4, '2026-09-21', 'Ganada'),
  (57, 6, 3, 1, '2026-06-13', 'Ganada'),
  (58, 29, 1, 4, '2026-08-23', 'Ganada'),
  (59, 19, 1, 1, '2026-11-16', 'Pendiente'),
  (60, 7, 1, 3, '2026-04-28', 'Ganada'),
  (61, 18, 2, 4, '2026-04-03', 'Pendiente'),
  (62, 26, 2, 5, '2026-05-13', 'Pendiente'),
  (63, 32, 3, 1, '2026-10-20', 'Ganada'),
  (64, 28, 1, 3, '2026-04-04', 'Pendiente'),
  (65, 6, 3, 1, '2026-11-21', 'Perdida'),
  (66, 5, 3, 1, '2026-04-24', 'Perdida'),
  (67, 36, 4, 3, '2026-06-23', 'Perdida'),
  (68, 34, 2, 1, '2026-01-23', 'Pendiente'),
  (69, 4, 2, 2, '2026-05-15', 'Pendiente'),
  (70, 20, 2, 3, '2026-11-18', 'Perdida'),
  (71, 18, 3, 1, '2026-04-02', 'Pendiente'),
  (72, 1, 1, 5, '2026-01-19', 'Perdida'),
  (73, 33, 4, 2, '2026-04-08', 'Pendiente'),
  (74, 28, 4, 5, '2026-02-24', 'Pendiente'),
  (75, 33, 3, 2, '2026-07-21', 'Pendiente'),
  (76, 13, 2, 4, '2026-06-25', 'Pendiente'),
  (77, 9, 1, 1, '2026-01-28', 'Perdida'),
  (78, 28, 2, 1, '2026-05-11', 'Ganada'),
  (79, 33, 3, 5, '2026-07-15', 'Ganada'),
  (80, 3, 4, 2, '2026-05-31', 'Ganada'),
  (81, 1, 3, 3, '2026-08-17', 'Pendiente'),
  (82, 21, 2, 1, '2026-10-08', 'Pendiente'),
  (83, 14, 3, 2, '2026-06-08', 'Ganada'),
  (84, 6, 4, 3, '2026-07-15', 'Perdida'),
  (85, 16, 1, 1, '2026-04-13', 'Ganada'),
  (86, 10, 4, 5, '2026-02-15', 'Ganada'),
  (87, 20, 3, 2, '2026-01-12', 'Ganada'),
  (88, 10, 4, 3, '2026-09-28', 'Perdida'),
  (89, 10, 3, 5, '2026-09-11', 'Perdida'),
  (90, 33, 4, 5, '2026-01-23', 'Ganada'),
  (91, 33, 1, 5, '2026-09-26', 'Perdida'),
  (92, 15, 1, 1, '2026-11-26', 'Ganada'),
  (93, 24, 1, 4, '2026-11-23', 'Pendiente'),
  (94, 4, 1, 5, '2026-10-13', 'Perdida'),
  (95, 17, 1, 4, '2026-09-08', 'Perdida'),
  (96, 35, 1, 5, '2026-09-15', 'Ganada'),
  (97, 17, 1, 3, '2026-08-31', 'Ganada'),
  (98, 15, 4, 4, '2026-04-16', 'Pendiente'),
  (99, 31, 3, 1, '2026-02-09', 'Perdida'),
  (100, 13, 1, 5, '2026-11-26', 'Ganada'),
  (101, 20, 2, 1, '2026-05-11', 'Perdida'),
  (102, 18, 1, 2, '2026-09-06', 'Perdida'),
  (103, 34, 3, 4, '2026-05-29', 'Perdida'),
  (104, 36, 2, 3, '2026-03-02', 'Pendiente'),
  (105, 2, 3, 4, '2026-08-31', 'Ganada'),
  (106, 29, 3, 4, '2026-09-17', 'Ganada'),
  (107, 5, 1, 2, '2026-04-18', 'Perdida'),
  (108, 24, 2, 5, '2026-05-15', 'Pendiente'),
  (109, 18, 1, 3, '2026-09-18', 'Ganada'),
  (110, 26, 1, 2, '2026-09-06', 'Ganada'),
  (111, 29, 4, 3, '2026-09-09', 'Perdida'),
  (112, 23, 4, 3, '2026-08-02', 'Ganada'),
  (113, 1, 3, 3, '2026-06-19', 'Pendiente'),
  (114, 13, 1, 3, '2026-03-03', 'Ganada'),
  (115, 26, 4, 5, '2026-02-03', 'Ganada'),
  (116, 18, 1, 3, '2026-08-08', 'Ganada'),
  (117, 10, 2, 3, '2026-05-27', 'Perdida'),
  (118, 13, 3, 4, '2026-06-11', 'Pendiente'),
  (119, 26, 2, 1, '2026-11-20', 'Ganada'),
  (120, 29, 2, 3, '2026-07-30', 'Perdida');

-- PREGUNTAS DE NEGOCIO

-- 1) ¿Cuántas oportunidades hay en cada estado?
SELECT estado, COUNT(*) AS total
FROM oportunidades
GROUP BY estado;

-- 2) ¿Cuánto se ha vendido (prima anual de las ganadas) por producto?
SELECT p.nombre, SUM(p.prima_anual) AS ventas
FROM oportunidades o
JOIN productos p ON o.id_producto = p.id_producto
WHERE o.estado = 'Ganada'
GROUP BY p.id_producto, p.nombre
ORDER BY ventas DESC;

-- 3) ¿Qué 3 agentes han vendido más?
SELECT a.nombre, SUM(p.prima_anual) AS ventas
FROM oportunidades o
JOIN productos p ON o.id_producto = p.id_producto
JOIN agentes a ON o.id_agente = a.id_agente
WHERE o.estado = 'Ganada'
GROUP BY a.id_agente, a.nombre
ORDER BY ventas DESC
LIMIT 3;

-- 4) ¿Qué canal tiene mayor porcentaje de oportunidades ganadas?
SELECT c.canal,
       ROUND(100 * AVG(CASE WHEN o.estado = 'Ganada' THEN 1 ELSE 0 END), 1) AS porcentaje_ganadas
FROM oportunidades o
JOIN clientes c ON o.id_cliente = c.id_cliente
GROUP BY c.canal
ORDER BY porcentaje_ganadas DESC;

-- 5) ¿Cómo evolucionan las ventas por mes?
SELECT MONTH(o.fecha_contacto) AS mes, SUM(p.prima_anual) AS ventas
FROM oportunidades o
JOIN productos p ON o.id_producto = p.id_producto
WHERE o.estado = 'Ganada'
GROUP BY MONTH(o.fecha_contacto)
ORDER BY mes;

-- 6) ¿Qué clientes no tienen ninguna oportunidad?
SELECT c.nombre
FROM clientes c
LEFT JOIN oportunidades o ON c.id_cliente = o.id_cliente
WHERE o.id_oportunidad IS NULL;

-- 7) ¿Qué productos no se han ofrecido nunca?
SELECT p.nombre
FROM productos p
LEFT JOIN oportunidades o ON p.id_producto = o.id_producto
WHERE o.id_oportunidad IS NULL;

-- 8) ¿Qué agentes venden por encima de la media de los agentes?
SELECT a.nombre, SUM(p.prima_anual) AS ventas
FROM oportunidades o
JOIN productos p ON o.id_producto = p.id_producto
JOIN agentes a ON o.id_agente = a.id_agente
WHERE o.estado = 'Ganada'
GROUP BY a.id_agente, a.nombre
HAVING SUM(p.prima_anual) > (
    SELECT AVG(total)
    FROM (
        SELECT SUM(p2.prima_anual) AS total
        FROM oportunidades o2
        JOIN productos p2 ON o2.id_producto = p2.id_producto
        WHERE o2.estado = 'Ganada'
        GROUP BY o2.id_agente
    ) AS ventas_por_agente
);
