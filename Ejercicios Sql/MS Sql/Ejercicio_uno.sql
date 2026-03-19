/*
EJERCICIO:

Crea una base de datos para gestionar clientes y sus pedidos.

1. Crea una tabla PADRE llamada "Clientes" que contenga:
   - ID (clave primaria, auto incremental)
   - Nombre
   - Email

2. Crea una tabla llamada "Pedidos" que contenga:
   - ID (clave primaria, auto incremental)
   - FechaPedido
   - ID_Cliente (clave foránea que haga referencia a la tabla Clientes)

3. Crea una tabla llamada "DetallePedido" que contenga:
   - ID (clave primaria, auto incremental)
   - ID_Pedido (clave foránea que haga referencia a la tabla Pedidos)
   - Producto
   - Cantidad
   - PrecioUnitario

4. Crea una tabla INDEPENDIENTE llamada "Proveedores" que contenga:
   - ID (clave primaria, auto incremental)
   - NombreProveedor
   - Telefono

5. Crea una tabla llamada "Pagos" que contenga:
   - ID (clave primaria, auto incremental)
   - ID_Pedido (clave foránea que haga referencia a la tabla Pedidos)
   - ID_Cliente (clave foránea que haga referencia a la tabla Clientes)
   - Monto
   - FechaPago


6. Utiliza ALTER TABLE para agregar las siguientes restricciones:

   - En la tabla "DetallePedido", validar que la columna Cantidad sea mayor a 0
   - En la tabla "DetallePedido", validar que la columna PrecioUnitario sea mayor a 0
   - En la tabla "Pagos", validar que la columna Monto sea mayor a 0
   - En la tabla "Clientes", evitar que la columna Email se repita (UNIQUE)

Condiciones:
- Relación:
    Clientes (1) → Pedidos (N)
    Pedidos (1) → DetallePedido (N)
- "DetallePedido" describe el contenido de cada pedido.
- "Proveedores" NO debe tener ninguna relación con las otras tablas.
- "Pagos" debe tener DOS FOREIGN KEY:
    → una hacia "Pedidos"
    → una hacia "Clientes"
- Todas las tablas deben tener PRIMARY KEY.
*/


CREATE TABLE Clientes(
    Id INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL,

    CONSTRAINT Pk_Clientes PRIMARY KEY(Id)
);

CREATE TABLE Pedidos(
    Id INT IDENTITY(1,1) NOT NULL,
    FechaPedido DATE NOT NULL,
    IdCliente INT NOT NULL,

    CONSTRAINT Pk_Pedidos PRIMARY KEY(Id),
    CONSTRAINT Fk_Pedidos_Clientes FOREIGN KEY (IdCliente)
        REFERENCES Clientes(Id)
);

CREATE TABLE DetallePedidos(
    Id INT IDENTITY(1,1) NOT NULL,
    Producto NVARCHAR(100) NOT NULL,
    Cantidad INT NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,
    IdPedido INT NOT NULL,

    CONSTRAINT Pk_DetallePedidos PRIMARY KEY (Id),
    CONSTRAINT Fk_DetallePedidos_Pedidos FOREIGN KEY (IdPedido)
        REFERENCES Pedidos(Id)

);

CREATE TABLE Proveedores(
    Id INT IDENTITY(1,1) NOT NULL,
    NombreProveedor NVARCHAR(100) NOT NULL,
    Telefono NVARCHAR(20) NOT NULL,

    CONSTRAINT Pk_Proveedores PRIMARY KEY (Id)

);

CREATE TABLE Pagos(
    Id INT IDENTITY(1,1) NOT NULL,
    Monto DECIMAL(10,2) NOT NULL,
    FechaPago DATE NOT NULL,
    IdPedido INT NOT NULL,
    IdCliente INT NOT NULL,

    CONSTRAINT Pk_Pagos PRIMARY KEY(Id),
    CONSTRAINT FK_Pagos_Pedidos FOREIGN KEY(IdPedido)
        REFERENCES Pedidos(Id),
    CONSTRAINT Fk_Pagos_Cliente FOREIGN KEY(IdCliente)
        REFERENCES Clientes(Id)

);

ALTER TABLE DetallePedidos 
    ADD CONSTRAINT CHK_DetallePedido_Cantidad
    CHECK (Cantidad > 0 );

ALTER TABLE DetallePedidos
    ADD CONSTRAINT CHK_DetallePedido_PrecioUnitario
    CHECK (PrecioUnitario > 0 );


ALTER TABLE Pagos
    ADD CONSTRAINT CHK_Pagos_Monto
    CHECK (Monto > 0);

ALTER TABLE Clientes
    ADD CONSTRAINT UQ_Clientes_Email
    UNIQUE (Email);



INSERT INTO Clientes (Nombre, Email) 
    VALUES ('Juan Perez','juan.perez@gmail.com'),
           ('Maria Lopez','maria.lopez@gmail.com'),
           ('Pedro Rojas','pedro.rojas@gmail.com'),
           ('Ana Torres','ana.torres@gmail.com'),
           ('Luis Diaz','luis.diaz@gmail.com'),
           ('Carlos Vega','carlos@gmail.com'),
           ('Sofia Ruiz','sofia@gmail.com'),
           ('Diego Castro','diego@gmail.com'),
           ('Valentina Mora','valentina@gmail.com'),
           ('Jorge Silva','jorge@gmail.com'),
           ('Camila Soto','camila@gmail.com'),
           ('Andres Flores','andres@gmail.com'),
           ('Daniela Perez','daniela@gmail.com'),
           ('Felipe Herrera','felipe@gmail.com'),
           ('Fernanda Rios','fernanda@gmail.com'),
           ('Pablo Guzman','pablo@gmail.com'),
           ('Constanza Vega','constanza@gmail.com'),
           ('Ricardo Leon','ricardo@gmail.com'),
           ('Paula Navarro','paula@gmail.com'),
           ('Sebastian Reyes','sebastian@gmail.com');



INSERT INTO Pedidos (FechaPedido, IdCliente)
    VALUES ('2026-03-01',1),
           ('2026-03-02',2),
           ('2026-03-03',3),
           ('2026-03-04',4),
           ('2026-03-05',5),
           ('2026-03-06',6),
           ('2026-03-07',7),
           ('2026-03-08',8),
           ('2026-03-09',9),
           ('2026-03-10',10),
           ('2026-03-11',11),
           ('2026-03-12',12),
           ('2026-03-13',13),
           ('2026-03-14',14),
           ('2026-03-15',15),
           ('2026-03-16',16),
           ('2026-03-17',17),
           ('2026-03-18',18),
           ('2026-03-19',19),
           ('2026-03-20',20);


INSERT INTO DetallePedidos (Producto, Cantidad, PrecioUnitario, IdPedido) 
    VALUES ('Laptop Gamer',1,750000,1),
           ('Mouse Inalambrico',2,15000,2),
           ('Teclado Mecanico',1,45000,3),
           ('Monitor 24 Pulgadas',1,180000,4),
           ('Audifonos Bluetooth',2,35000,5),
           ('Tablet Samsung',1,250000,6),
           ('Cargador USB-C',3,12000,7),
           ('Silla Gamer Pro',1,220000,8),
           ('Escritorio Oficina',1,140000,9),
           ('Pendrive 64GB',4,8000,10),
           ('Disco Duro 1TB',1,95000,11),
           ('SSD 512GB',1,85000,12),
           ('Webcam HD',1,40000,13),
           ('Microfono USB',1,55000,14),
           ('Parlantes Stereo',2,30000,15),
           ('Router WiFi 6',1,70000,16),
           ('Switch Red',1,65000,17),
           ('Cable HDMI',3,10000,18),
           ('Power Bank 20000mAh',2,25000,19),
           ('Smartwatch Xiaomi',1,120000,20);

INSERT INTO Proveedores (NombreProveedor, Telefono) 
    VALUES ('Tech Distribucion','+56911111111'),
           ('Electronica Pro','+56922222222'),
           ('Importadora Digital','+56933333333'),
           ('Gadgets Chile','+56944444444'),
           ('Soluciones IT','+56955555555'),
           ('Proveedor Norte','+56966666666'),
           ('Proveedor Sur','+56977777777'),
           ('Proveedor Centro','+56988888888'),
           ('Distribuidor Max','+56999999999'),
           ('TecnoMarket','+56910101010'),
           ('Global Tech','+56920202020'),
           ('Smart Solutions','+56930303030'),
           ('Innova Tech','+56940404040'),
           ('Chile Hardware','+56950505050'),
           ('Digital Store','+56960606060'),
           ('Proveedor Express','+56970707070'),
           ('Suministros Pro','+56980808080'),
           ('TecnoFast','+56990909090'),
           ('Importadora Plus','+56911112222'),
           ('Distribuciones Elite','+56922223333');

INSERT INTO Pagos (Monto, FechaPago, IdPedido, IdCliente) 
    VALUES (750000,'2026-03-01',1,1),
           (30000,'2026-03-02',2,2),
           (45000,'2026-03-03',3,3),
           (180000,'2026-03-04',4,4),
           (70000,'2026-03-05',5,5),
           (250000,'2026-03-06',6,6),
           (36000,'2026-03-07',7,7),
           (220000,'2026-03-08',8,8),
           (140000,'2026-03-09',9,9),
           (32000,'2026-03-10',10,10),
           (95000,'2026-03-11',11,11),
           (85000,'2026-03-12',12,12),
           (40000,'2026-03-13',13,13),
           (55000,'2026-03-14',14,14),
           (60000,'2026-03-15',15,15),
           (70000,'2026-03-16',16,16),
           (65000,'2026-03-17',17,17),
           (30000,'2026-03-18',18,18),
           (50000,'2026-03-19',19,19),
           (120000,'2026-03-20',20,20);


DROP TABLE Pagos;
DROP TABLE DetallePedidos;
DROP TABLE Pedidos;
DROP TABLE Clientes;
DROP TABLE Proveedores;