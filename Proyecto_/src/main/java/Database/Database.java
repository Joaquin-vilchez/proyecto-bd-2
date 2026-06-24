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

    // Driver JDBC de PostgreSQL.
    private final String JDBCDriver = "org.postgresql.Driver";

    // Datos de conexion. Se pueden sobreescribir con variables de entorno
    // (DB_URL, DB_USER, DB_PASSWORD) para no exponer credenciales en el codigo.
    private final String URL = getEnvOrDefault("DB_URL", "jdbc:postgresql://localhost:5432/basededatosiiproyecto");
    private final String Usuario = getEnvOrDefault("DB_USER", "postgres");
    private final String Contraseña = getEnvOrDefault("DB_PASSWORD", "postgres");

    private static String getEnvOrDefault(String key, String defaultValue) {
        String value = System.getenv(key);
        return (value == null || value.isBlank()) ? defaultValue : value;
    }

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