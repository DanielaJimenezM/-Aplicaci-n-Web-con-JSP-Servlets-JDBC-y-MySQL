<%-- 
    Document   : Tienda
    Created on : 10 jun 2026, 8:32:09 p. m.
    Author     : ddani
--%>
<%@page import="Tienda.com.Producto"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
         <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tienda</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <h3>Tienda</h3>
        <form action="TiendaServlet" method="POST" class="mt-4" style="max-width: 400px;">
            
            <div class="mb-3">
                <label class="form-label fw-bold">Nombre:</label>
                <input type="text" name="Nombre" class="form-control" required> 
            </div>  
            
            <div class="mb-3">
                <label class="form-label fw-bold">Precio:</label>
                <input type="number" step="0.01" name="Precio" class="form-control" required>
            </div>
                
            <div class="mb-3">
                 <label class="form-label fw-bold">Stock:</label>
                 <input type="number" name="Stock" class="form-control" required>
            </div>
            
            <button type="submit" class="btn btn-dark w-100">Guardar</button>
        </form>
        <a href="TiendaServlet">Ver Productos</a>                
    </body>
</html>