
-- Crer base de datos 
CREATE DATABASE hospital;

--Conectarse a la base da datos 
\c hospital;

--Crear tabla paciente
CREATE TABLE Paciente (
  cedula primary key not null bigint,
  nombre varchar (50),
  apellido varchar (50),
  telefono varchar (50),
  edad smallint,
  genero varchar (20)
);

--Crear tabla medico
CREATE TABLE medico (
  cedula_medico primary key not null bigint,
  nombre_medico text,
  apellido_medico text, 
);

--Crear tabla Asistentes
CREATE TABLE Asistentes (
  id primary key not null smallint,
  cedula_medico foreign key bigint,
  nombre_asistente text, 
  apellido_asistente text, 
);

--Crear tabla Citas
CREATE TABLE Citas (
  id_cita primary key not null smallint,
  id_paciente foreign key bigint,
  id_medico foreign key bigint, 
  consultorio text,
  consultorio text, 
  fecha_cita date,
  proposito text,
  entrada date, 
  salida date 
);

--Crear tabla Consultorio
CREATE TABLE Consultorio (
  id primary key not null smallint,
  consultorio foreign key text,
  disponibilidad_dias text, 
);

--Crear tabla Consultorio
CREATE TABLE Especialidad (
  id primary key not null smallint,
  cedula_medico foreign key bigint,
  especialidad text, 
);

