package Database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Fabrizio
 */
public class Database {

    protected Connection Conexion;
    
    // NOTA: Driver actualizado para la versión de MySQL 8.0+
    private final String JDBCDriver = "com.mysql.cj.jdbc.Driver"; 
    private final String URL = "jdbc:mysql://localhost:3306/basededatosiiproyecto"; 

    private final String Usuario = "root";
    // Asegúrate de que esta sea tu contraseña real de MySQL Workbench
    private final String Contraseña = "12345"; 

    public void Conectar() throws ClassNotFoundException {
        try {
            // 1. PRIMERO cargamos el Driver
            Class.forName(JDBCDriver);
            
            // 2. LUEGO establecemos la conexión
            Conexion = DriverManager.getConnection(URL, Usuario, Contraseña);
            
            // Mensaje para confirmar en la terminal que funcionó
            System.out.println("¡Conexión exitosa a la base de datos!");

        } catch (SQLException ex) {
            System.err.println("Error: No se pudo conectar a la base de datos.");
            Logger.getLogger(Database.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    public void CerrarConexion() throws SQLException {
        if (Conexion != null) {
            if (!Conexion.isClosed()) {
                Conexion.close();
                System.out.println("Conexión cerrada correctamente.");
            }
        }
    }
}