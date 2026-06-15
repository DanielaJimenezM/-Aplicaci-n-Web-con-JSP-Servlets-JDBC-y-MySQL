package Tienda.com;


public class Producto {
    private String Nombre;
    private double Precio;
    private int Stock;
    private int id;
    
    public Producto() {
    }
    public int getId() {
        return id;
    }
    public double getPrecio() {
        return Precio;
    }
  public String getNombre() {
        return Nombre;
    }
   
    public int getStock() {
        return Stock;
    }

    public void setStock(int Stock) {
        this.Stock = Stock;
    }
    
    public void setNombre(String Nombre) {
        this.Nombre = Nombre;
    }
    public void setPrecio(double Precio) {
        this.Precio = Precio;
    }

   

    public void setId(int id) {
        this.id = id;
    }
    
}
