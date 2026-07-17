CREATE DATABASE retailpro;
use retailpro;

-- Creación de la tabla
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    edad INT,
    genero VARCHAR(50),
    ubicacion VARCHAR(100)
);


-- Carga de datos
INSERT INTO clientes (id_cliente, edad, genero, ubicacion) VALUES
(1, 25, 'Masculino', 'Mendoza'),
(2, 32, 'Femenino', 'San Juan'),
(3, 45, 'Masculino', 'Cordoba'),
(4, 29, 'Femenino', 'Buenos Aires'),
(5, 38, 'Masculino', 'Rosario'),
(6, 22, 'Femenino', 'Mendoza'),
(7, 50, 'Masculino', 'Salta'),
(8, 41, 'Femenino', 'Neuquen'),
(9, 36, 'Masculino', 'La Plata'),
(10, 27, 'Femenino', 'Mendoza');


-- Creación de la tabla (opcional)
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(100),
    categoria VARCHAR(50),
    precio DECIMAL(10, 2),
    costo DECIMAL(10, 2)
);


-- Carga de datos
INSERT INTO productos (id_producto, nombre, categoria, precio, costo) VALUES
(1, 'Laptop', 'Tecnologia', 1200.00, 900.00),
(2, 'Mouse', 'Tecnologia', 25.00, 10.00),
(3, 'Teclado', 'Tecnologia', 50.00, 20.00),
(4, 'Monitor', 'Tecnologia', 300.00, 200.00),
(5, 'Silla', 'Hogar', 150.00, 100.00),
(6, 'Escritorio', 'Hogar', 400.00, 250.00),
(7, 'Auriculares', 'Tecnologia', 80.00, 40.00),
(8, 'Lampara', 'Hogar', 60.00, 30.00),
(9, 'Tablet', 'Tecnologia', 600.00, 450.00),
(10, 'Celular', 'Tecnologia', 900.00, 700.00);


-- Creación de la tabla (opcional)
CREATE TABLE sucursales (
    id_sucursal INT PRIMARY KEY,
    ciudad VARCHAR(100),
    tipo VARCHAR(50),
    tamaño VARCHAR(50)
);


-- Carga de datos
INSERT INTO sucursales (id_sucursal, ciudad, tipo, tamaño) VALUES
(1, 'Mendoza', 'Centro', 'Grande'),
(2, 'San Juan', 'Shopping', 'Mediana'),
(3, 'Cordoba', 'Centro', 'Grande'),
(4, 'Buenos Aires', 'Premium', 'Grande'),
(5, 'Rosario', 'Centro', 'Mediana'),
(6, 'Salta', 'Barrio', 'Pequeña'),
(7, 'Neuquen', 'Shopping', 'Mediana'),
(8, 'La Plata', 'Centro', 'Grande'),
(9, 'Mendoza', 'Barrio', 'Pequeña'),
(10, 'Cordoba', 'Shopping', 'Mediana');

-- Creación de la tabla (opcional)
CREATE TABLE ventas (
    id_venta INT PRIMARY KEY,
    fecha DATE,
    id_cliente INT,
    id_sucursal INT,
    total_venta DECIMAL(10, 2)
);


-- Carga de datos
INSERT INTO ventas (id_venta, fecha, id_cliente, id_sucursal, total_venta) VALUES
(1, '2025-01-10', 1, 1, 1250.00),
(2, '2025-01-11', 2, 2, 75.00),
(3, '2025-01-12', 3, 3, 350.00),
(4, '2025-01-13', 4, 4, 900.00),
(5, '2025-01-14', 5, 5, 200.00),
(6, '2025-01-15', 6, 6, 450.00),
(7, '2025-01-16', 7, 7, 80.00),
(8, '2025-01-17', 8, 8, 600.00),
(9, '2025-01-18', 9, 9, 150.00),
(10, '2025-01-19', 10, 10, 950.00),
(11, '2025-02-05', 1, 1, 1300.00),
(12, '2025-02-18', 2, 2, 90.00),
(13, '2025-03-02', 3, 3, 400.00),
(14, '2025-03-15', 4, 4, 950.00),
(15, '2025-04-01', 5, 5, 220.00),
(16, '2025-04-12', 6, 6, 480.00),
(17, '2025-05-03', 7, 7, 120.00),
(18, '2025-05-20', 8, 8, 650.00),
(19, '2025-06-07', 9, 9, 200.00),
(20, '2025-06-25', 10, 10, 1000.00);


-- Creación de la tabla (opcional)
CREATE TABLE detalle_ventas (
    id_detalle INT PRIMARY KEY,
    id_venta INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10, 2),
    CONSTRAINT FK_detalle_ventas_ventas FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    CONSTRAINT FK_detalle_ventas_productos FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);


-- Carga de datos
INSERT INTO detalle_ventas (id_detalle, id_venta, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 1, 1200.00),
(2, 2, 2, 3, 25.00),
(3, 3, 4, 1, 300.00),
(4, 4, 10, 1, 900.00),
(5, 5, 5, 1, 150.00),
(6, 6, 6, 1, 400.00),
(7, 7, 7, 1, 80.00),
(8, 8, 9, 1, 600.00),
(9, 9, 8, 2, 60.00),
(10, 10, 10, 1, 900.00),
(11, 11, 1, 1, 1200.00),
(12, 12, 2, 4, 25.00),
(13, 13, 4, 1, 300.00),
(14, 14, 10, 1, 900.00),
(15, 15, 5, 2, 150.00),
(16, 16, 6, 1, 400.00),
(17, 17, 7, 1, 80.00),
(18, 18, 9, 1, 600.00),
(19, 19, 8, 3, 60.00),
(20, 20, 10, 1, 900.00);
