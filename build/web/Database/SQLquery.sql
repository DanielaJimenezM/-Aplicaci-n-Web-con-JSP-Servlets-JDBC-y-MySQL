CREATE DATABASE Tienda;

USE Tienda;
SELECT * FROM Productos;

CREATE TABLE Productos(
	ProductoID int auto_increment primary KEY,
    Nombre varchar(50),
    Precio double,
    Stock int
    
);
INSERT INTO Productos (Nombre, Precio, Stock)
VALUES
('Leche Pinito',1355,4),
('Coca Cola 1,5L',1500,4),
('Atun Sardimar',2155,8),
('Arroz Tío Pelón 1kg', 1250, 10),
('Galletas Oreo', 950, 8);