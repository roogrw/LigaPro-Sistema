INSERT INTO public.clubes (nombre, nombre_comercial, ciudad, provincia, colores, ruc, email_oficial, serie, estado, es_filial, deuda_multas) VALUES
('Barcelona Sporting Club', 'Barcelona SC', 'Guayaquil', 'Guayas', 'Amarillo y Negro', '0990000000001', 'info@barcelonasc.com.ec', 'A', 'habilitado', false, 0),
('Club Sport Emelec', 'Emelec', 'Guayaquil', 'Guayas', 'Azul y Plomo', '0990000000002', 'info@emelec.com.ec', 'A', 'habilitado', false, 0),
('Liga Deportiva Universitaria', 'LDU Quito', 'Quito', 'Pichincha', 'Blanco', '1790000000001', 'info@ldu.com.ec', 'A', 'habilitado', false, 0),
('Club Independiente del Valle', 'Independiente del Valle', 'Sangolquí', 'Pichincha', 'Negro y Azul', '1790000000002', 'info@independientedelvalle.com', 'A', 'habilitado', false, 0),
('Club Deportivo El Nacional', 'El Nacional', 'Quito', 'Pichincha', 'Rojo', '1790000000003', 'info@elnacional.ec', 'A', 'habilitado', false, 0),
('Sociedad Deportiva Aucas', 'Aucas', 'Quito', 'Pichincha', 'Amarillo y Rojo', '1790000000004', 'info@aucas.ec', 'A', 'habilitado', false, 0),
('Universidad Católica del Ecuador', 'U. Católica', 'Quito', 'Pichincha', 'Celeste y Blanco', '1790000000005', 'info@ucatolica.ec', 'A', 'habilitado', false, 0),
('Club Deportivo Macará', 'Macará', 'Ambato', 'Tungurahua', 'Celeste', '1890000000001', 'info@macara.ec', 'A', 'habilitado', false, 0),
('Delfín Sporting Club', 'Delfín SC', 'Manta', 'Manabí', 'Azul y Amarillo', '1390000000001', 'info@delfin.ec', 'A', 'habilitado', false, 0),
('Mushuc Runa Sporting Club', 'Mushuc Runa', 'Echaleche', 'Tungurahua', 'Blanco y Verde', '1890000000002', 'info@mushucruna.ec', 'A', 'habilitado', false, 0),
('Orense Sporting Club', 'Orense SC', 'Machala', 'El Oro', 'Verde', '0790000000001', 'info@orense.ec', 'A', 'habilitado', false, 0),
('Técnico Universitario', 'Técnico U.', 'Ambato', 'Tungurahua', 'Rojo y Blanco', '1890000000003', 'info@tecnicou.ec', 'A', 'habilitado', false, 0),
('Cumbayá Fútbol Club', 'Cumbayá FC', 'Quito', 'Pichincha', 'Blanco y Azul', '1790000000006', 'info@cumbayafc.com', 'A', 'habilitado', false, 0),
('Libertad Fútbol Club', 'Libertad FC', 'Loja', 'Loja', 'Naranja y Blanco', '1190000000001', 'info@libertadfc.ec', 'A', 'habilitado', false, 0),
('Imbabura Sporting Club', 'Imbabura SC', 'Ibarra', 'Imbabura', 'Azul y Blanco', '1090000000001', 'info@imbabura.ec', 'A', 'habilitado', false, 0),
('Club Deportivo Cuenca', 'Deportivo Cuenca', 'Cuenca', 'Azuay', 'Rojo y Negro', '0190000000001', 'info@clubdeportivocuenca.com', 'A', 'habilitado', false, 0)
ON CONFLICT DO NOTHING;
