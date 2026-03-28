--  SECCIÓN II: DML — Manipulación de Datos.
--  EJERCICIO 10 — SELECT con filtro y ORDER BY
--  Lista todos los libros del género 'Novela' con stock > 5.
--  Columnas: título, género, precio, stock.
SELECT
    titulo,
    genero,
    precio,
    stock

FROM libro

WHERE
  genero = 'Novela'
  AND stock > 5
ORDER BY precio DESC;

--  EJERCICIO 11 — SELECT con JOIN
--  Lista todos los libros junto con la información de sus autor.
--  Columnas: título, género, nombre completo del autor, nacionalidad.
SELECT
    l.titulo,
    l.genero,
    (a.nombres || ' ' || a.apellidos) AS nombre_autor,
    a.nacionalidad
FROM libro l
INNER JOIN libro_autor la ON l.libro_id = la.libro_id
INNER JOIN autor a        ON la.autor_id = a.autor_id
ORDER BY l.titulo ASC;

--  EJERCICIO 12 — SELECT múltiples JOINS
--  Lista todos los pedidos con la información del cliente.
--  Columnas: pedido_id, nombre completo del cliente, email.
SELECT
    p.pedido_id,
    (c.nombres || ' ' || c.apellidos) AS nombre_cliente,
    c.email,
    p.fecha_pedido,
    p.total,
    p.estado
FROM pedido p
INNER JOIN cliente c ON p.cliente_id = c.cliente_id
ORDER BY p.fecha_pedido DESC; -- Más reciente primero

-- EJERCICIO 13 — UPDATE: Actualización de datos
-- Aumentar el stock de 'El Gran Gatsby' en 10 unidades.
-- Se filtra por título en lugar de ID.
UPDATE libro
SET stock = stock + 10
WHERE titulo = 'El Gran Gatsby';
SELECT titulo, stock FROM libro WHERE titulo = 'El Gran Gatsby';
UPDATE pedido
SET estado = 'Completado'
WHERE total > 500.00;
SELECT pedido_id, total, estado FROM pedido ORDER BY pedido_id;

--  EJERCICIO 14 — DELETE: Eliminación y restricciones
DELETE FROM autor
WHERE apellidos = 'Tolkien';
DELETE FROM pedido
WHERE estado = 'Cancelado';
SELECT * FROM pedido WHERE estado = 'Cancelado';