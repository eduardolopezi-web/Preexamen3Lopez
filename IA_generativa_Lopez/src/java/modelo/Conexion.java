package modelo;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {
    public static Connection getConexion() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/ia_tips",
                "root",
                ""
            );
        } catch (Exception e) {
            System.out.println("Error: " + e);
        }
        return con;
    }
}