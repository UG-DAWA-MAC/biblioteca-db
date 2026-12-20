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

-- Insertar tres autores
INSERT INTO Autores (Nombre)
VALUES
    ('Robert C. Martin'),
    ('Erich Gamma'),
    ('Jon Duckett');
GO

-- Insertar los cuatro libros
INSERT INTO Libros (Titulo, Disponible, AutorId)
VALUES
    ('Clean Code', 1, 1),
    ('The Clean Coder', 1, 1),
    ('Design Patterns', 0, 2),
    ('HTML and CSS: Design and Build Websites', 1, 3);
GO

-- Consultar todos los autores registrados
SELECT * FROM Autores;
GO

-- Consultar todos los libros registrados
SELECT * FROM Libros;
GO

-- Consultar los libros junto con el nombre de sus autores
SELECT
    Libros.Id,
    Libros.Titulo,
    Autores.Nombre AS Autor,
    Libros.Disponible
FROM Libros

-- Relacionar la tabla Libros con la tabla Autores
INNER JOIN Autores
ON Libros.AutorId = Autores.Id;
GO

-- Mostrar solamente los libros disponibles
SELECT *
FROM Libros
WHERE Disponible = 1;
GO

-- Mostrar los libros ordenados por su titulo
SELECT *
FROM Libros
ORDER BY Titulo ASC;
GO