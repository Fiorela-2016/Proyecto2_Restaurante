CREATE DATABASE
Sistema_Pedido_Restaurante;
GO

USE Sistema_Pedido_Restaurante;
GO

CREATE TABLE Clientes(
idCliente INT PRIMARY KEY IDENTITY(1,1),
Nombre nVarchar(70) NOT NULL,
Telefono nVarchar(15),
Correo nVarchar(100)
);

INSERT INTO Clientes(Nombre, Telefono, Correo) VALUES
('Luis Fernandez', '8438-1864', 'luis@gamil.com'),
('Maria Porras', '8953-2815', 'maripo@gamil.com');


CREATE TABLE Empleados(
idEmpleado INT PRIMARY KEY IDENTITY(1,1),
Nombre nVarchar(70)NOT NULL,
Cargo nVarchar(50)
);

INSERT INTO Empleados(Nombre, Cargo) VALUES
('Steven Quesada', 'Mesero'),
('Ashley Sanchez', 'Chef');



CREATE TABLE Productos(
idProducto INT PRIMARY KEY IDENTITY(1,1),
Nombre nVarchar (100) NOT NULL,
Precio DECIMAL (10,2) NOT NULL,
Categoria nVarchar (50)
);

INSERT INTO Productos(Nombre, Precio, Categoria) VALUES
('Casado con pollo', 5000, 'Comida'),
('Tacos de barbacoa', 7000, 'Comida'),
('Limonada con hierva buena', 1800, 'Bebida'),
('Tiramisu', 3800, 'Postre');


CREATE TABLE Pedidos(
idPedido INT PRIMARY KEY IDENTITY(1,1),
idCliente INT NOT NULL,
idEmpleado INT NOT NULL,
Fecha DATETIME DEFAULT GETDATE(),
Estado nVarchar (20) DEFAULT 'En preparacion',

FOREIGN KEY(idCliente) REFERENCES Clientes(idCliente),
FOREIGN KEY(idEmpleado) REFERENCES Empleados(idEmpleado)
);

INSERT INTO Pedidos(idCliente, idEmpleado, Estado) VALUES
(1,2, 'En preparacion');


CREATE TABLE DetallePedidos(

idDetalle INT PRIMARY KEY IDENTITY(1,1),
idPedido INT NOT NULL,
idProducto INT NOT NULL,
Cantidad INT NOT NULL,
subtotal Decimal(10,2) NOT NULL,

FOREIGN KEY (idPedido) REFERENCES Pedidos(idPedido),
FOREIGN KEY (idProducto) REFERENCES Productos(idProducto)
);


INSERT INTO DetallePedidos( idPedido, idProducto, Cantidad, subtotal)VALUES
(1,1,1, 5000),
(1,3,2, 3600);