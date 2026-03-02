CREATE DATABASE IF NOT EXISTS crud; 

USE crud; 

CREATE TABLE usuarios ( 

  usuario_id INT AUTO_INCREMENT PRIMARY KEY, 

  nombre_usuario VARCHAR(50) NOT NULL UNIQUE, 

  contrasena VARCHAR(255) NOT NULL, 

  correo VARCHAR(100) NOT NULL UNIQUE, 

  creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP 

); 

CREATE TABLE empleados ( 

  id INT AUTO_INCREMENT PRIMARY KEY, 

  nombre_usuario VARCHAR(50) NOT NULL, 

  contrasena VARCHAR(255) NOT NULL, 

  correo VARCHAR(100) NOT NULL, 

  nombre VARCHAR(100), 

  apellido VARCHAR(100), 

  edad INT, 

  puesto VARCHAR(50), 

  creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP 

);

-- crear cuenta mysql para administrador que pueda conectar remotamente
CREATE USER IF NOT EXISTS 'admin'@'%' IDENTIFIED BY 'admin';
GRANT ALL PRIVILEGES ON crud.* TO 'admin'@'%';
FLUSH PRIVILEGES; 

CREATE TABLE jugadores ( 

  jugadores_id INT AUTO_INCREMENT PRIMARY KEY, 

  nombre VARCHAR(100) NOT NULL, 

  dorsal INT NOT NULL, 

  posicion VARCHAR(50) NOT NULL, 

  edad INT NOT NULL, 

  nacionalidad VARCHAR(50) NOT NULL, 

  dni VARCHAR(9) NOT NULL UNIQUE 

); 

INSERT INTO usuarios (nombre_usuario, contrasena, correo) VALUES 

('admin', 'admin@1', 'admin@example.com'), 

('usuario1', 'usuario@1', 'usuario1@example.com');

INSERT INTO empleados (nombre_usuario, contrasena, correo, nombre, apellido, edad, puesto) VALUES 

('admin', 'admin', 'admin@racing.com', 'Administrador', 'Principal', NULL, 'Administrador'),

('mario_garcia', 'user@123', 'mario@example.com', 'Mario', 'Garcia', 34, 'Defensa'), 

('inigo_sainz', 'user@123', 'inigo@example.com', 'Íñigo', 'Sainz-Maza', 26, 'Centrocampista'), 

('suleiman', 'user@123', 'suleiman@example.com', 'Suleiman', 'Soumaré', 25, 'Delantero'), 

('gustavo_puerta', 'user@123', 'gustavo@example.com', 'Gustavo', 'Puerta', 29, 'Centrocampista'), 

('vicente', 'user@123', 'vicente@example.com', 'Vicente', 'Guisasola', 33, 'Delantero'), 

('villalibre', 'user@123', 'villalibre@example.com', 'Asier', 'Villalibre', 30, 'Delantero'), 

('andres_martin', 'user@123', 'andres@example.com', 'Andrés', 'Martín', 20, 'Delantero'), 

('mantilla', 'user@123', 'mantilla@example.com', 'Carlos', 'Mantilla', 29, 'Defensa'), 

('sangalli', 'user@123', 'sangalli@example.com', 'Agustín', 'Sangalli', 28, 'Centrocampista'), 

('aldasoro', 'user@123', 'aldasoro@example.com', 'Íkar', 'Aldasoro', 27, 'Centrocampista');

INSERT INTO jugadores (nombre, dorsal, posicion, edad, nacionalidad, dni) VALUES 

('Mario Garcia', 3, 'Defensa', 34, 'España', '11111111A'), 

('Íñigo Sainz-Maza', 6, 'Centrocampista', 26, 'España', '22222222B'), 

('Suleiman', 20, 'Delantero', 25, 'Gambia', '33333333C'), 

('Gustavo Puerta', 19, 'Centrocampista', 29, 'Colombia', '44444444D'), 

('Vicente', 10, 'Delantero', 33, 'España', '55555555E'), 

('Villalibre', 12, 'Delantero', 30, 'España', '66666666F'), 

('Andres Martin', 11, 'Delantero', 20, 'España', '77777777G'), 

('Mantilla', 2, 'Defensa', 29, 'España', '88888888H'), 

('Sangalli', 7, 'Centrocampista', 28, 'España', '99999999I'), 

('Aldasoro', 6, 'Centrocampista', 27, 'España', '10101010J'); 