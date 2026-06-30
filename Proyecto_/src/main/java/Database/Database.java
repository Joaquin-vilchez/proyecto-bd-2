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
    
    // Método auxiliar para leer variables de entorno con un valor por defecto
    private static String getEnv(String key, String defaultValue) {
        String value = System.getenv(key);
        return (value != null && !value.trim().isEmpty()) ? value : defaultValue;
    }
    
    // NOTA: Driver y URL actualizados para PostgreSQL
    private final String JDBCDriver = "org.postgresql.Driver"; 
    
    // Lee de las variables de entorno, o usa los valores por defecto para desarrollo local
    private final String URL = getEnv("DB_URL", "jdbc:postgresql://localhost:5432/basededatosiiproyecto"); 
    private final String Usuario = getEnv("DB_USER", "postgres"); 
    
    // 👇 AQUÍ ESTÁ LA CORRECCIÓN 👇
    // Cambié "postgres" por "12345" asumiendo que usaste la misma clave que tenías en MySQL. 
    // Si en pgAdmin pusiste otra diferente, solo cámbiala aquí:
    private final String Contraseña = getEnv("DB_PASSWORD", "ney123"); 

    public void Conectar() throws ClassNotFoundException {
        try {
            // 1. PRIMERO cargamos el Driver
            Class.forName(JDBCDriver);
            
            // 2. LUEGO establecemos la conexión
            Conexion = DriverManager.getConnection(URL, Usuario, Contraseña);
            
            // Mensaje para confirmar en la terminal que funcionó
            System.out.println("¡Conexión exitosa a la base de datos PostgreSQL!");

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