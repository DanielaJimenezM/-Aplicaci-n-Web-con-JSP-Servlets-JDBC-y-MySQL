
package Tienda.com;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;


public class ProductoDAO {


    public List<Producto> getProducto() {
        try {
            
        List<Producto> ProductosLista = new ArrayList<Producto>();
        Database db = new Database();
        
            PreparedStatement pstmt = db.getConnection().prepareStatement("SELECT * FROM Productos;");
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()){
                
                Producto producto = new Producto();
                producto.setId(rs.getInt("ProductoID"));
                producto.setNombre(rs.getString("Nombre"));
                producto.setPrecio(rs.getDouble("Precio"));
                producto.setStock(rs.getInt("Stock"));
                ProductosLista.add(producto);
            }
           return ProductosLista;
           
        } catch (SQLException ex) {

            System.getLogger(TiendaServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
        
    }
    
    public boolean GuardarProducto(Producto producto){
        try {
            Database db = new Database();

            PreparedStatement pstmt
                = db.getConnection().prepareStatement("INSERT INTO Productos (Nombre, Precio, Stock) VALUES (?, ?, ?);");

            pstmt.setString(1, producto.getNombre());
            pstmt.setDouble(2, producto.getPrecio());
            pstmt.setInt(3, producto.getStock());
           
            pstmt.execute();
            return true; 
            
        } catch (SQLException ex) {
            System.getLogger(TiendaServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        return false;

    }
}
