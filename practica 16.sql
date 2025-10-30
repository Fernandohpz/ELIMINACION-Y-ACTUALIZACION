
CREATE DATABASE practica16;

USE practica16;

CREATE TABLE CLIENTES (
    Clave_cliente CHAR(4) NOT NULL PRIMARY KEY, 
    Nombre_cliente VARCHAR(50) NOT NULL,       
    Apellidos_cliente VARCHAR(100) NOT NULL,    
    Domicilio VARCHAR(100) NULL,
    Teléfono VARCHAR(15) NULL
);


-- Inserción de los datos
INSERT INTO CLIENTES (Clave_cliente, Nombre_cliente, Apellidos_cliente, Domicilio, Teléfono) VALUES
('EC33', 'Rodrigo', 'Ledesma Guzmán', 'Rocío 98', '56-65-34-09')
INSERT INTO CLIENTES (Clave_cliente, Nombre_cliente, Apellidos_cliente, Domicilio, Teléfono) VALUES
('JS52', 'Alejandro', 'Núñez Soto', 'Nueve 3', '65-43-62-79')
INSERT INTO CLIENTES (Clave_cliente, Nombre_cliente, Apellidos_cliente, Domicilio, Teléfono) VALUES
('KC17', 'Jorge', 'Pérez Gaytán', 'Tlalcali 3', '58-43-23-11')
INSERT INTO CLIENTES (Clave_cliente, Nombre_cliente, Apellidos_cliente, Domicilio, Teléfono) VALUES
('LB66', 'Esther', 'Cañez Hidalgo', 'Sur 67', '34-29-87-49')
INSERT INTO CLIENTES (Clave_cliente, Nombre_cliente, Apellidos_cliente, Domicilio, Teléfono) VALUES
('LD49', 'Lorena', 'Domínguez Loo', 'Norte 12', '56-53-21-49');


-- Agregar la columna EDAD a la tabla CLIENTES
ALTER TABLE CLIENTES
ADD EDAD TINYINT NULL;

SELECT*FROM CLIENTES;

-- Cambiar el tipo de dato de la columna APELLIDOS CLIENTE a VARCHAR(50)
ALTER TABLE CLIENTES
ALTER COLUMN Apellidos_cliente VARCHAR(50) NOT NULL;


-- Actualizar el campo EDAD con una edad para cada cliente
UPDATE CLIENTES SET EDAD = 35 WHERE Clave_cliente = 'EC33'; -- Rodrigo
UPDATE CLIENTES SET EDAD = 28 WHERE Clave_cliente = 'JS52'; -- Alejandro
UPDATE CLIENTES SET EDAD = 42 WHERE Clave_cliente = 'KC17'; -- Jorge
UPDATE CLIENTES SET EDAD = 31 WHERE Clave_cliente = 'LB66'; -- Esther
UPDATE CLIENTES SET EDAD = 25 WHERE Clave_cliente = 'LD49'; -- Lorena

SELECT*FROM CLIENTES;


-- 6. Eliminar la columna Domicilio 
ALTER TABLE CLIENTES
DROP COLUMN Domicilio;

-- 7. Eliminar el registro del cliente JORGE
DELETE FROM CLIENTES
WHERE Nombre_cliente = 'Jorge';

-- 8. Muestra la estructura de la tabla CLIENTES
EXEC sp_help 'CLIENTES';

-- 9. Cambiar el nombre de la tabla CLIENTES a CONSUMIDORES
EXEC sp_rename 'CLIENTES', 'CONSUMIDORES';

SELECT*FROM CONSUMIDORES;





