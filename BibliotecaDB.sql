-- Crear la base de datos BibliotecaDB
CREATE DATABASE BibliotecaDB;
GO

-- Seleccionar la base de datos para trabajar
USE BibliotecaDB;
GO

-- Crear la tabla Autores
CREATE TABLE Autores (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL
);
GO

-- Crear la tabla Libros
CREATE TABLE Libros (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Titulo VARCHAR(150) NOT NULL,
    Disponible BIT NOT NULL,
    AutorId INT NOT NULL,
    CONSTRAINT FK_Libros_Autores
    FOREIGN KEY (AutorId)
    REFERENCES Autores(Id)
);
GO