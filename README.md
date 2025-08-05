# Proyecto Final - Sistema de Gestión de Tienda Online

Este proyecto fue desarrollado como parte de la asignatura de Bases de Datos impartida por el profesor Guillermo Monroy en la Universidad Autónoma Metropolitana. El objetivo fue aplicar los conocimientos adquiridos sobre modelado de datos, consultas SQL, procedimientos almacenados, optimización con índices y desarrollo por capas en Java con el uso de Maven.

## Contenido del proyecto

- Proyecto Maven organizado por capas
- Base de datos MySQL llamada tienda_online
- Scripts SQL para creación de tablas, inserción de datos, consultas y procedimientos
- Generación de datos de prueba con la biblioteca DataFaker
- Ocho procedimientos almacenados funcionales y validados
- Capturas de pantalla de pruebas realizadas en MySQL Workbench
- Documento final con desarrollo, análisis y conclusiones

## Tecnologías utilizadas

- Java 17
- MySQL 8
- Maven
- DataFaker
- MySQL Workbench
- Git y GitHub

## Estructura del repositorio


SISTEMA_TIENDA/
│
├── sql/
│   ├── 00_crear_base_datos.sql
│   ├── 01_crea_tablas.sql
│   ├── 02_insertar_datos.sql
│   ├── 03_procedimientos.sql
│   ├── 04_consultas.sql
│   ├── 05_borrar_datos.sql
│   ├── 06_crea_indices.sql
│   └── 07_pruebas.sql
│
├── src/
│   └── main/java/com/mike/tienda/
│       ├── datos/
│       ├── modelo/
│       ├── negocio/
│       └── util/
│           └── GeneradorDatos.java
│           └── App.java
│
├── .gitignore
├── pom.xml
└── README.md



## Cómo ejecutar el proyecto

1. Clonar el repositorio:
   
   git clone https://github.com/MigueAlNavarroM/tienda_online.git
   
2. Abrir el archivo sql/00_crear_base_datos.sql en MySQL Workbench y ejecutarlo.
3. Ejecutar la clase Java que genera los datos de prueba usando:
   
   mvn compile
   mvn exec:java
   
4. Ejecutar los scripts SQL de consultas y procedimientos.
5. Revisar el documento final para ver las pruebas realizadas y los resultados obtenidos.

## Autor

- Miguel Ángel Navarro Moreno  
- Matrícula: 2213063606  
- Universidad Autónoma Metropolitana  
- Curso: Bases de Datos  

## Agradecimientos

Agradezco al profesor Guillermo Monroy por su guía, paciencia y enseñanzas durante este curso. Este proyecto me permitió comprender a fondo cómo se diseña, implementa y prueba una base de datos en un entorno realista, aplicando buenas prácticas y enfrentando retos técnicos de forma estructurada.
