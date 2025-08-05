-- 01_crea_tablas.sql
USE tienda_online;
-- poder eliminar los registros
-- SET SQL_SAFE_UPDATES = 0;  Desactivar el "Safe Update Mode"
-- SET SQL_SAFE_UPDATES = 1;   Activar el "Safe Update Mode"
-- eliminar infromacion de tablas PARA PRUEBAS
-- DELETE FROM resena;
-- DELETE FROM detalle_pedido;
-- DELETE FROM pedido;
-- DELETE FROM producto;
-- DELETE FROM categoria;
-- DELETE FROM cliente;
-- --------------------------------
--  Tabla: CLIENTE
-- Guarda los datos personales de quienes compran
-- -----------------------------------------------
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    direccion TEXT
);

-- --------------------------------------------------
--  Tabla: CATEGORIA
-- Agrupa los productos por tipo 
-- --------------------------------------------------
CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT
);

-- --------------------------------------------------
--  Tabla: PRODUCTO
-- Artículos disponibles en la tienda
-- --------------------------------------------------
CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0), -- Este tipo de restricción es una validación automática que impone el motor de base de datos.
    id_categoria INT NOT NULL,
    CONSTRAINT fk_producto_categoria FOREIGN KEY (id_categoria)
        REFERENCES categoria(id_categoria),
    CONSTRAINT uq_nombre_categoria UNIQUE (nombre, id_categoria)
);

-- --------------------------------------------------
--  Tabla: PEDIDO
-- Representa una compra realizada por un cliente
-- --------------------------------------------------
CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    estado VARCHAR(20) NOT NULL CHECK (estado IN ('cancelado', 'pendiente', 'enviado', 'entregado')),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
);

-- --------------------------------------------------
--  Tabla: DETALLE_PEDIDO
-- Indica los productos incluidos en cada pedido
-- --------------------------------------------------
CREATE TABLE detalle_pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_detalle_pedido FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (id_producto)
        REFERENCES producto(id_producto)
);

-- --------------------------------------------------
--  Tabla: RESEÑA
-- Comentarios y calificaciones de clientes sobre productos
-- --------------------------------------------------
CREATE TABLE resena (
    id_resena INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    id_cliente INT NOT NULL,
    calificacion INT NOT NULL CHECK (calificacion BETWEEN 1 AND 5),
    comentario TEXT,
    fecha DATE NOT NULL,
    CONSTRAINT fk_resena_producto FOREIGN KEY (id_producto)
        REFERENCES producto(id_producto),
    CONSTRAINT fk_resena_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
);


