-- Opcional: Crear la base de datos y seleccionarla
CREATE DATABASE IF NOT EXISTS retailpro;
USE retailpro;

-- ==========================================
-- 1. CREACIÓN DE TABLAS DIMENSIONALES
-- ==========================================

-- Tabla de Territorios
CREATE TABLE territorios (
    id_territorio INT PRIMARY KEY,
    region VARCHAR(50),
    pais VARCHAR(50),
    zona VARCHAR(50)
) ENGINE=InnoDB;

-- Tabla de Clientes
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    ciudad VARCHAR(100),
    segmento VARCHAR(50),
    fecha_registro DATE
) ENGINE=InnoDB;

-- Tabla de Productos
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    nombre_producto VARCHAR(150),
    categoria VARCHAR(50),
    subcategoria VARCHAR(50),
    precio DECIMAL(10, 2),
    costo DECIMAL(10, 2)
) ENGINE=InnoDB;

-- ==========================================
-- 2. CREACIÓN DE TABLA TRANSACCIONAL (Hechos)
-- ==========================================

CREATE TABLE ventas (
    id_venta INT PRIMARY KEY,
    fecha_venta DATE,
    id_cliente INT,
    id_producto INT,
    id_territorio INT,
    cantidad INT,
    total_venta DECIMAL(12, 2),
    canal VARCHAR(50),
    
    -- Definición de Claves Foráneas (Foreign Keys)
    CONSTRAINT fk_ventas_clientes 
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
        
    CONSTRAINT fk_ventas_productos 
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
        
    CONSTRAINT fk_ventas_territorios 
        FOREIGN KEY (id_territorio) REFERENCES territorios(id_territorio)
) ENGINE=InnoDB;