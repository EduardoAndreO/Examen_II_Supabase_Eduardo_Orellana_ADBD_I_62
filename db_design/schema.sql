--  SECCIÓN I: DDL — Diseño e Implementación del Esquema
--  EJERCICIO 1 — Tabla: libro
--  Almacena el catálogo de libros disponibles en la librería.
CREATE TABLE IF NOT EXISTS Libro (
    libro_id BIGSERIAL PRIMARY KEY,
    isbn VARCHAR(13) NOT NULL UNIQUE,
    titulo VARCHAR(200) NOT NULL,
    genero VARCHAR(60) NOT NULL,
    anio_publicacion INT NOT NULL CHECK (anio_publicacion > 1800),
    precio NUMERIC(8,2) NOT NULL CHECK (precio > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

--  EJERCICIO 2 — Tabla: autor
--  Almacena la información de los autores de los libros. 
CREATE TABLE IF NOT EXISTS autor (
    autor_id BIGSERIAL PRIMARY KEY,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    nacionalidad VARCHAR(60) NOT NULL DEFAULT 'Honduras',
    sitio_web VARCHAR(120)
);

--  EJERCICIO 3 — Tabla: libro_autor — Relación N:M
--  Un libro puede tener varios autores y un autor puede haber escrito varios libros.
CREATE TABLE IF NOT EXISTS libro_autor (
    libro_id BIGINT NOT NULL,
    autor_id BIGINT NOT NULL,
 
    PRIMARY KEY (libro_id, autor_id),

    CONSTRAINT fk_libro_autor_libro
        FOREIGN KEY (libro_id)
        REFERENCES libro(libro_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_libro_autor_autor
        FOREIGN KEY (autor_id)
        REFERENCES autor(autor_id)
        ON DELETE RESTRICT
);

--  EJERCICIO 4 — Tabla: cliente
--  Almacena la información de los clientes de la librería.
CREATE TABLE IF NOT EXISTS cliente (
    cliente_id BIGSERIAL PRIMARY KEY,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE,
    dir_ciudad VARCHAR(60) NOT NULL
);

--  EJERCICIO 5 — Tabla: pedido.
--  Registra los pedidos realizados por los clientes. 
CREATE TABLE IF NOT EXISTS pedido (
    pedido_id BIGSERIAL PRIMARY KEY,
    cliente_id BIGINT NOT NULL,
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (cliente_id)
        REFERENCES cliente(cliente_id)
        ON DELETE CASCADE,
    fecha_pedido DATE NOT NULL DEFAULT CURRENT_DATE,
    total NUMERIC(10,2) NOT NULL CHECK (total > 0),
    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente'
);

--  EJERCICIO 6 — ALTER TABLE: Modificar el esquema
--  Se agregan la columna "descuento" y su restricción CHECK
ALTER TABLE public.pedido
    ADD COLUMN IF NOT EXISTS descuento NUMERIC(5,2) DEFAULT 0.00;
-- Agrega restricción CHECK: el descuento debe estar entre 0 y 100 (%)
ALTER TABLE public.pedido
    ADD CONSTRAINT chk_pedido_descuento
    CHECK (descuento >= 0 AND descuento <= 100);