-- ==========================================
-- SCRIPT DE SEMILLA - LIGAPRO ECUADOR SERIE A (16 EQUIPOS)
-- ==========================================

-- 0. Limpieza (Opcional, limpiar datos generados anteriormente para no duplicar)
DELETE FROM jugadores;
DELETE FROM cuerpo_tecnico;
DELETE FROM estadios;
DELETE FROM clubes;

-- 1. Insertar Clubes (Los 16 de la Serie A)
INSERT INTO clubes (id, nombre, nombre_comercial, ruc, email_oficial, ciudad, provincia, colores, estado, es_filial, serie, deuda_multas) VALUES
('00000000-0000-4000-a000-000000000001', 'Sociedad Deportiva Aucas', 'Aucas', '1790000000001', 'info@aucas.ec', 'Quito', 'Pichincha', 'Amarillo y Rojo', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000002', 'Barcelona Sporting Club', 'Barcelona SC', '0990000000001', 'info@barcelonasc.com.ec', 'Guayaquil', 'Guayas', 'Amarillo y Negro', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000003', 'Cumbayá Fútbol Club', 'Cumbayá FC', '1790000000002', 'info@cumbayafc.com', 'Quito', 'Pichincha', 'Blanco y Celeste', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000004', 'Delfín Sporting Club', 'Delfín SC', '1390000000001', 'info@delfinsc.com', 'Manta', 'Manabí', 'Azul y Amarillo', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000005', 'Club Deportivo Cuenca', 'Deportivo Cuenca', '0190000000001', 'info@deportivocuenca.com', 'Cuenca', 'Azuay', 'Rojo y Negro', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000006', 'Club Deportivo El Nacional', 'El Nacional', '1790000000003', 'info@elnacional.ec', 'Quito', 'Pichincha', 'Rojo, Azul y Celeste', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000007', 'Club Sport Emelec', 'Emelec', '0990000000002', 'info@emelec.com.ec', 'Guayaquil', 'Guayas', 'Azul y Plomo', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000008', 'Imbabura Sporting Club', 'Imbabura SC', '1090000000001', 'info@imbaburasc.com', 'Ibarra', 'Imbabura', 'Azul y Blanco', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000009', 'Club Deportivo Independiente del Valle', 'Independiente del Valle', '1790000000004', 'info@idv.com.ec', 'Sangolquí', 'Pichincha', 'Negro y Azul', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000010', 'Liga Deportiva Universitaria', 'LDU Quito', '1790000000005', 'info@ldu.com.ec', 'Quito', 'Pichincha', 'Blanco y Rojo', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000011', 'Libertad Fútbol Club', 'Libertad FC', '1190000000001', 'info@libertadfc.com', 'Loja', 'Loja', 'Naranja y Blanco', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000012', 'Club Social y Deportivo Macará', 'Macará', '1890000000001', 'info@macara.ec', 'Ambato', 'Tungurahua', 'Celeste y Blanco', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000013', 'Mushuc Runa Sporting Club', 'Mushuc Runa', '1890000000002', 'info@mushucruna.com', 'Ambato', 'Tungurahua', 'Verde y Rojo', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000014', 'Orense Sporting Club', 'Orense SC', '0790000000001', 'info@orense.com', 'Machala', 'El Oro', 'Verde y Blanco', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000015', 'Club Técnico Universitario', 'Técnico Universitario', '1890000000003', 'info@tecnicouniversitario.com', 'Ambato', 'Tungurahua', 'Rojo y Blanco', 'habilitado', false, 'A', 0),
('00000000-0000-4000-a000-000000000016', 'Club Deportivo Universidad Católica', 'Universidad Católica', '1790000000006', 'info@ucatolica.com', 'Quito', 'Pichincha', 'Celeste y Blanco', 'habilitado', false, 'A', 0);

-- 2. Insertar Estadios (Los 16 estadios principales)
INSERT INTO estadios (nombre, ciudad, capacidad, tipo_cesped, certificado_var, estado_calificacion, club_id) VALUES
('Estadio Gonzalo Pozo Ripalda', 'Quito', 18799, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000001'),
('Monumental Banco Pichincha', 'Guayaquil', 59283, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000002'),
('Estadio Olímpico Atahualpa', 'Quito', 35258, 'natural', true, 'condicionado', '00000000-0000-4000-a000-000000000003'),
('Estadio Jocay', 'Manta', 22000, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000004'),
('Estadio Alejandro Serrano Aguilar', 'Cuenca', 16500, 'natural', true, 'condicionado', '00000000-0000-4000-a000-000000000005'),
('Estadio Olímpico Atahualpa', 'Quito', 35258, 'natural', true, 'condicionado', '00000000-0000-4000-a000-000000000006'),
('Estadio George Capwell', 'Guayaquil', 40000, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000007'),
('Estadio Olímpico de Ibarra', 'Ibarra', 17300, 'natural', false, 'calificado', '00000000-0000-4000-a000-000000000008'),
('Estadio Banco Guayaquil', 'Sangolquí', 12000, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000009'),
('Estadio Rodrigo Paz Delgado', 'Quito', 41575, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000010'),
('Estadio Federativo Reina del Cisne', 'Loja', 14935, 'natural', false, 'condicionado', '00000000-0000-4000-a000-000000000011'),
('Estadio Bellavista', 'Ambato', 16467, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000012'),
('Estadio Cooperativa Mushuc Runa', 'Echaleche', 8200, 'natural', false, 'condicionado', '00000000-0000-4000-a000-000000000013'),
('Estadio 9 de Mayo', 'Machala', 16500, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000014'),
('Estadio Bellavista', 'Ambato', 16467, 'natural', true, 'calificado', '00000000-0000-4000-a000-000000000015'),
('Estadio Olímpico Atahualpa', 'Quito', 35258, 'natural', true, 'condicionado', '00000000-0000-4000-a000-000000000016');

-- 3. Insertar Directores Técnicos
INSERT INTO cuerpo_tecnico (club_id, nombre, rol, estado) VALUES
('00000000-0000-4000-a000-000000000001', 'Gerardo Espinoza', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000002', 'Ariel Holan', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000003', 'Norberto Araujo', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000004', 'Juan Pablo Buch', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000005', 'Igor Oca', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000006', 'Marcelo Zuleta', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000007', 'Hernán Torres', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000008', 'Joe Armas', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000009', 'Javier Gandolfi', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000010', 'Josep Alcácer', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000011', 'Geovanny Cumbicus', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000012', 'Alexander Pallarés', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000013', 'Renato Salas', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000014', 'Nicolás Chietino', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000015', 'Paul Vélez', 'director_tecnico', 'activo'),
('00000000-0000-4000-a000-000000000016', 'Jorge Célico', 'director_tecnico', 'activo');

-- 4. Insertar Jugadores (3 jugadores top por cada club)
INSERT INTO jugadores (club_id, nombre, cedula_pasaporte, fecha_nacimiento, nacionalidad, posicion, numero_camiseta, estado, tarjetas_amarillas_fase) VALUES
-- Aucas
('00000000-0000-4000-a000-000000000001', 'Luis Cano', '1700000001', '1999-05-12', 'Ecuador', 'Mediocampista', 10, 'habilitado', 0),
('00000000-0000-4000-a000-000000000001', 'Jeison Medina', '1700000002', '1995-02-27', 'Colombia', 'Delantero Centro', 9, 'habilitado', 0),
('00000000-0000-4000-a000-000000000001', 'Carlos Rolón', '1700000003', '1992-11-09', 'Paraguay', 'Defensa Central', 4, 'habilitado', 0),
-- Barcelona SC
('00000000-0000-4000-a000-000000000002', 'Damián Díaz', '0900000001', '1986-05-01', 'Ecuador', 'Mediocampista Ofensivo', 10, 'habilitado', 0),
('00000000-0000-4000-a000-000000000002', 'Javier Burrai', '0900000002', '1990-10-09', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000002', 'Francisco Fydriszewski', '0900000003', '1993-04-13', 'Argentina', 'Delantero Centro', 9, 'habilitado', 0),
-- Cumbayá
('00000000-0000-4000-a000-000000000003', 'Juan Carlos Paredes', '1700000004', '1987-07-08', 'Ecuador', 'Lateral Derecho', 4, 'habilitado', 0),
('00000000-0000-4000-a000-000000000003', 'Elian Carabalí', '1700000005', '2000-07-28', 'Ecuador', 'Delantero Centro', 9, 'habilitado', 0),
('00000000-0000-4000-a000-000000000003', 'Leonel Nazareno', '1700000006', '1994-08-05', 'Ecuador', 'Portero', 1, 'habilitado', 0),
-- Delfín
('00000000-0000-4000-a000-000000000004', 'Brian Heras', '1300000001', '1995-04-17', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000004', 'Nicolás Goitea', '1300000002', '1997-03-09', 'Argentina', 'Defensa Central', 3, 'habilitado', 0),
('00000000-0000-4000-a000-000000000004', 'José Angulo', '1300000003', '1995-02-03', 'Ecuador', 'Delantero Centro', 19, 'habilitado', 0),
-- Deportivo Cuenca
('00000000-0000-4000-a000-000000000005', 'Hamilton Piedra', '0100000001', '1993-02-20', 'Ecuador', 'Portero', 32, 'habilitado', 0),
('00000000-0000-4000-a000-000000000005', 'Lucas Mancinelli', '0100000002', '1989-07-06', 'Argentina', 'Mediocampista Ofensivo', 7, 'habilitado', 1),
('00000000-0000-4000-a000-000000000005', 'Pablo Magnín', '0100000003', '1990-04-25', 'Argentina', 'Delantero Centro', 9, 'habilitado', 0),
-- El Nacional
('00000000-0000-4000-a000-000000000006', 'David Cabezas', '1700000007', '1995-10-23', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000006', 'Manu Balda', '1700000008', '1992-02-21', 'Ecuador', 'Mediocampista Ofensivo', 10, 'habilitado', 0),
('00000000-0000-4000-a000-000000000006', 'Antony Chere', '1700000009', '1996-03-22', 'Ecuador', 'Delantero Centro', 11, 'habilitado', 0),
-- Emelec
('00000000-0000-4000-a000-000000000007', 'Pedro Ortiz', '0900000004', '1990-02-19', 'Ecuador', 'Portero', 12, 'habilitado', 0),
('00000000-0000-4000-a000-000000000007', 'Luis Fernando León', '0900000005', '1993-04-11', 'Ecuador', 'Defensa Central', 14, 'habilitado', 0),
('00000000-0000-4000-a000-000000000007', 'Facundo Castelli', '0900000006', '1995-04-12', 'Argentina', 'Delantero Centro', 9, 'habilitado', 1),
-- Imbabura SC
('00000000-0000-4000-a000-000000000008', 'Mario Valero', '1000000001', '1993-03-24', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000008', 'Leandro Pantoja', '1000000002', '1992-01-20', 'Ecuador', 'Mediocampista Ofensivo', 10, 'habilitado', 0),
('00000000-0000-4000-a000-000000000008', 'Federico Paz', '1000000003', '1994-06-12', 'Argentina', 'Delantero Centro', 9, 'habilitado', 0),
-- Independiente del Valle
('00000000-0000-4000-a000-000000000009', 'Kendry Páez', '1700000010', '2007-05-04', 'Ecuador', 'Mediocampista Ofensivo', 55, 'habilitado', 0),
('00000000-0000-4000-a000-000000000009', 'Junior Sornoza', '1700000011', '1994-01-28', 'Ecuador', 'Mediocampista Ofensivo', 10, 'habilitado', 0),
('00000000-0000-4000-a000-000000000009', 'Moisés Ramírez', '1700000012', '2000-09-09', 'Ecuador', 'Portero', 1, 'habilitado', 0),
-- LDU
('00000000-0000-4000-a000-000000000010', 'Alexander Domínguez', '1700000013', '1987-06-05', 'Ecuador', 'Portero', 22, 'habilitado', 0),
('00000000-0000-4000-a000-000000000010', 'Ezequiel Piovi', '1700000014', '1992-08-20', 'Argentina', 'Mediocampista Defensivo', 18, 'habilitado', 0),
('00000000-0000-4000-a000-000000000010', 'Alex Arce', '1700000015', '1995-06-16', 'Paraguay', 'Delantero Centro', 19, 'habilitado', 0),
-- Libertad FC
('00000000-0000-4000-a000-000000000011', 'Eduardo Bores', '1100000001', '2001-08-14', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000011', 'Pedro Larrea', '1100000002', '1986-05-21', 'Ecuador', 'Mediocampista Defensivo', 5, 'habilitado', 0),
('00000000-0000-4000-a000-000000000011', 'Lautaro Disanto', '1100000003', '1998-05-23', 'Argentina', 'Mediocampista Ofensivo', 10, 'habilitado', 0),
-- Macará
('00000000-0000-4000-a000-000000000012', 'Cristian Correa', '1800000001', '1991-05-25', 'Argentina', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000012', 'Facundo Pons', '1800000002', '1995-11-22', 'Argentina', 'Delantero Centro', 9, 'habilitado', 0),
('00000000-0000-4000-a000-000000000012', 'Janpol Morales', '1800000003', '1999-07-14', 'Ecuador', 'Extremo Izquierdo', 11, 'habilitado', 0),
-- Mushuc Runa
('00000000-0000-4000-a000-000000000013', 'Jorge Pinos', '1800000004', '1989-10-10', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000013', 'Sergio González', '1800000005', '1995-04-05', 'Argentina', 'Mediocampista Ofensivo', 10, 'habilitado', 0),
('00000000-0000-4000-a000-000000000013', 'Diego Ledesma', '1800000006', '1993-08-31', 'Argentina', 'Delantero Centro', 9, 'habilitado', 0),
-- Orense
('00000000-0000-4000-a000-000000000014', 'Rolando Silva', '0700000001', '1995-07-10', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000014', 'Gabriel Achilier', '0700000002', '1985-03-24', 'Ecuador', 'Defensa Central', 24, 'habilitado', 0),
('00000000-0000-4000-a000-000000000014', 'Agustín Herrera', '0700000003', '1992-09-02', 'Argentina', 'Delantero Centro', 9, 'habilitado', 0),
-- Técnico Universitario
('00000000-0000-4000-a000-000000000015', 'Walter Chávez', '1800000007', '1994-04-06', 'Ecuador', 'Portero', 1, 'habilitado', 0),
('00000000-0000-4000-a000-000000000015', 'Diego Armas', '1800000008', '1990-08-02', 'Ecuador', 'Mediocampista Ofensivo', 8, 'habilitado', 0),
('00000000-0000-4000-a000-000000000015', 'Rodrigo Ruiz Díaz', '1800000009', '1999-01-15', 'Paraguay', 'Delantero Centro', 9, 'habilitado', 0),
-- Universidad Católica
('00000000-0000-4000-a000-000000000016', 'Rafael Romo', '1700000016', '1990-02-25', 'Venezuela', 'Portero', 22, 'habilitado', 0),
('00000000-0000-4000-a000-000000000016', 'Kevin Minda', '1700000017', '1998-11-21', 'Ecuador', 'Defensa Central', 4, 'habilitado', 0),
('00000000-0000-4000-a000-000000000016', 'Ismael Díaz', '1700000018', '1997-05-12', 'Panamá', 'Delantero Centro', 11, 'habilitado', 0);
