USE tienda_online;
-- Registrar un nuevo pedido, validando:
-- Que el cliente no tenga más de 5 pedidos en estado 'pendiente'
-- Que haya stock suficiente para cada producto solicitado
-- Que se actualice el stock del producto después del pedido
DELIMITER $$

CREATE PROCEDURE registrar_pedido(
    IN p_id_cliente INT,
    IN p_id_producto INT,
    IN p_cantidad INT,
    IN p_precio_unitario DECIMAL(10,2)
)
BEGIN
    DECLARE v_stock_actual INT;
    DECLARE v_pedidos_pendientes INT;
    DECLARE v_id_pedido INT;

    -- Verificar cuántos pedidos pendientes tiene el cliente
    SELECT COUNT(*) INTO v_pedidos_pendientes
    FROM pedido
    WHERE id_cliente = p_id_cliente AND estado = 'pendiente';

    IF v_pedidos_pendientes >= 5 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente ya tiene 5 pedidos pendientes.';
    ELSE
        -- Verificar stock actual del producto
        SELECT stock INTO v_stock_actual
        FROM producto
        WHERE id_producto = p_id_producto;
        IF v_stock_actual < p_cantidad THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No hay suficiente stock para el producto.';
        ELSE
            -- Insertar nuevo pedido con fecha actual y estado pendiente
            INSERT INTO pedido(id_cliente, fecha_pedido, estado)
            VALUES (p_id_cliente, CURDATE(), 'pendiente');
            -- Obtener ID del nuevo pedido
            SET v_id_pedido = LAST_INSERT_ID();
            -- Insertar detalle del pedido
            INSERT INTO detalle_pedido(id_pedido, id_producto, cantidad, precio_unitario)
            VALUES (v_id_pedido, p_id_producto, p_cantidad, p_precio_unitario);
            -- Actualizar stock
            UPDATE producto
            SET stock = stock - p_cantidad
            WHERE id_producto = p_id_producto;
        END IF;
    END IF;
END $$

DELIMITER ;
-- ejemplo para probar CALL registrar_pedido(3, 10, 2, 12500.00);

-- Este procedimiento sirve para que solo los clientes que realmente compraron un producto puedan dejar una reseña.
DELIMITER $$

CREATE PROCEDURE registrar_resena(
    IN p_id_cliente INT,
    IN p_id_producto INT,
    IN p_calificacion INT,
    IN p_comentario TEXT
)
BEGIN
    DECLARE v_existencia INT;

    -- Verificar si el cliente ha comprado el producto
    SELECT COUNT(*) INTO v_existencia
    FROM pedido pe
    JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
    WHERE pe.id_cliente = p_id_cliente
      AND dp.id_producto = p_id_producto;

    IF v_existencia = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente no ha comprado este producto.';
    ELSE
        -- Insertar reseña
        INSERT INTO resena(id_producto, id_cliente, calificacion, comentario, fecha)
        VALUES (p_id_producto, p_id_cliente, p_calificacion, p_comentario, CURDATE());
    END IF;
END $$

DELIMITER ;
-- Ejemplo para probar CALL registrar_resena(3, 10, 5, 'Producto excelente, llegó a tiempo y funciona perfecto.');

-- Procedimiento 3: Actualizar stock tras un pedido Este procedimiento sirve para restar del inventario la cantidad de productos vendidos en un pedido ya realizado.
DELIMITER $$

CREATE PROCEDURE actualizar_stock(
    IN p_id_producto INT,
    IN p_cantidad INT
)
BEGIN
    DECLARE v_stock_actual INT;

    -- Obtener el stock actual
    SELECT stock INTO v_stock_actual
    FROM producto
    WHERE id_producto = p_id_producto;

    -- Verificar si hay suficiente stock
    IF v_stock_actual < p_cantidad THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock insuficiente para actualizar.';
    ELSE
        -- Actualizar el stock
        UPDATE producto
        SET stock = stock - p_cantidad
        WHERE id_producto = p_id_producto;
    END IF;
END $$

DELIMITER ;
-- CALL actualizar_stock(10, 2);

-- Procedimiento 4: Cambiar el estado de un pedido Este procedimiento permite ctualizar el estado de un pedido existente, por ejemplo, cuando pasa de “pendiente” a “enviado” o a “entregado”.

DELIMITER $$

CREATE PROCEDURE cambiar_estado_pedido(
    IN p_id_pedido INT,
    IN p_nuevo_estado VARCHAR(20)
)
BEGIN
    -- Validar estado
    IF p_nuevo_estado NOT IN ('pendiente', 'enviado', 'entregado', 'cancelado') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Estado inválido. Solo se permiten: pendiente, enviado, entregado, cancelado.';
    ELSE
        -- Actualizar estado del pedido
        UPDATE pedido
        SET estado = p_nuevo_estado
        WHERE id_pedido = p_id_pedido;
    END IF;
END $$

DELIMITER ;
-- CALL cambiar_estado_pedido(5, 'enviado');

-- Procedimiento 5: Eliminar reseñas de un producto y actualizar promedio Este procedimiento sirve para borrar todas las reseñas de un producto específico.
DELIMITER $$

CREATE PROCEDURE eliminar_resenas_producto(
    IN p_id_producto INT
)
BEGIN
    DECLARE v_total INT;

    -- Contar cuántas reseñas tiene el producto
    SELECT COUNT(*) INTO v_total
    FROM resena
    WHERE id_producto = p_id_producto;

    -- Si hay reseñas, se eliminan
    IF v_total > 0 THEN
        DELETE FROM resena
        WHERE id_producto = p_id_producto;
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Este producto no tiene reseñas para eliminar.';
    END IF;
END $$

DELIMITER ;
-- CALL eliminar_resenas_producto(12);

-- Procedimiento 6: Agregar un nuevo producto verificado Este procedimiento se encarga de insertar un nuevo producto, pero solo si no existe ya otro con el mismo nombre en la misma categoría.
DELIMITER $$

CREATE PROCEDURE agregar_producto(
    IN p_nombre VARCHAR(100),
    IN p_descripcion TEXT,
    IN p_precio DECIMAL(10,2),
    IN p_stock INT,
    IN p_id_categoria INT
)
BEGIN
    -- Verificar si ya existe un producto con el mismo nombre y categoría
    IF EXISTS (
        SELECT 1 FROM producto
        WHERE nombre = p_nombre AND id_categoria = p_id_categoria
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ya existe un producto con el mismo nombre en esta categoría.';
    ELSE
        INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria)
        VALUES (p_nombre, p_descripcion, p_precio, p_stock, p_id_categoria);
    END IF;
END $$

DELIMITER ;
-- CALL agregar_producto(
--   'Teclado Logitech K120',
--   'Teclado USB con diseño resistente.',
--   350.00,
--   15,
--   5
-- );

-- Procedimiento 7: Actualizar información de un cliente Este procedimiento sirve para modificar los datos de contacto de un cliente, como su número de teléfono o su dirección.
DELIMITER $$

CREATE PROCEDURE actualizar_cliente(
    IN p_id_cliente INT,
    IN p_telefono VARCHAR(20),
    IN p_direccion TEXT
)
BEGIN
    -- Verificar si el cliente existe
    IF EXISTS (
        SELECT 1 FROM cliente
        WHERE id_cliente = p_id_cliente
    ) THEN
        -- Actualizar teléfono y dirección
        UPDATE cliente
        SET telefono = p_telefono,
            direccion = p_direccion
        WHERE id_cliente = p_id_cliente;
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente no existe.';
    END IF;
END $$

DELIMITER ;
-- CALL actualizar_cliente(4, '5556789012', 'Nueva dirección 123, Ciudad Actualizada');

-- Procedimiento 8: Reporte de productos con stock bajo Este procedimiento genera un reporte con los productos que tienen menos de 5 unidades disponibles en inventario.
DELIMITER $$

CREATE PROCEDURE reporte_stock_bajo()
BEGIN
    SELECT 
        p.id_producto,
        p.nombre AS producto,
        p.stock,
        p.precio,
        c.nombre AS categoria
    FROM 
        producto p
    JOIN 
        categoria c ON p.id_categoria = c.id_categoria
    WHERE 
        p.stock < 5
    ORDER BY 
        p.stock ASC;
END $$

DELIMITER ;
-- CALL reporte_stock_bajo();



