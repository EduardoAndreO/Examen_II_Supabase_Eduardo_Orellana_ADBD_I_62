--  SECCIÓN II: DML — Manipulación de Datos.
--  EJERCICIO 9 — INSERT: Datos de prueba provistos por la profesora.

-- Datos de prueba: libros iniciales del catálogo.
INSERT INTO public."libro" ("isbn", "titulo", "genero", "anio_publicacion", "precio", "stock")
VALUES
  ('978061965487','El Principito','Fabula',1943,150.00,20),
  ('9780547928227','El Hobbit','Fantasia',1937,280.00,5),
  ('9780439708180','Harry Potter y la Piedra Filosofal','Fantasia',1997,350.00,30),
  ('9781501156700','It','Terror',1986,420.00,10),
  ('9780812974492','Enders Game','Ciencia Ficcion',1985,200.00,0),
  ('9789992158845','El Señor del Cielo','Novela',2020,250.00,15),
  ('9780743273565','El Gran Gatsby','Novela',1925,180.00,8),
  ('9786071200006','Cien Anios de Soledad','Realismo Magico',1967,320.00,12)
ON CONFLICT ("isbn") DO NOTHING;

-- Datos de prueba: autores iniciales.
INSERT INTO autor (nombres, apellidos, nacionalidad)
VALUES
    ('Antoine de','Saint-Exupery','Francesa'),
    ('John Ronald','Tolkien','Britanica'),
    ('Joanne','Rowling','Britanica'),
    ('Stephen','King','Estadounidense'),
    ('Francis Scott','Fitzgerald','Estadounidense'),
    ('Gabriel','Garcia Marquez','Colombiana');

-- Datos de prueba — relaciones libro_autor:
INSERT INTO libro_autor (libro_id, autor_id)
SELECT l.libro_id, a.autor_id
FROM libro l, autor a
WHERE
    (l.titulo = 'El Principito'AND a.apellidos = 'Saint-Exupery')OR
    (l.titulo = 'El Hobbit'AND a.apellidos = 'Tolkien')OR
    (l.titulo = 'Harry Potter y la Piedra Filosofal'AND a.apellidos = 'Rowling')OR
    (l.titulo = 'It'AND a.apellidos = 'King')OR 
    (l.titulo = 'El Gran Gatsby'AND a.apellidos = 'Fitzgerald')OR
    (l.titulo = 'Cien Anios de Soledad'AND a.apellidos = 'Garcia Marquez');
 
-- Datos de prueba — clientes:
INSERT INTO cliente (nombres, apellidos, email, dir_ciudad)
VALUES
    ('Roberto','Sanchez Paz','roberto.s@mail.com','Tegucigalpa'),
    ('Luciana','Flores Ruiz','luciana.f@mail.com','San Pedro Sula'),
    ('Andres','Mejia Lopez','andres.m@mail.com','La Ceiba');

-- Datos de prueba — pedidos:
INSERT INTO pedido (cliente_id, total, estado)
SELECT c.cliente_id, v.total::NUMERIC, v.estado
FROM cliente c
JOIN (
    VALUES
        ('roberto.s@mail.com',430.00,'Completado'),
        ('luciana.f@mail.com',630.00,'Pendiente'),
        ('andres.m@mail.com',200.00,'Cancelado')
) AS v(email, total, estado) ON c.email = v.email;