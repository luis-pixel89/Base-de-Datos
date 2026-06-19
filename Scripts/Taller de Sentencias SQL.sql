--ELMINAR TABLE SI EXISTE
drop table if exists estudiantes;

--CREACION TABLA ESTUDIANTES
create table estudiantes(
	id_estudiante int,
	nombres varchar(50),
	apellidos varchar(50),
	edad int,
	curso varchar(50),
	fecha_registro varchar(50),
	constraint estudiantes_pk primary key(id_estudiante)
);

--REGISTRO DE 15 ESTUDIANTES
insert into estudiantes values(1, 'Andres', 'Perez', 17, 'Informatica', '2026-05-01');
insert into estudiantes values(2, 'Andrea', 'Perez', 17, 'Sociales', '2026-05-02');
insert into estudiantes values(3, 'Juan', 'Perez', 27, 'Matematica', '2026-05-03');
insert into estudiantes values(4, 'Maria', 'Lopez', 18, 'Algebra', '2026-05-04');
insert into estudiantes values(5, 'Carlos', 'Gomez', 22, 'Trigonometria', '2026-05-05');
insert into estudiantes values(6, 'Ana', 'Torrez', 25, 'Base de Datos', '2026-05-06');
insert into estudiantes values(7, 'Luis', 'Mora', 30, 'Ingles', '2026-05-07');
insert into estudiantes values(8, 'Sofia', 'Vera', 25, 'Laboratorio', '2026-05-08');
insert into estudiantes values(9, 'Pedro', 'Castro', 18, 'Fisica', '2026-05-09');
insert into estudiantes values(10, 'Lucia', 'Diaz', 25, 'Estadistica', '2026-05-10');
insert into estudiantes values(11, 'Miguel', 'Ramos', 22, 'Programacion', '2026-05-11');
insert into estudiantes values(12, 'Elena', 'Flores', 16, 'Leyes Sociales', '2026-05-12');
insert into estudiantes values(13, 'Carlos', 'Gomez', 22, 'Leyes Sociales', '2026-05-13');
insert into estudiantes values(14, 'Luis', 'Mora', 30, 'Laboratorio', '2026-05-14');
insert into estudiantes values(15, 'Juan', 'Perez', 27, 'Trigonometria', '2026-05-15');

--CONSULTAS SELECT
--MOSTRAR TODOS LOS REGISTROS
select * from estudiantes;

--MOSTRAR UNICAMENTE NOMBRES Y CURSO
select nombres, curso from estudiantes;

--MOSTRAR ESTUDIANTES MAYORES DE 18 AÑOS
select * from estudiantes where edad>18;

--MOSTRAR ESTUDIANTES ENTRE 18 Y 25 AÑOS
select * from estudiantes where edad between 18 and 25;

--MOSTRAR ESTUDIANTES DEL CURSO BASE DE DATOS
select * from estudiantes where curso='Base de Datos';

--MOSTRAR ESTUDIANTES REGISTRADOS DESPUES DE 2026-03-01
select * from estudiantes where fecha_registro>'2026-03-01';

--MOSTRAR ESTUDAINTES REGISTRADOS ENTRE 2026-01-01 Y 2026-04-30
select * from estudiantes where fecha_registro between '2026-01-01' and '2026-04-30';

--UPDATE
--Cambiar curso
update estudiantes set curso='CONTABILIDAD' where id_estudiante=15;

--Cambiar edad
update estudiantes set edad=10 where id_estudiante=15;

--Cambiar fecha
update estudiantes set fecha_registro='2026-06-19' where id_estudiante=15;

--Cambiar varios campos al mismo tiempo
update estudiantes set fecha_registro='2026-06-19', edad=10 where id_estudiante=14;

--DELETE
--Eliminar por ID
delete from estudiantes where id_estudiante=15;

--Eliminar por curso
delete from estudiantes where curso='Programacion';

--Eliminar por edad
delete from estudiantes where edad=30;

--MODIFICACION DE LA TABLA
alter table estudiantes add column correo varchar(100);

--ACTUALIZACION DE SCRIPTS
update estudiantes set correo='andresPerez@gmail.com' where id_estudiante=1;
update estudiantes set correo='andreaPerez@gmail.com' where id_estudiante=2;
update estudiantes set correo='juanPerez@gmail.com' where id_estudiante=3;
update estudiantes set correo='mariaLopez@gmail.com' where id_estudiante=4;
update estudiantes set correo='carlosGomez@gmail.com' where id_estudiante=5;
update estudiantes set correo='anaTorrez@gmail.com' where id_estudiante=6;
update estudiantes set correo='sofiaVera@gmail.com' where id_estudiante=8;
update estudiantes set correo='pedroCastro@gmail.com' where id_estudiante=9;
update estudiantes set correo='luciaDiaz@gmail.com' where id_estudiante=10;
update estudiantes set correo='elenaFlores@gmail.com' where id_estudiante=12;
update estudiantes set correo='carlosGomez@gmail.com' where id_estudiante=13;
update estudiantes set correo='luisMora@gmail.com' where id_estudiante=14;

--CONSULTAS CON FECHAS
--Mostrar estudiantes registrados después de 2026-02-01
select * from estudiantes where fecha_registro>'2026-02-01';

--Mostrar estudiantes registrados antes de 2026-05-01.
select * from estudiantes where fecha_registro<'2026-02-01';

--Mostrar estudiantes registrados entre dos fechas.
select * from estudiantes where fecha_registro between '2026-02-01' and '2026-06-19';

--Mostrar estudiantes registrados exactamente en 2026-03-15.
select * from estudiantes where fecha_registro='2026-03-15';

--Mostrar estudiantes del curso “Programacion” registrados después de 2026-01-01.
select * from estudiantes where curso='Programacion' and fecha_registro>'2026-01-01';

select * from estudiantes;
