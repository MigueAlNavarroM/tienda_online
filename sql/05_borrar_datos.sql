-- borrar registros

USE tienda_online;
-- poder eliminar los registros
-- SET SQL_SAFE_UPDATES = 0;  Desactivar el "Safe Update Mode"
-- SET SQL_SAFE_UPDATES = 1;   Activar el "Safe Update Mode"

DELETE FROM resena;
DELETE FROM detalle_pedido;
DELETE FROM pedido;
DELETE FROM producto;
DELETE FROM categoria;
DELETE FROM cliente;
