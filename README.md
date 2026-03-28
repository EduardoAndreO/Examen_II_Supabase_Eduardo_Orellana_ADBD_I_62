# Sistema de Gestión de Librería - Examen II

Este proyecto contiene el diseño, implementación y manipulación de una base de datos relacional para una librería, optimizada para PostgreSQL (Supabase).

## 📂 Estructura del Proyecto

El repositorio se organiza en los siguientes archivos SQL:

*   **`db_design/schema.sql`**: Definición de la estructura de la base de datos (DDL). Contiene la creación de tablas, restricciones (CHECK, UNIQUE, FK) y modificaciones de esquema.
*   **`db_design/seed.sql`**: Datos de prueba iniciales (DML) para poblar el catálogo, autores, clientes y pedidos.
*   **`db_design/supabase_queries.sql`**: Ejemplos de consultas operativas, incluyendo reportes con JOINs, actualizaciones de stock y gestión de registros.

## 🏗️ Modelo de Datos

La base de datos consta de las siguientes entidades principales:

1.  **Libro**: Catálogo de libros con detalles de ISBN, género y precio.
2.  **Autor**: Información biográfica de los escritores.
3.  **Libro_Autor**: Tabla de unión para manejar la relación de muchos a muchos (N:M) entre libros y autores.
4.  **Cliente**: Registro de usuarios y su ubicación.
5.  **Pedido**: Transacciones realizadas por los clientes, incluyendo estados de entrega y descuentos.

## 🚀 Características Implementadas

*   **Integridad Referencial**: Uso de `ON DELETE CASCADE` y `RESTRICT` para proteger la coherencia de los datos.
*   **Validaciones**: Restricciones `CHECK` para asegurar que los precios sean positivos, años de publicación válidos y porcentajes de descuento correctos.
*   **Consultas Avanzadas**: 
    *   Uso de concatenación de cadenas para nombres completos.
    *   Filtros complejos con operadores lógicos.
    *   Uso de `INNER JOIN` para relacionar múltiples tablas.

## 🛠️ Cómo utilizar

1.  **Crear el Esquema**: Ejecuta el contenido de `schema.sql` en tu editor SQL de Supabase.
2.  **Cargar Datos**: Ejecuta `seed.sql` para tener información de prueba disponible.
3.  **Probar Consultas**: Utiliza `supabase_queries.sql` para verificar el funcionamiento de los reportes y las operaciones de actualización/eliminación.

---
**Desarrollado por:** Eduardo Orellana
**Curso:** Administración de Bases de Datos I