-- ------------------------------
-- Script 00: Crear base de datos y ejecutar scripts principales
-- Proyecto: Tienda en línea de productos electrónicos
-- Autor: Mike
-- Fecha: 04/08/2025
-- ---------------------------------
-- elimina y crea la base de datos desde cero
DROP DATABASE IF EXISTS tienda_online;
CREATE DATABASE tienda_online
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Usamos la base de datos creada
USE tienda_online;

-- --------------------------------------------------
-- Ejecutar los scripts en orden lógico
-- NOTA: se debe ejecutar en consola desde la carpeta donde se encuntra este sql

-- Crear tablas
SOURCE 01_crea_tablas.sql;

-- Insertar datos de prueba
SOURCE 02_insertar_datos.sql;

-- Procedimientos almacenados
SOURCE 03_procedimientos.sql;

-- Consultas y reportes
SOURCE 04_consultas.sql;

-- Fin del script maestro

