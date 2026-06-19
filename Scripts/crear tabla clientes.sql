drop table if exists clientes;

--Crear Tabla Clientes
create table clientes(
	cedula char(10) not null,
	nombre varchar(50) not null,
	apellido varchar(50) not null,
	edad int,

	constraint clientes_pk primary key(cedula)
);

--INSERTAR DATOS O AGREGARLOS

insert into clientes values('1234567890', 'Andres', 'Perez', 67);
insert into clientes values('1234567891', 'Andrea', 'Perez', 67);
insert into clientes values('1010101010', 'Juan', 'Perez', 67);
insert into clientes values('0202020202', 'Maria', 'Lopez', 18);
insert into clientes values('0303030303', 'Carlos', 'Gomez', 22);
insert into clientes values('0404040404', 'Ana', 'Torrez', 25);
insert into clientes values('0505050505', 'Luis', 'Mora', 30);
insert into clientes values('0606060606', 'Sofia', 'Vera', 35);
insert into clientes values('0707070707', 'Pedro', 'Castro', 40);
insert into clientes values('0808080808', 'Lucia', 'Diaz', 45);
insert into clientes values('0909090909', 'Miguel', 'Ramos', 50);
insert into clientes values('1010101010', 'Elena', 'Flores', 60);

insert into clientes(cedula, nombre, apellido, edad)
values('1234567890', 'Andres', 'Perez', 67);

--SELECT O MOSTRAR DATOS
select nombre,edad from clientes;

select * from clientes;

select * from clientes where edad>25;

select * from clientes where edad between 10 and 25;

select * from clientes where edad>18 and edad<40;

select * from clientes where edad=17 or edad=40;

--UPDATE O ACTUALIZAR
update clientes set edad=10 where apellido='Perez';

--DELETE O ELIMINAR
delete from clientes where cedula='1010101010';

