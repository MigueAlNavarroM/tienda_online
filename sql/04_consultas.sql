USE tienda_online;

-- CONSULTA 1: Listar productos disponibles por categoría, ordenados por precio
SELECT 
    c.nombre AS categoria,              -- Muestra el nombre de la categoría (ej. Celulares, Laptops)
    p.nombre AS producto,               -- Muestra el nombre del producto
    p.descripcion,                      -- Muestra la descripción del producto
    p.precio,                           -- Muestra el precio actual del producto
    p.stock                             -- Muestra cuántas unidades disponibles hay
FROM 
    producto p
JOIN 
    categoria c ON p.id_categoria = c.id_categoria  -- Une la tabla producto con su categoría correspondiente
WHERE 
    p.stock > 0                         -- Filtra los productos que tienen al menos 1 en stock
ORDER BY 
    c.nombre ASC,                       -- Ordena primero por nombre de categoría (A-Z)
    p.precio ASC;                       -- Y luego por precio de menor a mayor


-- CONSULTA 2: Mostrar clientes que tienen pedidos pendientes y el total de sus compras
SELECT 
    c.id_cliente,                       -- ID del cliente (clave primaria)
    c.nombre,                           -- Nombre del cliente
    c.correo,                           -- Correo del cliente
    COUNT(p.id_pedido) AS total_pedidos -- Cuenta cuántos pedidos tiene ese cliente (en general)
FROM 
    cliente c
JOIN 
    pedido p ON c.id_cliente = p.id_cliente   -- Une la tabla pedido con cliente para saber quién pidió qué
WHERE 
    p.estado = 'pendiente'             -- Solo toma en cuenta los pedidos que siguen pendientes
GROUP BY 
    c.id_cliente, c.nombre, c.correo;   -- Agrupa por cliente para que el conteo no se mezcle con otros



-- CONSULTA 3: Mostrar los 5 productos con mejor calificación promedio
SELECT 
    p.id_producto,                      -- ID del producto
    p.nombre AS producto,              -- Nombre del producto
    ROUND(AVG(r.calificacion), 2) AS calificacion_promedio, -- Promedio de estrellas (redondeado a 2 decimales)
    COUNT(r.id_resena) AS total_resenas -- Cuántas reseñas recibió ese producto
FROM 
    producto p
JOIN 
    resena r ON p.id_producto = r.id_producto -- Une cada reseña con el producto que evalúa
GROUP BY 
    p.id_producto, p.nombre             -- Agrupa por producto para sacar el promedio de calificaciones por cada uno
ORDER BY 
    calificacion_promedio DESC         -- Ordena del mejor promedio al peor
LIMIT 5;                                -- Solo muestra los 5 mejores productos
