USE tienda_online;

-- Procedimiento 1: registrar_pedido
-- Verifica que el cliente no tenga más de 5 pedidos pendientes y que haya stock suficiente del producto.

-- Prueba 1.1: Pedido válido con stock suficiente
CALL registrar_pedido(1, 2, 1, 350.00); -- Cliente 1, producto 2, cantidad 1
SELECT * FROM pedido WHERE id_cliente = 1 ORDER BY fecha_pedido DESC;
SELECT * FROM detalle_pedido ORDER BY id_detalle DESC;

-- Prueba 1.2: Pedido rechazado por falta de stock
CALL registrar_pedido(1, 2, 999, 350.00); -- Cliente 1, producto 2, cantidad exagerada
SELECT * FROM pedido WHERE id_cliente = 1 ORDER BY fecha_pedido DESC;

-- Procedimiento 2: registrar_resena
-- Solo permite registrar una reseña si el cliente compró el producto.

-- Prueba 2.1: Cliente que sí compró el producto
CALL registrar_resena(1, 2, 5, 'Muy buen producto');
SELECT * FROM resena WHERE id_producto = 2 ORDER BY fecha DESC;

-- Prueba 2.2: Cliente que no ha comprado el producto
CALL registrar_resena(5, 2, 3, 'No me gustó');
SELECT * FROM resena WHERE id_producto = 2 ORDER BY fecha DESC;

-- Procedimiento 3: actualizar_stock
-- Resta del stock del producto la cantidad indicada.

-- Prueba 3.1: Disminuir stock correctamente
CALL actualizar_stock(2, 1); -- Producto 2, disminuir 1 unidad
SELECT id_producto, nombre, stock FROM producto WHERE id_producto = 2;

-- Prueba 3.2: Intentar disminuir más de lo disponible
CALL actualizar_stock(2, 999); -- Producto 2, stock insuficiente
SELECT id_producto, nombre, stock FROM producto WHERE id_producto = 2;

-- Procedimiento 4: cambiar_estado_pedido
-- Cambia el estado de un pedido si el valor es permitido.

-- Prueba 4.1: Cambiar a un estado válido
CALL cambiar_estado_pedido(1, 'enviado');
SELECT id_pedido, estado FROM pedido WHERE id_pedido = 1;

-- Prueba 4.2: Intentar cambiar a un estado inválido
CALL cambiar_estado_pedido(1, 'retrasado');
SELECT id_pedido, estado FROM pedido WHERE id_pedido = 1;

-- Procedimiento 5: eliminar_resenas_producto
-- Elimina todas las reseñas del producto indicado.

-- Prueba 5.1: Eliminar reseñas de un producto que sí tiene
CALL eliminar_resenas_producto(2); -- Producto 2 con reseñas
SELECT * FROM resena WHERE id_producto = 2;

-- Prueba 5.2: Eliminar reseñas de un producto sin reseñas
CALL eliminar_resenas_producto(99); -- Producto inexistente o sin reseñas
SELECT * FROM resena WHERE id_producto = 99;

-- Procedimiento 6: agregar_producto
-- Inserta un nuevo producto si no existe uno igual (nombre y categoría).

-- Prueba 6.1: Producto nuevo
CALL agregar_producto('Cargador Universal', 'Cargador compatible con varios modelos.', 299.99, 10, 5);
SELECT * FROM producto WHERE nombre = 'Cargador Universal';

-- Prueba 6.2: Producto duplicado (nombre y categoría ya existen)
CALL agregar_producto('Laptop Dell', 'Modelo ya registrado', 15000.00, 5, 1);
SELECT * FROM producto WHERE nombre = 'Laptop Dell';

-- Procedimiento 7: actualizar_cliente
-- Permite modificar el teléfono y/o dirección de un cliente.

-- Prueba 7.1: Actualizar cliente existente
CALL actualizar_cliente(1, '5566778899', 'Calle Actualizada 456');
SELECT * FROM cliente WHERE id_cliente = 1;

-- Prueba 7.2: Cliente no existente
CALL actualizar_cliente(99, '5511223344', 'Dirección falsa');
SELECT * FROM cliente WHERE id_cliente = 99;

-- Procedimiento 8: reporte_stock_bajo
-- Muestra los productos con menos de 5 unidades disponibles.

-- Prueba 8.1: Consulta directa del reporte
CALL reporte_stock_bajo();
SELECT id_producto, nombre, stock FROM producto WHERE stock < 5;

-- Prueba 8.2: Forzar stock bajo y volver a consultar
CALL actualizar_stock(3, 100); -- Baja stock del producto 3
CALL reporte_stock_bajo();
SELECT id_producto, nombre, stock FROM producto WHERE stock < 5;
