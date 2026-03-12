USE sakila;

-- Query o Consulta para tabla de "Cliente"
SELECT
	customer_id AS "ID_Cliente",
    first_name AS "Nombre",
    last_name AS "Apellido",
    store_id AS "ID_Tienda",
    active AS "Estado",
    create_date AS "Fecha_creacion"
FROM customer;

-- Query para crear tabla de "Peliculas", "Categoria_Peliculas" y "Categoria"
SELECT 
	film_id AS "ID_Pelicula",
    title AS "Titulo",
    description AS "Descripción",
    rental_rate AS "Precio_alquiler",
    length AS "Duracion_minutos",
    replacement_cost AS "Costo_reemplazo",
    rating AS "Clasificacion"
FROM film;

SELECT
	film_id AS "ID_Pelicula",
	category_id AS "ID_Categoria"
FROM film_category;

SELECT 
	category_id AS "ID_Categoria",
    name AS "Nombre_Categoria"
FROM category;

-- Query para la tabla "Tienda"
SELECT 
	store_id AS "ID_Tienda",
    manager_staff_id AS "Encargado_Tienda",
    address_id AS "ID_Direccion"
FROM store;

-- Query para crear tabla "Empleados"
SELECT
	staff_id AS "ID_Empleado",
    first_name AS "Nombre",
    last_name AS "Apellido",
    store_id AS "ID_Tienda",
    username AS "Nombre_Usuario"
FROM staff
WHERE staff_id IS NOT NULL;

-- Query para crear "Fact_Alquiler"
SELECT 
	rental_id AS "ID_Alquiler",
    rental_date AS "Fecha_Alquiler",
    inventory_id AS "ID_inventario",
    customer_id AS "ID_Cliente",
    return_date AS "Fecha_Devolucion",
    staff_id AS "ID_Empleado"
FROM rental;

SELECT * FROM inventory;

-- Query para tabla "FACT_Pagos"
SELECT 
	payment_id AS "ID_Pago",
    customer_id AS "ID_Cliente",
    staff_id AS "ID_Empleado",
    rental_id AS "ID_Alquiler",
    amount AS "Pago",
    payment_date AS "Fecha_Pago"
FROM payment;


