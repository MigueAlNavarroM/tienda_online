USE tienda_online;
-- clientes
-- Usando dataFake para generar los inserts
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Sra. Reyna Rodríguez López', 'cliente1@mail.com', '5596940045', 'Bajada Tepezala 9656 Planta baja, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Gregorio Gallegos Guillén', 'cliente2@mail.com', '5500296233', 'Arroyo Virginia Santillán 7448, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Srita. Ana María Benítez Soriano', 'cliente3@mail.com', '5573380314', 'Escalinata Sara S/N, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Dr. Yolanda Durán Treviño', 'cliente4@mail.com', '5561314994', 'Manzana Óscar Caballero 402, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Esteban Luna Lara', 'cliente5@mail.com', '5519386754', 'Calle Acuña S/N, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Ignacio Ortiz Villanueva', 'cliente6@mail.com', '5523963192', 'Vía Iztacalco 503, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Roberto Zavala Cruz', 'cliente7@mail.com', '5566089449', 'Paseo Omar 91987 Apartamento 99, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Srita. José Alfredo Barajas Alonso', 'cliente8@mail.com', '5527158480', 'Parque José Juan Tapia 7283, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Ing. Alicia Sandoval Alvarado', 'cliente9@mail.com', '5552951181', 'Jardines San Lorenzo 94441, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Liliana Vidal Zamora', 'cliente10@mail.com', '5510909684', 'Monte Alberto 36732 Interior ?4, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Guillermo Alarcón Santillán', 'cliente11@mail.com', '5597141154', 'Escalinata Angelina 026 Apartamento 59, Ciudad');
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Sr. Antonio Zavala Cruz', 'cliente12@mail.com', '5519072257', 'Salida Gabriel S/N, Ciudad');        
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Bertha Valencia Padilla', 'cliente13@mail.com', '5549210574', 'Carretera Gustavo 7, Ciudad');       
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Samuel Acevedo Castro', 'cliente14@mail.com', '5523644612', 'Explanada Rocío Acosta 2, Ciudad');    
INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('Josefina Ormeño Durán', 'cliente15@mail.com', '5549681961', 'Glorieta Tabasco 9, Ciudad');

-- Categorias
INSERT INTO categoria (id_categoria, nombre, descripcion) VALUES (1, 'Computadoras', 'Equipos de escritorio y laptops de diversas marcas y modelos.');
INSERT INTO categoria (id_categoria, nombre, descripcion) VALUES (2, 'Consolas', 'Consolas de videojuegos como PlayStation, Xbox, y Nintendo Switch.');
INSERT INTO categoria (id_categoria, nombre, descripcion) VALUES (3, 'Celulares', 'Smartphones de distintas marcas y gamas.');
INSERT INTO categoria (id_categoria, nombre, descripcion) VALUES (4, 'Tablets', 'Dispositivos móviles tipo tablet para uso personal o profesional.');
INSERT INTO categoria (id_categoria, nombre, descripcion) VALUES (5, 'Accesorios', 'Teclados, mouses, cargadores, audífonos y otros periféricos.');

-- productos --
-- Computadoras
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Laptop Dell', 'Laptop con procesador Intel Core i5 y 8GB RAM.', 14500.00, 12, 1);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('HP Pavilion', 'Laptop convertible táctil con disco SSD de 512GB.', 17800.00, 8, 1);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('MacBook Air', 'Apple MacBook Air con chip M1 y 256GB SSD.', 24500.00, 6, 1);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Lenovo', 'Notebook de uso diario con 4GB RAM y 1TB HDD.', 10500.00, 10, 1);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Acer Aspire', 'Laptop de 15.6 pulgadas con tarjeta gráfica integrada.', 12500.00, 7, 1);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('patitobook', 'Laptop de 15.6 pulgadas con tarjeta gráfica integrada.', 9500.00, 3, 1);

-- Consolas 
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('PlayStation 5', 'Consola de última generación con mando DualSense.', 13500.00, 5, 2);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Xbox Series X', 'Consola potente con 1TB de almacenamiento.', 13200.00, 4, 2);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Nintendo Switch OLED', 'Versión mejorada con pantalla OLED de 7 pulgadas.', 9200.00, 9, 2);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('PlayStation 4 Slim', 'Consola compacta de 1TB ideal para todo público.', 7500.00, 10, 2);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Xbox Series S', 'Versión digital con alto rendimiento a menor precio.', 8400.00, 7, 2);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('PSP Vita', 'consola portatil y pantalla touch.', 5600.00, 9, 2);

-- Celulares 
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('iPhone 14', 'Smartphone de Apple con cámara dual y A15 Bionic.', 21000.00, 6, 3);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Samsung Galaxy S23', 'Teléfono Android con cámara de 50 MP.', 19500.00, 5, 3);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Xiaomi Redmi Note 12', 'Gama media con batería de larga duración.', 6800.00, 14, 3);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Motorola G Power', 'Smartphone con 3 días de batería.', 6200.00, 11, 3);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Huawei P40 Lite', 'Buen rendimiento con cámara cuádruple.', 7400.00, 9, 3);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Realme 11 Pro+', 'Smartphone con cámara de 200 MP y diseño premium.', 8200.00, 7, 3);
-- Tablets 
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('iPad 10ª generación', 'Pantalla de 10.9" y chip A14 Bionic.', 14500.00, 8, 4);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Samsung Galaxy Tab S6 Lite', 'Tableta con S Pen y pantalla de 10.4".', 9500.00, 6, 4);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Lenovo Tab M10', 'Tablet accesible para el hogar y entretenimiento.', 4600.00, 10, 4);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Huawei MatePad 11', 'Tablet con HarmonyOS y 6GB de RAM.', 10500.00, 7, 4);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Amazon Fire HD 10', 'Tablet económica con Alexa integrada.', 3800.00, 15, 4);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Xiaomi Pad 6', 'Tablet con Snapdragon 870 y pantalla 2.8K.', 9900.00, 6, 4);

-- Accesorios
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Audífonos Sony WH-1000XM4', 'Cancelación activa de ruido y alta fidelidad.', 6700.00, 10, 5);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Mouse Logitech M185', 'Mouse inalámbrico compacto.', 350.00, 25, 5);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Teclado mecánico Redragon Kumara', 'Retroiluminado con switches azules.', 1100.00, 12, 5);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Cargador USB-C Samsung', 'Carga rápida compatible con móviles y tablets.', 500.00, 20, 5);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Memoria USB 64GB SanDisk', 'Almacenamiento portátil de alta velocidad.', 220.00, 30, 5);
INSERT INTO producto (nombre, descripcion, precio, stock, id_categoria) VALUES ('Webcam Logitech C920', 'Cámara HD ideal para videollamadas.', 1250.00, 13, 5);

-- INSERTS para emular casos de uso 
-- Pedidos
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (2, '2025-08-03', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (4, '2025-08-04', 'entregado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (6, '2025-08-04', 'enviado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (8, '2025-08-04', 'cancelado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (9, '2025-08-05', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (10, '2025-08-05', 'entregado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (11, '2025-08-05', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (1, '2025-08-05', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (1, '2025-08-06', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (1, '2025-08-07', 'enviado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (1, '2025-08-08', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (1, '2025-08-09', 'pendiente'); -- Quinto pedido pendiente para el cliente 
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (13, '2025-08-10', 'entregado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (14, '2025-08-10', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (15, '2025-08-11', 'cancelado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (5, '2025-08-11', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (7, '2025-08-12', 'entregado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (3, '2025-08-12', 'cancelado');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (12, '2025-08-13', 'pendiente');
INSERT INTO pedido (id_cliente, fecha_pedido, estado) VALUES (6, '2025-08-13', 'entregado');

-- Detalle de pedidos
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (1, 28, 3, 500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (2, 5, 2, 12500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (3, 3, 2, 24500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (4, 17, 3, 7400.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (5, 5, 1, 12500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (6, 2, 2, 17800.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (7, 25, 3, 6700.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (8, 20, 1, 9500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (9, 10, 1, 7500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (10, 27, 1, 1100.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (11, 16, 3, 6200.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (12, 13, 3, 21000.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (13, 7, 1, 13500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (14, 3, 3, 24500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (15, 1, 1, 14500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (16, 21, 2, 4600.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (17, 6, 1, 9500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (18, 14, 2, 19500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (19, 22, 2, 10500.00);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (20, 8, 1, 13200.00);

-- Reseñas 
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (2, 2, 4, 'Buena laptop, me ha funcionado excelente.', '2025-08-03');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (1, 4, 5, 'Gran rendimiento y velocidad.', '2025-08-04');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (14, 6, 3, 'Buen diseño pero algo lento.', '2025-08-05');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (8, 8, 4, 'Consola fluida y sin fallos.', '2025-08-05');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (9, 9, 5, 'Ideal para jugar con amigos.', '2025-08-06');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (17, 10, 5, 'Celular excelente en batería.', '2025-08-06');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (25, 11, 4, 'Tablet ligera y muy fluida.', '2025-08-07');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (20, 1, 5, 'Me encantó la pantalla y el diseño.', '2025-08-08');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (30, 1, 4, 'Accesorio funcional.', '2025-08-09');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (5, 1, 5, 'La laptop es muy potente.', '2025-08-10');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (4, 13, 4, 'Funciona bien para la escuela.', '2025-08-10');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (16, 14, 3, 'Buena calidad, aunque esperaba más.', '2025-08-11');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (19, 15, 4, 'Muy útil y rápida.', '2025-08-11');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (6, 5, 4, 'Excelente relación calidad/precio.', '2025-08-12');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (24, 7, 5, 'Muy buena tablet.', '2025-08-12');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (12, 3, 5, 'Muy buen rendimiento en juegos.', '2025-08-13');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (28, 12, 4, 'Tablet cómoda para viajes.', '2025-08-13');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (11, 6, 3, 'Esperaba más de este mouse.', '2025-08-14');
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (3, 13, 2, 'No me gustó el diseño.', '2025-08-14'); 
INSERT INTO resena (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (7, 9, 1, 'Producto defectuoso.', '2025-08-14'); 
