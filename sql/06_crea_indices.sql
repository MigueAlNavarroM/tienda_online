USE tienda_online;

-- indices para facilitar busquedas
-- Busqueda por nombre de producto
CREATE INDEX idx_nombre_producto ON producto(nombre);

-- Busqueda por categoría
CREATE INDEX idx_categoria_producto ON producto(id_categoria);

-- Busqueda de pedidos por cliente
CREATE INDEX idx_pedido_cliente ON pedido(id_cliente);

