


/** Inventario de articulos **/
/*
	Base de datos: Inventario
	Tablas: Articulos, codigo, descripción, Precio, Tipo de articulo, Cantidad, Bodega
	Bodegas: Codigo, Nombre, Ubicaión
*/

/**  Crear Base de datos  **/

create database InventarioUH
go
use InventarioUH
go

/** Creación de talas **/

create table Bodega
(
id int primary key identity (1,1),
nombre varchar(30) not null, -- Obligatirio ,
ubicacion varchar(50) null,
)


create table TipoArticulo
(
id int primary key identity (100,10), -- 100, 110, 120, 130
descripcion varchar (30) not null,      -- Campo Obligatorio
)


--Tablas de Articulos : Código, descripción, precio, TipoArticulo, Cantidad Bodega

create table Articulo
(
id int primary key identity (1000,100), -- 1000,1110,1120, 1130
descripcion varchar (50) not null,
precio decimal (10,4) default 0,
cantidad int not null default 0,
idbodega int,  -- Llave foranea de la tabla bodega
idtipo int,    -- Llave foraneas de la tabla Tipo
CONSTRAINT FK_idbodega FOREIGN KEY (idbodega) REFERENCES bodega(id),
CONSTRAINT FK_idTipoArticulo FOREIGN KEY (idTipo) REFERENCES TipoArticulo(id),

)

-- CRUD insert, delete, update, select

-- insert
insert into bodega values ('bodega 1' , 'Almacen 1')
insert into bodega values ('bodega 2' , 'Almacen 2')
insert into bodega values ('bodega 3' , 'Almacen 3')

-- Select consultar
select * from bodega
select id , nombre, ubicacion from bodega where id = 3

--Update Actualizar
update bodega set Ubicacion = 'Almacen 1', nombre = 'Guacima' where id = 1

--- Delete
delete bodega where id = 1