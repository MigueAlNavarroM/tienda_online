/// poblacion de datos en las entidades mediante datFaker
/// compilar: mvn compile 
/// ejecutar: mvn exec:java

package com.mike.tienda.util;

import java.util.Locale;

import net.datafaker.Faker;

public class GeneradorDatos {
    public static void main(String[] args) {
        Faker faker = new Faker(new Locale("es-MX"));
        System.out.println("USE tienda_online;"); // para no olvidar que use la base de datos
        // ------------clientes---------------
        System.out.println("-- clientes"); // para separar
        for (int i = 1; i <= 15; i++) {
            String nombre = faker.name().fullName().replace("'", "");
            String correo = "cliente" + i + "@mail.com";
            String telefono = "55" + faker.number().digits(8);
            String direccion = faker.address().streetAddress().replace("'", "") + ", Ciudad";

            System.out.println(
                "INSERT INTO cliente (nombre, correo, telefono, direccion) VALUES ('" +
                nombre + "', '" + correo + "', '" + telefono + "', '" + direccion + "');"
            );
        }
    }
}
