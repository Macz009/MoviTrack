package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {

    Connection con;

    String url = "jdbc:postgresql://localhost:5432/movitrack";

    String usuario = "postgres";

    String clave = "9280";

    public Connection conectar() {

        try {

            Class.forName("org.postgresql.Driver");

            con = DriverManager.getConnection(
                    url,
                    usuario,
                    clave
            );

            System.out.println("Conexion Exitosa");

        } catch (Exception e) {

            System.out.println("Error: " + e.getMessage());

        }

        return con;
    }
}