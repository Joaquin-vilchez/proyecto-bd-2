package Database;

import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoDatabase;

public class DatabaseNOSQL {
    
    public static MongoDatabase conectar() {
        // Tu link de conexión
        String uri = "mongodb+srv://joaquimvilchezquispe_db_user:MfvUPXZLr7hpneic@cluster0.j2piz0u.mongodb.net/?appName=Cluster0";
        
        try {
            MongoClient mongoClient = MongoClients.create(uri);
            MongoDatabase mongoDatabase = mongoClient.getDatabase("tesla_motors_db"); 
            
            System.out.println("¡Conexion exitosa a MongoDB Atlas para el proyecto Tesla!");
            return mongoDatabase;
            
        } catch (Exception e) {
            System.err.println("Error de conexión: " + e.getMessage());
            return null;
        }
    }

    // ESTE ES EL BOTÓN DE ENCENDIDO (Método main)
    public static void main(String[] args) {
        System.out.println("Probando la conexión a la base de datos...");
        conectar();
    }
}