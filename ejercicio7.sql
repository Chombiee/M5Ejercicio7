-- 1) creacion de tablas 
CREATE TABLE facturas (
    id SERIAL PRIMARY KEY,
    rut_comprador VARCHAR(12),
    rut_vendedor VARCHAR(12)
);
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(255),
    descripcion VARCHAR(255)
);
CREATE TABLE existencias (
    id SERIAL PRIMARY KEY,
    id_producto INTEGER,
    cantidad INTEGER,
    precio INTEGER,
    pesoKg INTEGER,
    FOREIGN KEY (id_producto)
        REFERENCES productos(id)
);
CREATE TABLE detalle_facturas (
    id SERIAL PRIMARY KEY,
    id_producto INTEGER,
    id_factura INTEGER,
    FOREIGN KEY (id_producto)
        REFERENCES productos(id),
    FOREIGN KEY (id_factura)
        REFERENCES facturas(id)
);

-- 2) insertar 10 productos
INSERT INTO productos (nombre, descripcion) VALUES
('Arroz', 'Arroz grano largo'),
('Fideos', 'Fideos tipo spaghetti'),
('Azúcar', 'Azúcar blanca refinada'),
('Sal', 'Sal fina yodada'),
('Aceite', 'Aceite vegetal'),
('Leche', 'Leche entera'),
('Pan', 'Pan corriente'),
('Huevos', 'Huevos de gallina'),
('Café', 'Café molido'),
('Té', 'Té en bolsitas');

--3) insertar existencias para todos los producto
INSERT INTO existencias (id_producto, cantidad, precio, pesoKg) VALUES
(1, 15, 1200, 1),
(2, 8, 900, 1),
(3, 20, 1100, 1),
(4, 12, 500, 1),
(5, 6, 2500, 1),
(6, 18, 1000, 1),
(7, 25, 800, 1),
(8, 10, 3000, 1),
(9, 4, 4500, 1),
(10, 14, 2000, 1);

--4) insertar 5 facturas
INSERT INTO facturas (rut_comprador, rut_vendedor) VALUES
('11111111-1', '22222222-2'),
('33333333-3', '44444444-4'),
('55555555-5', '66666666-6'),
('77777777-7', '88888888-8'),
('99999999-9', '10101010-0');

--5) insertar detalle de facturas
INSERT INTO detalle_facturas (id_producto, id_factura) VALUES
-- Factura 1
(1, 1),
(2, 1),
(3, 1),
-- Factura 2
(4, 2),
(5, 2),
(6, 2),
(7, 2),
-- Factura 3
(8, 3),
(9, 3),
(10, 3),
-- Factura 4
(1, 4),
(3, 4),
(5, 4),
(7, 4),
(9, 4),
-- Factura 5
(2, 5),
(4, 5),
(6, 5);

--6)Actualizar todas las existencias con cantidad 10
UPDATE existencias
SET cantidad = 10;

--7)Agregar la columna fecha a facturas
ALTER TABLE facturas
ADD COLUMN fecha DATE;

--8)Actualizar el nuevo campo fecha con diferentes datos para cada factura
UPDATE facturas SET fecha = '2024-01-05' WHERE id = 1;
UPDATE facturas SET fecha = '2024-01-06' WHERE id = 2;
UPDATE facturas SET fecha = '2024-01-07' WHERE id = 3;
UPDATE facturas SET fecha = '2024-01-08' WHERE id = 4;
UPDATE facturas SET fecha = '2024-01-09' WHERE id = 5;

--9)Eliminar la columna pesoKg de existencias
ALTER TABLE existencias
DROP COLUMN pesoKg;

--10)Consultar una factura en particular junto a su detalle, el nombre de cada producto y su precio
SELECT
    f.id AS id_factura,
    f.fecha,
    p.nombre AS producto,
    e.precio
FROM facturas f
JOIN detalle_facturas d ON f.id = d.id_factura
JOIN productos p ON d.id_producto = p.id
JOIN existencias e ON p.id = e.id_producto
WHERE f.id = 1;

--11)Consultar el valor final de una factura
SELECT
    f.id AS id_factura,
    SUM(e.precio) AS total_factura
FROM facturas f
JOIN detalle_facturas d ON f.id = d.id_factura
JOIN existencias e ON d.id_producto = e.id_producto
WHERE f.id = 1
GROUP BY f.id;

--12)Eliminar todos los productos
DELETE FROM detalle_facturas;
DELETE FROM existencias;
DELETE FROM productos;

