/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package sistemapedidorestaurante;
import conexion.Conexion;
import java.sql.Connection;
/**
 *
 * @author fiore
 */
public class SistemaPedidoRestaurante {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO code application logic here
        Connection con = Conexion.getConexion();
        
        if(con != null){
            System.out.println("Conexion realizada correctamente");
            
        }
        else{
            System.out.println("No se pudo conectar");
        }
    }
    
}
