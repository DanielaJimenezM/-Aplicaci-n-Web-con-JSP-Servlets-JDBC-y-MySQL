<%-- 
    Document   : ListaProductos
    Created on : 14 jun 2026, 9:05:30 p. m.
    Author     : ddani
--%>

<%@page import="Tienda.com.Producto"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    List<Producto> ProductosLista =(List<Producto>)request.getAttribute("listaproductos");
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Lista de Productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

    <h3>Lista de Productos</h3>

    <table class="table table-bordered mt-3" style="max-width: 500px;">
        <thead>
            <tr class="table-secondary">
                <th>ProductoID</th>
                <th>Nombre</th>
                <th>Precio</th>
                <th>Stock</th>
            </tr>
        </thead>

        <tbody>
            <% for(Producto producto : ProductosLista){ %>

            <tr>
                <td><%= producto.getId()%></td>
                <td><%= producto.getNombre()%></td>
                <td>₡<%= producto.getPrecio()%></td>
                <td><%= producto.getStock()%></td>
            </tr>

            <% } %>
        </tbody>
    </table>

    <a href="Tienda.jsp" class="btn btn-dark">Volver</a>

</body>
</html>