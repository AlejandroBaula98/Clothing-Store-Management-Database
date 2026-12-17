-- ====
-- BASE DE DATOS: DB_TIENDA_ROPA
-- ====

CREATE DATABASE DB_TIENDA_ROPA;
GO

USE DB_TIENDA_ROPA;
GO


-- 1 Tabla Sucursal

CREATE TABLE Sucursal (
    IdSucursal INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Provincia NVARCHAR(50) NOT NULL,
    Direccion NVARCHAR(200) NOT NULL,
    Telefono NVARCHAR(20)
);
GO


-- 2 Tabla Marca

CREATE TABLE Marca (
    IdMarca INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL UNIQUE
);
GO


-- 3 Tabla Categoria

CREATE TABLE Categoria (
    IdCategoria INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL UNIQUE
);
GO


-- 4 Tabla Temporada

CREATE TABLE Temporada (
    IdTemporada INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL
);
GO


-- 5 Tabla Cliente

CREATE TABLE Cliente (
    IdCliente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Apellidos NVARCHAR(100) NOT NULL,
    Identificacion NVARCHAR(20),
    Correo NVARCHAR(100) UNIQUE,
    Telefono NVARCHAR(20),
    Direccion NVARCHAR(100) 
);
GO


-- 6 Tabla Proveedor

CREATE TABLE Proveedor (
    IdProveedor INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(100) UNIQUE,
    Direccion NVARCHAR(100),
    Telefono NVARCHAR(20)
);
GO


-- 7 Tabla Producto

CREATE TABLE Producto (
    IdProducto INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Talla NVARCHAR(20) NOT NULL,
    Color NVARCHAR(50) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL CHECK (Precio > 0),
    IdMarca INT NOT NULL,
    IdCategoria INT NOT NULL,
    IdTemporada INT NOT NULL,

    FOREIGN KEY (IdMarca) REFERENCES Marca(IdMarca),
    FOREIGN KEY (IdCategoria) REFERENCES Categoria(IdCategoria),
    FOREIGN KEY (IdTemporada) REFERENCES Temporada(IdTemporada)
);
GO


-- 8 Tabla Inventario

CREATE TABLE Inventario (
    IdInventario INT IDENTITY(1,1) PRIMARY KEY,
    IdSucursal INT NOT NULL,
    IdProducto INT NOT NULL,
    Existencia INT NOT NULL DEFAULT 0 CHECK (Existencia >= 0),

    FOREIGN KEY (IdSucursal) REFERENCES Sucursal(IdSucursal),
    FOREIGN KEY (IdProducto) REFERENCES Producto(IdProducto)
);
GO


-- 9 Tabla Venta

CREATE TABLE Venta (
    IdVenta INT IDENTITY(1,1) PRIMARY KEY,
    Fecha DATE NOT NULL DEFAULT GETDATE(),
    Tipo NVARCHAR(30) NOT NULL,
    Total DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (Total >= 0),
    IdCliente INT NOT NULL,
    IdSucursal INT NOT NULL,

    FOREIGN KEY (IdCliente) REFERENCES Cliente(IdCliente),
    FOREIGN KEY (IdSucursal) REFERENCES Sucursal(IdSucursal),

    CHECK (Tipo IN ('Fisica', 'En linea'))
);
GO


-- 10 Tabla DetalleVenta

CREATE TABLE DetalleVenta (
    IdVenta INT NOT NULL,
    IdProducto INT NOT NULL,
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario DECIMAL(10,2) NOT NULL CHECK (PrecioUnitario > 0),
    Subtotal DECIMAL(10,2) NOT NULL CHECK (Subtotal >= 0),

    PRIMARY KEY (IdVenta, IdProducto),

    FOREIGN KEY (IdVenta) REFERENCES Venta(IdVenta),
    FOREIGN KEY (IdProducto) REFERENCES Producto(IdProducto)
);
GO


-- 11 Tabla Compra

CREATE TABLE Compra (
    IdCompra INT IDENTITY(1,1) PRIMARY KEY,
    Fecha DATE NOT NULL DEFAULT GETDATE(),
    Total DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (Total >= 0),
    IdProveedor INT NOT NULL,
    IdSucursal INT NOT NULL,

    FOREIGN KEY (IdProveedor) REFERENCES Proveedor(IdProveedor),
    FOREIGN KEY (IdSucursal) REFERENCES Sucursal(IdSucursal)
);
GO


-- 12 Tabla DetalleCompra

CREATE TABLE DetalleCompra (
    IdCompra INT NOT NULL,
    IdProducto INT NOT NULL,
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario DECIMAL(10,2) NOT NULL CHECK (PrecioUnitario > 0),
    Subtotal DECIMAL(10,2) NOT NULL CHECK (Subtotal >= 0),

    PRIMARY KEY (IdCompra, IdProducto),

    FOREIGN KEY (IdCompra) REFERENCES Compra(IdCompra),
    FOREIGN KEY (IdProducto) REFERENCES Producto(IdProducto)
);
GO
 

-- Agregar Registros

-- SUCURSAL (50 registros)
INSERT INTO Sucursal (Nombre, Provincia, Direccion, Telefono) VALUES
('Tienda San Jose Centro', 'San Jose', 'Direccion demo 01', NULL),
('Tienda Escazu', 'San Jose', 'Direccion demo 02', NULL),
('Tienda Desamparados', 'San Jose', 'Direccion demo 03', NULL),
('Tienda Curridabat', 'San Jose', 'Direccion demo 04', NULL),
('Tienda Moravia', 'San Jose', 'Direccion demo 05', NULL),
('Tienda Tibas', 'San Jose', 'Direccion demo 06', NULL),
('Tienda Santa Ana', 'San Jose', 'Direccion demo 07', NULL),
('Tienda Goicoechea', 'San Jose', 'Direccion demo 08', NULL),
('Tienda Perez Zeledon', 'San Jose', 'Direccion demo 09', NULL),
('Tienda Alajuelita', 'San Jose', 'Direccion demo 10', NULL),
('Tienda Alajuela Centro', 'Alajuela', 'Direccion demo 11', NULL),
('Tienda San Ramon', 'Alajuela', 'Direccion demo 12', NULL),
('Tienda Grecia', 'Alajuela', 'Direccion demo 13', NULL),
('Tienda Atenas', 'Alajuela', 'Direccion demo 14', NULL),
('Tienda Naranjo', 'Alajuela', 'Direccion demo 15', NULL),
('Tienda Palmares', 'Alajuela', 'Direccion demo 16', NULL),
('Tienda Orotina', 'Alajuela', 'Direccion demo 17', NULL),
('Tienda Cartago Centro', 'Cartago', 'Direccion demo 18', NULL),
('Tienda Paraiso', 'Cartago', 'Direccion demo 19', NULL),
('Tienda La Union', 'Cartago', 'Direccion demo 20', NULL),
('Tienda Turrialba', 'Cartago', 'Direccion demo 21', NULL),
('Tienda Oreamuno', 'Cartago', 'Direccion demo 22', NULL),
('Tienda Heredia Centro', 'Heredia', 'Direccion demo 23', NULL),
('Tienda Barva', 'Heredia', 'Direccion demo 24', NULL),
('Tienda Santo Domingo', 'Heredia', 'Direccion demo 25', NULL),
('Tienda San Rafael', 'Heredia', 'Direccion demo 26', NULL),
('Tienda Belen', 'Heredia', 'Direccion demo 27', NULL),
('Tienda San Pablo', 'Heredia', 'Direccion demo 28', NULL),
('Tienda Liberia', 'Guanacaste', 'Direccion demo 29', NULL),
('Tienda Nicoya', 'Guanacaste', 'Direccion demo 30', NULL),
('Tienda Santa Cruz', 'Guanacaste', 'Direccion demo 31', NULL),
('Tienda Canas', 'Guanacaste', 'Direccion demo 32', NULL),
('Tienda Tilaran', 'Guanacaste', 'Direccion demo 33', NULL),
('Tienda Puntarenas Centro', 'Puntarenas', 'Direccion demo 34', NULL),
('Tienda Esparza', 'Puntarenas', 'Direccion demo 35', NULL),
('Tienda Quepos', 'Puntarenas', 'Direccion demo 36', NULL),
('Tienda Jaco', 'Puntarenas', 'Direccion demo 37', NULL),
('Tienda Golfito', 'Puntarenas', 'Direccion demo 38', NULL),
('Tienda Limon Centro', 'Limon', 'Direccion demo 39', NULL),
('Tienda Guapiles', 'Limon', 'Direccion demo 40', NULL),
('Tienda Siquirres', 'Limon', 'Direccion demo 41', NULL),
('Tienda Cahuita', 'Limon', 'Direccion demo 42', NULL),
('Tienda San Jose Centro', 'San Jose', 'Direccion demo 43', NULL),
('Tienda Escazu', 'San Jose', 'Direccion demo 44', NULL),
('Tienda Desamparados', 'San Jose', 'Direccion demo 45', NULL),
('Tienda Curridabat', 'San Jose', 'Direccion demo 46', NULL),
('Tienda Moravia', 'San Jose', 'Direccion demo 47', NULL),
('Tienda Tibas', 'San Jose', 'Direccion demo 48', NULL),
('Tienda Santa Ana', 'San Jose', 'Direccion demo 49', NULL),
('Tienda Goicoechea', 'San Jose', 'Direccion demo 50', NULL);
GO
 

-- MARCA (50 registros)
INSERT INTO Marca (Nombre) VALUES
('Zara'),
('H&M'),
('Nike'),
('Adidas'),
('Puma'),
('Levi''s'),
('Gap'),
('Tommy Hilfiger'),
('Calvin Klein'),
('Ralph Lauren'),
('Lacoste'),
('Under Armour'),
('Reebok'),
('New Balance'),
('Columbia'),
('The North Face'),
('Patagonia'),
('Forever 21'),
('Old Navy'),
('Banana Republic'),
('Uniqlo'),
('Mango'),
('Bershka'),
('Pull & Bear'),
('Stradivarius'),
('Massimo Dutti'),
('Guess'),
('Diesel'),
('Hugo Boss'),
('Armani Exchange'),
('Aeropostale'),
('American Eagle'),
('Hollister'),
('Abercrombie & Fitch'),
('Vans'),
('Converse'),
('Champion'),
('Fila'),
('Kappa'),
('Umbro'),
('Wrangler'),
('Lee'),
('Dockers'),
('Quiksilver'),
('Billabong'),
('Rip Curl'),
('Oakley'),
('Carhartt'),
('Dickies'),
('Timberland');
GO

-- CATEGORIA (50 registros)

INSERT INTO Categoria (Nombre) VALUES
('Camisetas'),
('Camisas'),
('Blusas'),
('Pantalones'),
('Jeans'),
('Shorts'),
('Faldas'),
('Vestidos'),
('Enaguas'),
('Sacos'),
('Abrigos'),
('Chaquetas'),
('Sudaderas'),
('Sueteres'),
('Cardigans'),
('Chalecos'),
('Trajes'),
('Blazers'),
('Ropa Deportiva'),
('Ropa Interior'),
('Pijamas'),
('Trajes de Bano'),
('Calcetines'),
('Medias'),
('Leggins'),
('Joggers'),
('Overoles'),
('Gabachas'),
('Camisetas Polo'),
('Camisetas sin Mangas'),
('Ropa de Bebe'),
('Ropa de Ninos'),
('Ropa de Ninas'),
('Ropa de Maternidad'),
('Uniformes Escolares'),
('Uniformes Deportivos'),
('Gorras'),
('Sombreros'),
('Bufandas'),
('Guantes'),
('Cinturones'),
('Corbatas'),
('Panuelos'),
('Bolsos'),
('Mochilas'),
('Carteras'),
('Zapatos Casuales'),
('Zapatos Deportivos'),
('Sandalias'),
('Botas');
GO
 
-- TEMPORADA (50 registros)

INSERT INTO Temporada (Nombre) VALUES
('Temporada Escolar 2014'),
('Temporada Navidena 2014'),
('Temporada Verano 2015'),
('Temporada Invierno 2015'),
('Temporada Escolar 2015'),
('Temporada Navidena 2015'),
('Temporada Verano 2016'),
('Temporada Invierno 2016'),
('Temporada Escolar 2016'),
('Temporada Navidena 2016'),
('Temporada Verano 2017'),
('Temporada Invierno 2017'),
('Temporada Escolar 2017'),
('Temporada Navidena 2017'),
('Temporada Verano 2018'),
('Temporada Invierno 2018'),
('Temporada Escolar 2018'),
('Temporada Navidena 2018'),
('Temporada Verano 2019'),
('Temporada Invierno 2019'),
('Temporada Escolar 2019'),
('Temporada Navidena 2019'),
('Temporada Verano 2020'),
('Temporada Invierno 2020'),
('Temporada Escolar 2020'),
('Temporada Navidena 2020'),
('Temporada Verano 2021'),
('Temporada Invierno 2021'),
('Temporada Escolar 2021'),
('Temporada Navidena 2021'),
('Temporada Verano 2022'),
('Temporada Invierno 2022'),
('Temporada Escolar 2022'),
('Temporada Navidena 2022'),
('Temporada Verano 2023'),
('Temporada Invierno 2023'),
('Temporada Escolar 2023'),
('Temporada Navidena 2023'),
('Temporada Verano 2024'),
('Temporada Invierno 2024'),
('Temporada Escolar 2024'),
('Temporada Navidena 2024'),
('Temporada Verano 2025'),
('Temporada Invierno 2025'),
('Temporada Escolar 2025'),
('Temporada Navidena 2025'),
('Temporada Verano 2026'),
('Temporada Invierno 2026'),
('Temporada Escolar 2026'),
('Temporada Navidena 2026');
GO
 
-- CLIENTE (50 registros)

INSERT INTO Cliente (Nombre, Apellidos, Identificacion, Correo, Telefono, Direccion) VALUES
('Cliente', 'Demo 01', 'DEMO-001', 'cliente01@example.test', NULL, 'Direccion demo 01'),
('Cliente', 'Demo 02', 'DEMO-002', 'cliente02@example.test', NULL, 'Direccion demo 02'),
('Cliente', 'Demo 03', 'DEMO-003', 'cliente03@example.test', NULL, 'Direccion demo 03'),
('Cliente', 'Demo 04', 'DEMO-004', 'cliente04@example.test', NULL, 'Direccion demo 04'),
('Cliente', 'Demo 05', 'DEMO-005', 'cliente05@example.test', NULL, 'Direccion demo 05'),
('Cliente', 'Demo 06', 'DEMO-006', 'cliente06@example.test', NULL, 'Direccion demo 06'),
('Cliente', 'Demo 07', 'DEMO-007', 'cliente07@example.test', NULL, 'Direccion demo 07'),
('Cliente', 'Demo 08', 'DEMO-008', 'cliente08@example.test', NULL, 'Direccion demo 08'),
('Cliente', 'Demo 09', 'DEMO-009', 'cliente09@example.test', NULL, 'Direccion demo 09'),
('Cliente', 'Demo 10', 'DEMO-010', 'cliente10@example.test', NULL, 'Direccion demo 10'),
('Cliente', 'Demo 11', 'DEMO-011', 'cliente11@example.test', NULL, 'Direccion demo 11'),
('Cliente', 'Demo 12', 'DEMO-012', 'cliente12@example.test', NULL, 'Direccion demo 12'),
('Cliente', 'Demo 13', 'DEMO-013', 'cliente13@example.test', NULL, 'Direccion demo 13'),
('Cliente', 'Demo 14', 'DEMO-014', 'cliente14@example.test', NULL, 'Direccion demo 14'),
('Cliente', 'Demo 15', 'DEMO-015', 'cliente15@example.test', NULL, 'Direccion demo 15'),
('Cliente', 'Demo 16', 'DEMO-016', 'cliente16@example.test', NULL, 'Direccion demo 16'),
('Cliente', 'Demo 17', 'DEMO-017', 'cliente17@example.test', NULL, 'Direccion demo 17'),
('Cliente', 'Demo 18', 'DEMO-018', 'cliente18@example.test', NULL, 'Direccion demo 18'),
('Cliente', 'Demo 19', 'DEMO-019', 'cliente19@example.test', NULL, 'Direccion demo 19'),
('Cliente', 'Demo 20', 'DEMO-020', 'cliente20@example.test', NULL, 'Direccion demo 20'),
('Cliente', 'Demo 21', 'DEMO-021', 'cliente21@example.test', NULL, 'Direccion demo 21'),
('Cliente', 'Demo 22', 'DEMO-022', 'cliente22@example.test', NULL, 'Direccion demo 22'),
('Cliente', 'Demo 23', 'DEMO-023', 'cliente23@example.test', NULL, 'Direccion demo 23'),
('Cliente', 'Demo 24', 'DEMO-024', 'cliente24@example.test', NULL, 'Direccion demo 24'),
('Cliente', 'Demo 25', 'DEMO-025', 'cliente25@example.test', NULL, 'Direccion demo 25'),
('Cliente', 'Demo 26', 'DEMO-026', 'cliente26@example.test', NULL, 'Direccion demo 26'),
('Cliente', 'Demo 27', 'DEMO-027', 'cliente27@example.test', NULL, 'Direccion demo 27'),
('Cliente', 'Demo 28', 'DEMO-028', 'cliente28@example.test', NULL, 'Direccion demo 28'),
('Cliente', 'Demo 29', 'DEMO-029', 'cliente29@example.test', NULL, 'Direccion demo 29'),
('Cliente', 'Demo 30', 'DEMO-030', 'cliente30@example.test', NULL, 'Direccion demo 30'),
('Cliente', 'Demo 31', 'DEMO-031', 'cliente31@example.test', NULL, 'Direccion demo 31'),
('Cliente', 'Demo 32', 'DEMO-032', 'cliente32@example.test', NULL, 'Direccion demo 32'),
('Cliente', 'Demo 33', 'DEMO-033', 'cliente33@example.test', NULL, 'Direccion demo 33'),
('Cliente', 'Demo 34', 'DEMO-034', 'cliente34@example.test', NULL, 'Direccion demo 34'),
('Cliente', 'Demo 35', 'DEMO-035', 'cliente35@example.test', NULL, 'Direccion demo 35'),
('Cliente', 'Demo 36', 'DEMO-036', 'cliente36@example.test', NULL, 'Direccion demo 36'),
('Cliente', 'Demo 37', 'DEMO-037', 'cliente37@example.test', NULL, 'Direccion demo 37'),
('Cliente', 'Demo 38', 'DEMO-038', 'cliente38@example.test', NULL, 'Direccion demo 38'),
('Cliente', 'Demo 39', 'DEMO-039', 'cliente39@example.test', NULL, 'Direccion demo 39'),
('Cliente', 'Demo 40', 'DEMO-040', 'cliente40@example.test', NULL, 'Direccion demo 40'),
('Cliente', 'Demo 41', 'DEMO-041', 'cliente41@example.test', NULL, 'Direccion demo 41'),
('Cliente', 'Demo 42', 'DEMO-042', 'cliente42@example.test', NULL, 'Direccion demo 42'),
('Cliente', 'Demo 43', 'DEMO-043', 'cliente43@example.test', NULL, 'Direccion demo 43'),
('Cliente', 'Demo 44', 'DEMO-044', 'cliente44@example.test', NULL, 'Direccion demo 44'),
('Cliente', 'Demo 45', 'DEMO-045', 'cliente45@example.test', NULL, 'Direccion demo 45'),
('Cliente', 'Demo 46', 'DEMO-046', 'cliente46@example.test', NULL, 'Direccion demo 46'),
('Cliente', 'Demo 47', 'DEMO-047', 'cliente47@example.test', NULL, 'Direccion demo 47'),
('Cliente', 'Demo 48', 'DEMO-048', 'cliente48@example.test', NULL, 'Direccion demo 48'),
('Cliente', 'Demo 49', 'DEMO-049', 'cliente49@example.test', NULL, 'Direccion demo 49'),
('Cliente', 'Demo 50', 'DEMO-050', 'cliente50@example.test', NULL, 'Direccion demo 50');
GO
 
-- PROVEEDOR (50 registros)

INSERT INTO Proveedor (Nombre, Correo, Direccion, Telefono) VALUES
('Proveedor Demo 01', 'proveedor01@example.test', 'Direccion demo 01', NULL),
('Proveedor Demo 02', 'proveedor02@example.test', 'Direccion demo 02', NULL),
('Proveedor Demo 03', 'proveedor03@example.test', 'Direccion demo 03', NULL),
('Proveedor Demo 04', 'proveedor04@example.test', 'Direccion demo 04', NULL),
('Proveedor Demo 05', 'proveedor05@example.test', 'Direccion demo 05', NULL),
('Proveedor Demo 06', 'proveedor06@example.test', 'Direccion demo 06', NULL),
('Proveedor Demo 07', 'proveedor07@example.test', 'Direccion demo 07', NULL),
('Proveedor Demo 08', 'proveedor08@example.test', 'Direccion demo 08', NULL),
('Proveedor Demo 09', 'proveedor09@example.test', 'Direccion demo 09', NULL),
('Proveedor Demo 10', 'proveedor10@example.test', 'Direccion demo 10', NULL),
('Proveedor Demo 11', 'proveedor11@example.test', 'Direccion demo 11', NULL),
('Proveedor Demo 12', 'proveedor12@example.test', 'Direccion demo 12', NULL),
('Proveedor Demo 13', 'proveedor13@example.test', 'Direccion demo 13', NULL),
('Proveedor Demo 14', 'proveedor14@example.test', 'Direccion demo 14', NULL),
('Proveedor Demo 15', 'proveedor15@example.test', 'Direccion demo 15', NULL),
('Proveedor Demo 16', 'proveedor16@example.test', 'Direccion demo 16', NULL),
('Proveedor Demo 17', 'proveedor17@example.test', 'Direccion demo 17', NULL),
('Proveedor Demo 18', 'proveedor18@example.test', 'Direccion demo 18', NULL),
('Proveedor Demo 19', 'proveedor19@example.test', 'Direccion demo 19', NULL),
('Proveedor Demo 20', 'proveedor20@example.test', 'Direccion demo 20', NULL),
('Proveedor Demo 21', 'proveedor21@example.test', 'Direccion demo 21', NULL),
('Proveedor Demo 22', 'proveedor22@example.test', 'Direccion demo 22', NULL),
('Proveedor Demo 23', 'proveedor23@example.test', 'Direccion demo 23', NULL),
('Proveedor Demo 24', 'proveedor24@example.test', 'Direccion demo 24', NULL),
('Proveedor Demo 25', 'proveedor25@example.test', 'Direccion demo 25', NULL),
('Proveedor Demo 26', 'proveedor26@example.test', 'Direccion demo 26', NULL),
('Proveedor Demo 27', 'proveedor27@example.test', 'Direccion demo 27', NULL),
('Proveedor Demo 28', 'proveedor28@example.test', 'Direccion demo 28', NULL),
('Proveedor Demo 29', 'proveedor29@example.test', 'Direccion demo 29', NULL),
('Proveedor Demo 30', 'proveedor30@example.test', 'Direccion demo 30', NULL),
('Proveedor Demo 31', 'proveedor31@example.test', 'Direccion demo 31', NULL),
('Proveedor Demo 32', 'proveedor32@example.test', 'Direccion demo 32', NULL),
('Proveedor Demo 33', 'proveedor33@example.test', 'Direccion demo 33', NULL),
('Proveedor Demo 34', 'proveedor34@example.test', 'Direccion demo 34', NULL),
('Proveedor Demo 35', 'proveedor35@example.test', 'Direccion demo 35', NULL),
('Proveedor Demo 36', 'proveedor36@example.test', 'Direccion demo 36', NULL),
('Proveedor Demo 37', 'proveedor37@example.test', 'Direccion demo 37', NULL),
('Proveedor Demo 38', 'proveedor38@example.test', 'Direccion demo 38', NULL),
('Proveedor Demo 39', 'proveedor39@example.test', 'Direccion demo 39', NULL),
('Proveedor Demo 40', 'proveedor40@example.test', 'Direccion demo 40', NULL),
('Proveedor Demo 41', 'proveedor41@example.test', 'Direccion demo 41', NULL),
('Proveedor Demo 42', 'proveedor42@example.test', 'Direccion demo 42', NULL),
('Proveedor Demo 43', 'proveedor43@example.test', 'Direccion demo 43', NULL),
('Proveedor Demo 44', 'proveedor44@example.test', 'Direccion demo 44', NULL),
('Proveedor Demo 45', 'proveedor45@example.test', 'Direccion demo 45', NULL),
('Proveedor Demo 46', 'proveedor46@example.test', 'Direccion demo 46', NULL),
('Proveedor Demo 47', 'proveedor47@example.test', 'Direccion demo 47', NULL),
('Proveedor Demo 48', 'proveedor48@example.test', 'Direccion demo 48', NULL),
('Proveedor Demo 49', 'proveedor49@example.test', 'Direccion demo 49', NULL),
('Proveedor Demo 50', 'proveedor50@example.test', 'Direccion demo 50', NULL);
GO
 
-- PRODUCTO (50 registros)

INSERT INTO Producto (Nombre, Talla, Color, Precio, IdMarca, IdCategoria, IdTemporada) VALUES
('Short Deportivo', 'M', 'Rojo', 15990.00, 39, 45, 18),
('Falda Plisada', 'XL', 'Negro', 39990.00, 13, 6, 16),
('Vestido de Verano', 'XXL', 'Verde', 34990.00, 36, 49, 16),
('Sudadera con Capucha', 'XXL', 'Beige', 34990.00, 29, 2, 6),
('Sueter Tejido', 'M', 'Azul', 24990.00, 45, 16, 20),
('Chaqueta Impermeable', 'XXL', 'Rosado', 22990.00, 31, 36, 34),
('Abrigo de Lana', 'M', 'Verde', 45990.00, 22, 23, 45),
('Camiseta Polo', 'L', 'Azul Marino', 17990.00, 17, 15, 8),
('Leggins Deportivos', 'XXL', 'Azul', 19990.00, 8, 48, 35),
('Joggers Casuales', 'XXL', 'Gris', 12990.00, 14, 48, 31),
('Pijama de Algodon', 'M', 'Amarillo', 39990.00, 39, 19, 7),
('Traje de Bano', 'S', 'Azul Marino', 14990.00, 24, 12, 20),
('Blazer Formal', 'XS', 'Amarillo', 45990.00, 9, 18, 3),
('Chaleco Acolchado', 'XS', 'Cafe', 17990.00, 45, 9, 41),
('Cardigan Ligero', 'L', 'Blanco', 4990.00, 37, 19, 31),
('Camiseta Estampada', 'L', 'Beige', 19990.00, 12, 4, 17),
('Camisa de Cuadros', 'L', 'Blanco', 7990.00, 26, 32, 5),
('Pantalon Cargo', 'XL', 'Celeste', 5990.00, 10, 10, 50),
('Jeans Rectos', 'XL', 'Azul Marino', 7990.00, 16, 8, 36),
('Falda Larga', 'L', 'Rosado', 14990.00, 50, 34, 25),
('Vestido de Noche', 'L', 'Verde Olivo', 29990.00, 20, 38, 28),
('Hoodie Oversize', 'M', 'Rosado', 5990.00, 40, 48, 7),
('Sueter Cuello Alto', 'S', 'Celeste', 12990.00, 17, 43, 6),
('Chaqueta de Mezclilla', 'S', 'Azul', 11990.00, 36, 5, 11),
('Gabardina Clasica', 'XS', 'Verde', 29990.00, 45, 39, 31),
('Top Deportivo', 'M', 'Negro', 14990.00, 19, 46, 19),
('Enagua Casual', 'XXL', 'Vino', 29990.00, 5, 44, 15),
('Bermuda de Playa', 'M', 'Morado', 12990.00, 28, 8, 35),
('Overol de Mezclilla', 'S', 'Celeste', 9990.00, 18, 10, 5),
('Camiseta sin Mangas', 'XS', 'Gris', 17990.00, 39, 48, 37),
('Blusa de Seda', 'M', 'Beige', 8990.00, 30, 45, 20),
('Pantalon de Lino', 'XXL', 'Verde', 15990.00, 33, 35, 32),
('Jeans Rotos', 'L', 'Blanco', 5990.00, 28, 48, 21),
('Minifalda', 'XL', 'Azul Marino', 4990.00, 6, 15, 44),
('Vestido Midi', 'XL', 'Rosado', 4990.00, 49, 44, 18),
('Sudadera Basica', 'XL', 'Negro', 11990.00, 31, 34, 47),
('Sueter Navideno', 'L', 'Verde Olivo', 15990.00, 12, 38, 20),
('Rompevientos', 'XXL', 'Vino', 34990.00, 6, 31, 23),
('Parka de Invierno', 'L', 'Rojo', 19990.00, 43, 7, 11),
('Camisa Formal', 'M', 'Verde', 34990.00, 19, 43, 26),
('Blusa Estampada', 'XL', 'Negro', 29990.00, 6, 21, 17),
('Pantalon Chino', 'M', 'Blanco', 24990.00, 33, 1, 43),
('Jeans de Tiro Alto', 'XL', 'Beige', 27990.00, 4, 13, 34),
('Falda de Mezclilla', 'M', 'Rosado', 34990.00, 41, 29, 49),
('Vestido Camisero', 'XS', 'Azul', 15990.00, 36, 9, 19),
('Conjunto Deportivo', 'L', 'Verde Olivo', 34990.00, 8, 2, 41),
('Kimono Ligero', 'XL', 'Morado', 14990.00, 46, 11, 20),
('Poncho Tejido', 'XL', 'Negro', 45990.00, 27, 6, 15),
('Mono Elegante', 'XS', 'Beige', 8990.00, 42, 10, 32),
('Croptop Basico', 'XXL', 'Azul Marino', 39990.00, 46, 18, 27);
GO


-- INVENTARIO (50 registros)

INSERT INTO Inventario (IdSucursal, IdProducto, Existencia) VALUES
(38, 43, 62),
(10, 29, 68),
(31, 23, 42),
(36, 49, 69),
(25, 30, 119),
(21, 13, 89),
(16, 37, 49),
(15, 32, 99),
(27, 3, 40),
(48, 31, 90),
(25, 25, 84),
(42, 10, 63),
(3, 9, 64),
(38, 22, 111),
(7, 45, 56),
(7, 34, 116),
(30, 1, 92),
(10, 27, 111),
(5, 31, 100),
(17, 22, 79),
(45, 26, 83),
(6, 38, 42),
(44, 50, 68),
(25, 21, 80),
(46, 49, 62),
(35, 3, 79),
(5, 16, 80),
(44, 19, 29),
(48, 6, 55),
(7, 49, 81),
(46, 7, 56),
(11, 45, 38),
(2, 3, 41),
(4, 19, 45),
(24, 28, 18),
(16, 34, 52),
(37, 44, 101),
(12, 11, 22),
(6, 40, 111),
(25, 40, 87),
(16, 32, 116),
(38, 10, 29),
(30, 41, 32),
(30, 17, 85),
(1, 47, 59),
(19, 44, 69),
(11, 5, 56),
(23, 38, 38),
(41, 28, 88),
(17, 30, 108);
GO

SELECT * FROM Inventario;
 
-- VENTA (50 registros)

INSERT INTO Venta (Fecha, Tipo, Total, IdCliente, IdSucursal) VALUES
('2026-05-12', 'Fisica', 86950.00, 37, 19),
('2026-07-10', 'Fisica', 128920.00, 50, 15),
('2025-05-26', 'Fisica', 73930.00, 29, 3),
('2025-04-05', 'En linea', 187930.00, 35, 24),
('2026-07-04', 'En linea', 199910.00, 30, 5),
('2026-01-26', 'En linea', 69980.00, 26, 1),
('2026-07-21', 'En linea', 176930.00, 24, 7),
('2026-06-14', 'En linea', 84940.00, 8, 9),
('2025-02-08', 'En linea', 89970.00, 35, 9),
('2025-08-20', 'En linea', 135940.00, 27, 18),
('2026-04-08', 'Fisica', 104970.00, 24, 7),
('2025-02-28', 'En linea', 105920.00, 30, 6),
('2025-10-07', 'Fisica', 71950.00, 5, 49),
('2026-07-05', 'Fisica', 149930.00, 9, 35),
('2025-06-26', 'Fisica', 60980.00, 16, 38),
('2026-05-04', 'Fisica', 93960.00, 48, 5),
('2025-10-02', 'En linea', 51960.00, 47, 43),
('2026-06-04', 'En linea', 98940.00, 32, 46),
('2025-05-20', 'Fisica', 136950.00, 41, 38),
('2025-11-21', 'Fisica', 229890.00, 50, 36),
('2026-04-24', 'En linea', 127910.00, 7, 21),
('2026-01-03', 'Fisica', 164940.00, 6, 6),
('2026-06-04', 'Fisica', 175950.00, 27, 23),
('2025-10-17', 'En linea', 148930.00, 14, 10),
('2026-05-08', 'Fisica', 173930.00, 28, 36),
('2026-06-25', 'Fisica', 80950.00, 20, 22),
('2025-12-21', 'Fisica', 275940.00, 2, 6),
('2026-03-24', 'Fisica', 164890.00, 21, 50),
('2026-04-22', 'Fisica', 66950.00, 28, 32),
('2025-05-22', 'En linea', 167940.00, 44, 38),
('2026-05-02', 'Fisica', 64960.00, 1, 14),
('2026-01-01', 'En linea', 87950.00, 32, 48),
('2025-07-28', 'En linea', 253940.00, 48, 3),
('2026-06-21', 'En linea', 105960.00, 27, 19),
('2025-10-15', 'En linea', 29990.00, 45, 24),
('2026-05-13', 'Fisica', 12990.00, 34, 6),
('2025-02-17', 'En linea', 70950.00, 41, 8),
('2025-03-09', 'Fisica', 124920.00, 13, 12),
('2026-06-19', 'En linea', 158930.00, 42, 41),
('2026-07-09', 'En linea', 191910.00, 38, 4),
('2025-01-12', 'En linea', 178930.00, 19, 5),
('2025-06-20', 'En linea', 228910.00, 31, 33),
('2026-06-03', 'Fisica', 99960.00, 33, 42),
('2026-05-17', 'En linea', 59980.00, 40, 11),
('2025-11-21', 'En linea', 103920.00, 22, 5),
('2025-06-03', 'En linea', 186930.00, 38, 43),
('2025-10-23', 'En linea', 17970.00, 6, 20),
('2026-01-12', 'En linea', 111940.00, 20, 12),
('2025-03-05', 'Fisica', 31960.00, 5, 19),
('2025-10-13', 'En linea', 12990.00, 10, 11);
GO
 
-- DETALLEVENTA (50 registros)

INSERT INTO DetalleVenta (IdVenta, IdProducto, Cantidad, PrecioUnitario, Subtotal) VALUES
(1, 13, 4, 17990.00, 71960.00),
(1, 25, 1, 14990.00, 14990.00),
(2, 19, 4, 17990.00, 71960.00),
(2, 2, 3, 15990.00, 47970.00),
(2, 48, 1, 8990.00, 8990.00),
(3, 32, 2, 14990.00, 29980.00),
(3, 23, 3, 5990.00, 17970.00),
(3, 15, 2, 12990.00, 25980.00),
(4, 24, 1, 7990.00, 7990.00),
(4, 47, 3, 24990.00, 74970.00),
(4, 9, 3, 34990.00, 104970.00),
(5, 33, 2, 12990.00, 25980.00),
(5, 18, 3, 45990.00, 137970.00),
(5, 50, 4, 8990.00, 35960.00),
(6, 49, 2, 34990.00, 69980.00),
(7, 35, 4, 17990.00, 71960.00),
(7, 8, 3, 34990.00, 104970.00),
(8, 15, 3, 12990.00, 38970.00),
(8, 31, 2, 14990.00, 29980.00),
(8, 2, 1, 15990.00, 15990.00),
(9, 3, 3, 29990.00, 89970.00),
(10, 30, 4, 29990.00, 119960.00),
(10, 24, 2, 7990.00, 15980.00),
(11, 45, 3, 34990.00, 104970.00),
(12, 24, 3, 7990.00, 23970.00),
(12, 35, 1, 17990.00, 17990.00),
(12, 42, 4, 15990.00, 63960.00),
(13, 14, 1, 19990.00, 19990.00),
(13, 42, 1, 15990.00, 15990.00),
(13, 41, 3, 11990.00, 35970.00),
(14, 14, 2, 19990.00, 39980.00),
(14, 38, 3, 5990.00, 17970.00),
(14, 23, 2, 45990.00, 91980.00),
(15, 31, 1, 14990.00, 14990.00),
(15, 12, 1, 45990.00, 45990.00),
(16, 2, 3, 15990.00, 47970.00),
(16, 12, 1, 45990.00, 45990.00),
(17, 29, 3, 11990.00, 35970.00),
(17, 50, 1, 15990.00, 15990.00),
(18, 20, 1, 4990.00, 4990.00),
(18, 30, 1, 29990.00, 29990.00),
(18, 42, 4, 15990.00, 63960.00),
(19, 5, 3, 34990.00, 104970.00),
(19, 6, 2, 15990.00, 31980.00),
(20, 46, 3, 29990.00, 89970.00),
(20, 21, 4, 19990.00, 79960.00),
(20, 25, 4, 14990.00, 59960.00),
(21, 14, 2, 19990.00, 39980.00),
(21, 28, 4, 12990.00, 51960.00),
(21, 29, 3, 11990.00, 35970.00)
GO
 
-- COMPRA (50 registros)

INSERT INTO Compra (Fecha, Total, IdProveedor, IdSucursal) VALUES
('2026-07-06', 145638.00, 47, 29),
('2026-06-08', 57504.00, 29, 40),
('2024-05-08', 948906.00, 20, 31),
('2026-04-15', 124644.00, 50, 19),
('2024-07-20', 200232.00, 9, 17),
('2025-09-04', 191880.00, 46, 34),
('2024-03-15', 75558.00, 33, 10),
('2024-04-02', 306990.00, 26, 33),
('2024-01-11', 311862.00, 7, 46),
('2025-12-27', 379026.00, 9, 49),
('2025-04-27', 110298.00, 10, 36),
('2024-03-04', 306894.00, 4, 16),
('2024-01-27', 571542.00, 32, 39),
('2024-03-14', 517428.00, 1, 40),
('2026-06-03', 527832.00, 34, 24),
('2026-07-17', 131868.00, 36, 2),
('2025-05-24', 530748.00, 2, 23),
('2026-06-21', 43128.00, 7, 50),
('2026-03-27', 353814.00, 42, 12),
('2024-01-23', 929610.00, 50, 30),
('2024-07-07', 118734.00, 3, 21),
('2025-01-25', 531348.00, 42, 13),
('2025-05-04', 261414.00, 24, 28),
('2024-04-23', 393408.00, 32, 24),
('2025-10-27', 1001682.00, 12, 35),
('2026-03-10', 443868.00, 29, 39),
('2024-06-28', 767676.00, 23, 40),
('2024-06-21', 870984.00, 26, 24),
('2026-06-26', 281856.00, 29, 3),
('2026-03-12', 251928.00, 25, 37),
('2026-04-12', 26946.00, 24, 29),
('2026-03-13', 86346.00, 21, 42),
('2024-04-17', 707802.00, 25, 36),
('2025-12-15', 260826.00, 14, 40),
('2024-07-03', 374886.00, 29, 12),
('2025-12-03', 564798.00, 36, 35),
('2026-06-21', 677778.00, 12, 24),
('2025-01-12', 552294.00, 36, 37),
('2026-01-03', 476814.00, 20, 26),
('2026-01-05', 638610.00, 21, 42),
('2026-05-12', 136686.00, 9, 50),
('2026-07-02', 737664.00, 8, 34),
('2024-03-23', 29940.00, 15, 23),
('2026-03-05', 644106.00, 41, 20),
('2026-02-06', 545052.00, 43, 40),
('2024-01-21', 124596.00, 50, 37),
('2025-10-21', 554088.00, 2, 32),
('2026-04-10', 482124.00, 30, 5),
('2024-03-20', 682458.00, 10, 21),
('2025-09-18', 443070.00, 7, 21);
GO
 
-- DETALLECOMPRA (105 registros)

INSERT INTO DetalleCompra (IdCompra, IdProducto, Cantidad, PrecioUnitario, Subtotal) VALUES
(1, 45, 27, 5394.00, 145638.00),
(2, 27, 16, 3594.00, 57504.00),
(3, 49, 30, 20994.00, 629820.00),
(3, 48, 19, 16794.00, 319086.00),
(4, 24, 26, 4794.00, 124644.00),
(5, 33, 18, 7794.00, 140292.00),
(5, 34, 10, 5994.00, 59940.00),
(6, 42, 20, 9594.00, 191880.00),
(7, 19, 7, 10794.00, 75558.00),
(8, 6, 19, 9594.00, 182286.00),
(8, 15, 16, 7794.00, 124704.00),
(9, 16, 7, 23994.00, 167958.00),
(9, 25, 16, 8994.00, 143904.00),
(10, 22, 9, 4794.00, 43146.00),
(10, 50, 6, 20994.00, 125964.00),
(10, 10, 14, 14994.00, 209916.00),
(11, 31, 5, 8994.00, 44970.00),
(11, 29, 7, 7194.00, 50358.00),
(11, 40, 5, 2994.00, 14970.00),
(12, 39, 8, 2994.00, 23952.00),
(12, 34, 29, 5994.00, 173826.00),
(12, 28, 14, 7794.00, 109116.00),
(13, 41, 24, 7194.00, 172656.00),
(13, 4, 19, 20994.00, 398886.00),
(14, 2, 23, 9594.00, 220662.00),
(14, 41, 12, 7194.00, 86328.00),
(14, 33, 27, 7794.00, 210438.00),
(15, 16, 18, 23994.00, 431892.00),
(15, 37, 10, 9594.00, 95940.00),
(16, 34, 22, 5994.00, 131868.00),
(17, 31, 25, 8994.00, 224850.00),
(17, 3, 17, 17994.00, 305898.00),
(18, 23, 12, 3594.00, 43128.00),
(19, 48, 9, 16794.00, 151146.00),
(19, 49, 6, 20994.00, 125964.00),
(19, 22, 16, 4794.00, 76704.00),
(20, 30, 25, 17994.00, 449850.00),
(20, 45, 10, 20994.00, 209940.00),
(20, 31, 30, 8994.00, 269820.00),
(21, 19, 11, 10794.00, 118734.00),
(22, 33, 22, 7794.00, 171468.00),
(22, 26, 20, 17994.00, 359880.00),
(23, 23, 6, 3594.00, 21564.00),
(23, 50, 25, 9594.00, 239850.00),
(24, 48, 17, 16794.00, 285498.00),
(24, 29, 15, 7194.00, 107910.00),
(25, 18, 28, 27594.00, 772632.00),
(25, 21, 18, 8994.00, 161892.00),
(25, 6, 7, 9594.00, 67158.00),
(26, 21, 7, 11994.00, 83958.00)
GO

-- Verificacion

SELECT * FROM Sucursal;
SELECT * FROM Marca;
SELECT * FROM Categoria;
SELECT * FROM Temporada;
SELECT * FROM Cliente;
SELECT * FROM Proveedor;
SELECT * FROM Producto;
SELECT * FROM Inventario;
SELECT * FROM Venta;
SELECT * FROM DetalleVenta;
SELECT * FROM Compra;
SELECT * FROM DetalleCompra;
GO

--Vistas

CREATE VIEW vw_Ventas_Clientes
AS 
SELECT 
    Cliente.Nombre,
    Cliente.Apellidos,
    Venta.Fecha,
    Venta.Tipo,
    Venta.IdCliente,
    Venta.Total
FROM Cliente
INNER JOIN Venta 
    ON Cliente.IdCliente =  venta.IdCliente;

GO

SELECT * FROM vw_Ventas_Clientes;
GO

CREATE VIEW vw_Ventas_Sucursales
AS 
SELECT 
    Venta.IdVenta,
    Venta.Fecha,
    Venta.Tipo,
    Venta.Total,
    Sucursal.Nombre,
    Sucursal.Provincia
FROM Venta 
INNER JOIN Sucursal 
    ON Venta.IdSucursal = Sucursal.IdSucursal;
GO

SELECT * FROM vw_Ventas_Sucursales;
GO

CREATE VIEW vw_DetalleVentas_Productos
AS 
SELECT 
    DetalleVenta.IdVenta,
    DetalleVenta.Cantidad,
    DetalleVenta.PrecioUnitario,
    DetalleVenta.Subtotal,
    Producto.Nombre,
    Producto.Talla
FROM Producto
INNER JOIN DetalleVenta
    ON Producto.IdProducto = DetalleVenta.IdProducto;
GO

SELECT * FROM vw_DetalleVentas_Productos;
GO

CREATE VIEW vw_Compras_Proveedores
AS 
SELECT 
    Compra.IdCompra,
    Compra.Fecha,
    Compra.Total,
    Proveedor.Nombre,
    Proveedor.Correo
FROM Compra
INNER JOIN  Proveedor
    ON Compra.IdProveedor = Proveedor.IdProveedor;

GO

SELECT * FROM vw_Compras_Proveedores;
GO

CREATE VIEW vw_DetalleCompras_Productos
AS 
SELECT 
    DetalleCompra.IdCompra,
    DetalleCompra.Cantidad,
    DetalleCompra.PrecioUnitario,
    DetalleCompra.Subtotal,
    Producto.Nombre,
    Producto.Talla,
    Producto.Color
FROM DetalleCompra
INNER JOIN Producto
    ON DetalleCompra.IdProducto = Producto.IdProducto;

GO

SELECT * FROM vw_DetalleCompras_Productos;
GO
-- TRIGGERS

CREATE TRIGGER trg_detalleventa_inventario
ON DetalleVenta
AFTER INSERT
AS
BEGIN
    UPDATE Inventario
    SET Existencia = Existencia - i.Cantidad
    FROM Inventario inv
    INNER JOIN inserted i ON inv.IdProducto = i.IdProducto
    INNER JOIN Venta v ON v.IdVenta = i.IdVenta
    WHERE inv.IdSucursal = v.IdSucursal;
END;
GO

CREATE TRIGGER trg_total_venta
ON DetalleVenta
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    UPDATE Venta
    SET Total = (SELECT SUM(Subtotal) FROM DetalleVenta dv WHERE dv.IdVenta = v.IdVenta)
    FROM Venta v
    INNER JOIN (SELECT DISTINCT IdVenta FROM inserted UNION SELECT DISTINCT IdVenta FROM deleted) x
    ON v.IdVenta = x.IdVenta;
END;
GO

CREATE TRIGGER trg_detallecompra_inventario
ON DetalleCompra
AFTER INSERT
AS
BEGIN
    UPDATE Inventario
    SET Existencia = Existencia + i.Cantidad
    FROM Inventario inv
    INNER JOIN inserted i ON inv.IdProducto = i.IdProducto
    INNER JOIN Compra c ON c.IdCompra = i.IdCompra
    WHERE inv.IdSucursal = c.IdSucursal;
END;
GO

CREATE TRIGGER trg_total_compra
ON DetalleCompra
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    UPDATE Compra
    SET Total = (SELECT SUM(Subtotal) FROM DetalleCompra dc WHERE dc.IdCompra = c.IdCompra)
    FROM Compra c
    INNER JOIN (SELECT DISTINCT IdCompra FROM inserted UNION SELECT DISTINCT IdCompra FROM deleted) x
    ON c.IdCompra = x.IdCompra;
END;
GO



-- Procedimientos Almacenados
CREATE PROCEDURE sp_InsertarCliente
    @Nombre NVARCHAR(100),
    @Apellidos NVARCHAR(100),
    @Identificacion NVARCHAR(20),
    @Correo NVARCHAR(100),
    @Telefono NVARCHAR(20),
    @Direccion NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF EXISTS (SELECT 1 FROM Cliente WHERE Correo = @Correo)
        BEGIN
            RAISERROR('Ya existe un cliente registrado con ese correo.', 16, 1);
            RETURN;
        END
 
        INSERT INTO Cliente (Nombre, Apellidos, Identificacion, Correo, Telefono, Direccion)
        VALUES (@Nombre, @Apellidos, @Identificacion, @Correo, @Telefono, @Direccion);
 
        SELECT SCOPE_IDENTITY() AS IdClienteCreado;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_ActualizarCliente
    @IdCliente INT,
    @Nombre NVARCHAR(100),
    @Apellidos NVARCHAR(100),
    @Telefono NVARCHAR(20),
    @Direccion NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Cliente WHERE IdCliente = @IdCliente)
        BEGIN
            RAISERROR('El cliente indicado no existe.', 16, 1);
            RETURN;
        END
 
        UPDATE Cliente
        SET Nombre = @Nombre,
            Apellidos = @Apellidos,
            Telefono = @Telefono,
            Direccion = @Direccion
        WHERE IdCliente = @IdCliente;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_InsertarProducto
    @Nombre NVARCHAR(100),
    @Talla NVARCHAR(20),
    @Color NVARCHAR(50),
    @Precio DECIMAL(10,2),
    @IdMarca INT,
    @IdCategoria INT,
    @IdTemporada INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Marca WHERE IdMarca = @IdMarca)
        BEGIN
            RAISERROR('La marca indicada no existe.', 16, 1);
            RETURN;
        END
 
        IF NOT EXISTS (SELECT 1 FROM Categoria WHERE IdCategoria = @IdCategoria)
        BEGIN
            RAISERROR('La categoria indicada no existe.', 16, 1);
            RETURN;
        END
 
        IF NOT EXISTS (SELECT 1 FROM Temporada WHERE IdTemporada = @IdTemporada)
        BEGIN
            RAISERROR('La temporada indicada no existe.', 16, 1);
            RETURN;
        END
 
        INSERT INTO Producto (Nombre, Talla, Color, Precio, IdMarca, IdCategoria, IdTemporada)
        VALUES (@Nombre, @Talla, @Color, @Precio, @IdMarca, @IdCategoria, @IdTemporada);
 
        SELECT SCOPE_IDENTITY() AS IdProductoCreado;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_ActualizarPrecioProducto
    @IdProducto INT,
    @NuevoPrecio DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Producto WHERE IdProducto = @IdProducto)
        BEGIN
            RAISERROR('El producto indicado no existe.', 16, 1);
            RETURN;
        END
 
        IF @NuevoPrecio <= 0
        BEGIN
            RAISERROR('El precio debe ser mayor a cero.', 16, 1);
            RETURN;
        END
 
        UPDATE Producto
        SET Precio = @NuevoPrecio
        WHERE IdProducto = @IdProducto;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_RegistrarVenta
    @Fecha DATE = NULL,
    @Tipo NVARCHAR(30),
    @IdCliente INT,
    @IdSucursal INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @Fecha IS NULL SET @Fecha = GETDATE();
 
        IF NOT EXISTS (SELECT 1 FROM Cliente WHERE IdCliente = @IdCliente)
        BEGIN
            RAISERROR('El cliente indicado no existe.', 16, 1);
            RETURN;
        END
 
        IF NOT EXISTS (SELECT 1 FROM Sucursal WHERE IdSucursal = @IdSucursal)
        BEGIN
            RAISERROR('La sucursal indicada no existe.', 16, 1);
            RETURN;
        END
 
        IF @Tipo NOT IN ('Fisica', 'En linea')
        BEGIN
            RAISERROR('El tipo de venta debe ser Fisica o En linea.', 16, 1);
            RETURN;
        END
 
        INSERT INTO Venta (Fecha, Tipo, Total, IdCliente, IdSucursal)
        VALUES (@Fecha, @Tipo, 0, @IdCliente, @IdSucursal);
 
        SELECT SCOPE_IDENTITY() AS IdVentaCreada;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_RegistrarDetalleVenta
    @IdVenta INT,
    @IdProducto INT,
    @Cantidad INT,
    @PrecioUnitario DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        DECLARE @IdSucursal INT;
        DECLARE @Existencia INT;
 
        IF NOT EXISTS (SELECT 1 FROM Venta WHERE IdVenta = @IdVenta)
        BEGIN
            RAISERROR('La venta indicada no existe.', 16, 1);
            RETURN;
        END
 
        IF NOT EXISTS (SELECT 1 FROM Producto WHERE IdProducto = @IdProducto)
        BEGIN
            RAISERROR('El producto indicado no existe.', 16, 1);
            RETURN;
        END
 
        SELECT @IdSucursal = IdSucursal FROM Venta WHERE IdVenta = @IdVenta;
 
        SELECT @Existencia = Existencia
        FROM Inventario
        WHERE IdSucursal = @IdSucursal AND IdProducto = @IdProducto;
 
        IF @Existencia IS NULL OR @Existencia < @Cantidad
        BEGIN
            RAISERROR('No hay existencia suficiente de ese producto en la sucursal.', 16, 1);
            RETURN;
        END
 
        INSERT INTO DetalleVenta (IdVenta, IdProducto, Cantidad, PrecioUnitario, Subtotal)
        VALUES (@IdVenta, @IdProducto, @Cantidad, @PrecioUnitario, @Cantidad * @PrecioUnitario);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_RegistrarCompra
    @Fecha DATE = NULL,
    @IdProveedor INT,
    @IdSucursal INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @Fecha IS NULL SET @Fecha = GETDATE();
 
        IF NOT EXISTS (SELECT 1 FROM Proveedor WHERE IdProveedor = @IdProveedor)
        BEGIN
            RAISERROR('El proveedor indicado no existe.', 16, 1);
            RETURN;
        END
 
        IF NOT EXISTS (SELECT 1 FROM Sucursal WHERE IdSucursal = @IdSucursal)
        BEGIN
            RAISERROR('La sucursal indicada no existe.', 16, 1);
            RETURN;
        END
 
        INSERT INTO Compra (Fecha, Total, IdProveedor, IdSucursal)
        VALUES (@Fecha, 0, @IdProveedor, @IdSucursal);
 
        SELECT SCOPE_IDENTITY() AS IdCompraCreada;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_RegistrarDetalleCompra
    @IdCompra INT,
    @IdProducto INT,
    @Cantidad INT,
    @PrecioUnitario DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Compra WHERE IdCompra = @IdCompra)
        BEGIN
            RAISERROR('La compra indicada no existe.', 16, 1);
            RETURN;
        END
 
        IF NOT EXISTS (SELECT 1 FROM Producto WHERE IdProducto = @IdProducto)
        BEGIN
            RAISERROR('El producto indicado no existe.', 16, 1);
            RETURN;
        END
 
        IF @Cantidad <= 0 OR @PrecioUnitario <= 0
        BEGIN
            RAISERROR('La cantidad y el precio unitario deben ser mayores a cero.', 16, 1);
            RETURN;
        END
 
        DECLARE @IdSucursal INT;
        SELECT @IdSucursal = IdSucursal FROM Compra WHERE IdCompra = @IdCompra;
 
        IF NOT EXISTS (SELECT 1 FROM Inventario WHERE IdSucursal = @IdSucursal AND IdProducto = @IdProducto)
        BEGIN
            INSERT INTO Inventario (IdSucursal, IdProducto, Existencia)
            VALUES (@IdSucursal, @IdProducto, 0);
        END
 
        INSERT INTO DetalleCompra (IdCompra, IdProducto, Cantidad, PrecioUnitario, Subtotal)
        VALUES (@IdCompra, @IdProducto, @Cantidad, @PrecioUnitario, @Cantidad * @PrecioUnitario);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO



CREATE PROCEDURE sp_ConsultarInventarioSucursal
    @IdSucursal INT,
    @StockMinimo INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Sucursal WHERE IdSucursal = @IdSucursal)
        BEGIN
            RAISERROR('La sucursal indicada no existe.', 16, 1);
            RETURN;
        END
 
        SELECT
            s.Nombre AS Sucursal,
            p.IdProducto,
            p.Nombre AS Producto,
            p.Talla,
            p.Color,
            p.Precio,
            inv.Existencia
        FROM Inventario inv
        INNER JOIN Sucursal s ON s.IdSucursal = inv.IdSucursal
        INNER JOIN Producto p ON p.IdProducto = inv.IdProducto
        WHERE inv.IdSucursal = @IdSucursal
          AND (@StockMinimo IS NULL OR inv.Existencia <= @StockMinimo)
        ORDER BY inv.Existencia ASC;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


CREATE PROCEDURE sp_ReporteVentasPorRangoFecha
    @FechaInicio DATE,
    @FechaFin DATE,
    @IdSucursal INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @FechaInicio > @FechaFin
        BEGIN
            RAISERROR('La fecha de inicio no puede ser mayor que la fecha final.', 16, 1);
            RETURN;
        END
 
        SELECT
            v.IdVenta,
            v.Fecha,
            v.Tipo,
            v.Total,
            c.Nombre + ' ' + c.Apellidos AS Cliente,
            s.Nombre AS Sucursal,
            s.Provincia
        FROM Venta v
        INNER JOIN Cliente c ON c.IdCliente = v.IdCliente
        INNER JOIN Sucursal s ON s.IdSucursal = v.IdSucursal
        WHERE v.Fecha BETWEEN @FechaInicio AND @FechaFin
          AND (@IdSucursal IS NULL OR v.IdSucursal = @IdSucursal)
        ORDER BY v.Fecha;
 
        SELECT
            COUNT(*) AS CantidadVentas,
            SUM(v.Total) AS TotalGeneral
        FROM Venta v
        WHERE v.Fecha BETWEEN @FechaInicio AND @FechaFin
          AND (@IdSucursal IS NULL OR v.IdSucursal = @IdSucursal);
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

USE DB_TIENDA_ROPA;
GO

-- 5 Funciones
-- Cantidad de ventas por sucursal
SELECT 
    IdSucursal,
    COUNT(*) AS CantidadVentas
FROM Venta
GROUP BY IdSucursal;
GO

USE DB_TIENDA_ROPA;
GO

-- 1. Conteo
SELECT COUNT(*) AS TotalVentas
FROM Venta;
GO


-- 2. Suma
SELECT SUM(Total) AS MontoTotalVentas
FROM Venta;
GO


-- 3.Average
SELECT AVG(Precio) AS PrecioPromedio
FROM Producto;
GO


-- 4. Maximo
SELECT MAX(Precio) AS PrecioMasAlto
FROM Producto;
GO


-- 5. MIN
SELECT MIN(Precio) AS PrecioMasBajo
FROM Producto;
GO