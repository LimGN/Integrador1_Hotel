package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    Connection con;
    private static final String URL = "jdbc:mysql://localhost:3307/hotel_palacio_ensueno";
    private static final String USER = "root";
    private static final String PASSWORD = ""; // XAMPP: vacío

    public Connection getConexion() {
        try {
            // 1. Cargar el driver (opcional en versiones modernas)
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // 2. Establecer conexión
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            
            // 3. Verificar que la conexión no sea nula
            if (con != null) {
                System.out.println("✅ Conexión exitosa a la base de datos");
                System.out.println("   URL: " + URL);
                System.out.println("   Usuario: " + USER);
            }
            
        } catch (ClassNotFoundException e) {
            System.err.println("❌ Error: Driver MySQL no encontrado");
            System.err.println("   " + e.getMessage());
        } catch (SQLException e) {
            System.err.println("❌ Error de conexión a la base de datos");
            System.err.println("   Código de error: " + e.getErrorCode());
            System.err.println("   Mensaje: " + e.getMessage());
            System.err.println("   Estado SQL: " + e.getSQLState());
        } catch (Exception e) {
            System.err.println("❌ Error desconocido: " + e.getMessage());
            e.printStackTrace();
        }
        
        return con;
    }
    
    // Método para probar la conexión (para depuración)
    public static void main(String[] args) {
        Conexion conexion = new Conexion();
        Connection conn = conexion.getConexion();
        if (conn != null) {
            try {
                System.out.println("✅ Conexión verificada con éxito");
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}