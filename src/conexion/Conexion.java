/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
//
package conexion;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
/**
 *
 * @author fiore
 */
public class Conexion {
    //
    private static final String URL = "jdbc:sqlserver://fiorela\\SQLEXPRESs;databaseName=Sistema_Pedido_Restaurante;encrypt=true;trustServerCertificate=true;integratedSecurity=true";

    
    public static Connection getConexion(){
        Connection conexion = null;
        
        try{
            conexion = DriverManager.getConnection(URL);
            System.out.println("Conexion exitosa a la base de datos");
        }catch(SQLException e){
            System.out.println("Error al conectar con la base de datos. ");
            e.printStackTrace();
        }
        return conexion;
    }
    public static void cerrarConexion(Connection conexion){
        try {
            if(conexion != null){
                conexion.close();
                System.out.println("Conexion cerrada. ");
            }
        } catch(SQLException e){
            e.printStackTrace();
        }
    }
}
