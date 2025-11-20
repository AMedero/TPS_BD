
-- Ejercicio 1: Crea una vista que muestre el título, el autor y el precio de todos los libros de la tabla
-- titles.

 create view vista_ejercicio1 
 as
	select 		title, type, price
   from 		titles;

   drop view if exists vista_empleados;


-- Ejercicio 2: Crea una vista que muestre el título, el autor, el precio y el tipo de todos los libros de la
-- tabla titles.

create view vista_ejercicio2 as
SELECT t.title titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) autor,
    t.price precio,
    t.type tipo
FROM titles t
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id;




-- Ejercicio 3: Crea una vista que muestre el título, el autor, el precio y la fecha de publicación de
-- todos los libros de la tabla titles.

create view vista_ejercicio3 as
SELECT t.title titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) autor,
    t.pubdate fecha_de_publicacion,
    t.price precio
FROM titles t
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id;



-- Ejercicio 4: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales.

drop view if exists vista_ejercicio4;

CREATE VIEW vista_ejercicio4 AS
SELECT
    t.title titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) autor,
    t.price precio,
    s.qty cantidad_vendida
FROM sales s
JOIN titles t ON s.title_id= t.title_id
JOIN  titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id;



-- Ejercicio 5: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda.


CREATE VIEW vista_ejercicio5 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    s.qty AS cantidad_vendida,
    st.stor_name AS nombre_tienda
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
ORDER BY st.stor_name, t.title;




-- Ejercicio 6: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tipo de libro.

CREATE VIEW vista_ejercicio6 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    t.type as tipo_de_libro
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
GROUP BY t.title,autor, precio, tipo_de_libro
ORDER BY t.type;

drop view if exists vista_ejercicio6




-- Ejercicio 7: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda y tipo de libro.

CREATE VIEW vista_ejercicio7 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro
ORDER BY nombre_tienda, tipo_libro;


-- Ejercicio 8: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda y año de publicación.

CREATE VIEW vista_ejercicio8 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    YEAR(t.pubdate) AS año_publicacion
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
GROUP BY t.title, autor, t.price, nombre_tienda, año_publicacion
ORDER BY nombre_tienda, año_publicacion;



-- Ejercicio 9: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda, tipo de libro y año de publicación.

DROP VIEW IF EXISTS vista_ejercicio9;

CREATE VIEW vista_ejercicio9 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro,
    YEAR(t.pubdate) AS año_publicacion
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro, año_publicacion
ORDER BY nombre_tienda, tipo_libro, año_publicacion;


-- Ejercicio 10: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda, tipo de libro, año de publicación y mes de publicación.

DROP VIEW IF EXISTS vista_ejercicio10;

CREATE VIEW vista_ejercicio10 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro,
    YEAR(t.pubdate) AS año_publicacion,
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro, año_publicacion, mes_publicacion
ORDER BY nombre_tienda, tipo_libro, año_publicacion, mes_publicacion;


-- Vistas que tienen condiciones con la cláusula WHERE:

-- Ejercicio 11: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda, tipo de libro y año de publicación, pero solo para las
-- ventas que superaron los 10 libros.

DROP VIEW IF EXISTS vista_ejercicio11;

CREATE VIEW vista_ejercicio11 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro,
    YEAR(t.pubdate) AS año_publicacion
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro, año_publicacion
HAVING cantidad_vendida >10
ORDER BY nombre_tienda, tipo_libro, año_publicacion;




-- Ejercicio 12: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda, tipo de libro y año de publicación, pero solo para las
-- ventas que se realizaron en el año 1990.

DROP VIEW IF EXISTS vista_ejercicio12;

CREATE VIEW vista_ejercicio12 AS
SELECT 
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro,
    YEAR(t.pubdate) AS año_publicacion
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro, año_publicacion
HAVING año_publicacion =1990
ORDER BY nombre_tienda, tipo_libro, año_publicacion;



-- Ejercicio 13: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda, tipo de libro y año de publicación, pero solo para las
-- ventas que se realizaron entre 1990 y 1994.

DROP VIEW IF EXISTS vista_ejercicio13;

CREATE VIEW vista_ejercicio13 AS
SELECT
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro,
    YEAR(s.ord_date) AS año_venta
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro, año_venta
HAVING año_venta BETWEEN 1990 AND 1994
ORDER BY nombre_tienda, tipo_libro, año_venta;




-- Ejercicio 14: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda, tipo de libro y año de publicación, pero solo para las
-- ventas que se realizaron en la tienda con el ID 7066.

DROP VIEW IF EXISTS vista_ejercicio14;


CREATE VIEW vista_ejercicio14 AS
SELECT
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro,
    YEAR(t.pubdate) AS año_publicacion
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
WHERE st.stor_id = '7066'
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro, año_publicacion
ORDER BY tipo_libro, año_publicacion;


-- Ejercicio 15: Crea una vista que muestre el título, el autor, el precio y la cantidad vendida de todos
-- los libros de la tabla sales por cada tienda, tipo de libro y año de publicación, pero solo para las
-- ventas que se realizaron por el autor con el ID 172.
-- Actualización de datos en tablas mediante la actualización de vistas:

DROP VIEW IF EXISTS vista_ejercicio15;
CREATE VIEW vista_ejercicio15 AS
SELECT
    t.title AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price AS precio,
    SUM(s.qty) AS cantidad_vendida,
    st.stor_name AS nombre_tienda,
    t.type AS tipo_libro,
    YEAR(t.pubdate) AS año_publicacion
FROM sales s
JOIN titles t ON s.title_id = t.title_id
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN stores st ON s.stor_id = st.stor_id
WHERE a.au_id = 172
GROUP BY t.title, autor, t.price, nombre_tienda, tipo_libro, año_publicacion
ORDER BY tipo_libro, año_publicacion;

-- Ejercicio 16: Crea una vista que permita actualizar el precio de un libro en la tabla titles.

DROP VIEW IF EXISTS vista_ejercicio16;

CREATE VIEW vista_ejercicio16 AS
SELECT title_id, title, price
FROM titles
WHERE title_id IS NOT NULL
WITH CHECK OPTION;

UPDATE vista_ejercicio16
SET price = 29.99
WHERE title_id = 12;

-- Ejercicio 17: Crea una vista que permita actualizar el nombre de un autor en la tabla authors.

DROP VIEW IF EXISTS vista_ejercicio17;

CREATE VIEW vista_ejercicio17 AS
SELECT au_id, au_fname, au_lname
FROM authors
WHERE au_id IS NOT NULL
WITH CHECK OPTION;
UPDATE vista_ejercicio17
SET au_fname = 'Joaquin', au_lname='Salas'
WHERE au_id = 172;

-- Ejercicio 18: Crea una vista que permita actualizar la cantidad vendida de un libro en la tabla sales.

DROP VIEW IF EXISTS vista_ejercicio18;

CREATE VIEW vista_ejercicio18 AS
SELECT title_id, stor_id, ord_num, qty
FROM sales
WHERE title_id IS NOT NULL AND stor_id IS NOT NULL
WITH CHECK OPTION;

update vista_ejercicio18
SET title_id =99, qty=99
where title_id = 2;

-- Ejercicio 19: Crea una vista que permita actualizar la fecha de publicación de un libro en la tabla
-- titles.

DROP VIEW IF EXISTS vista_ejercicio19;

CREATE VIEW vista_ejercicio19 AS
SELECT title_id, title, pubdate
FROM titles
WHERE title_id IS NOT NULL
WITH CHECK OPTION;

update vista_ejercicio19
SET title_id =99, title='LA CASA DE LOS ESPIRITUS'
where title_id = 18;



-- Ejercicio 20: Crea una vista que permita actualizar el tipo de un libro en la tabla titles.

DROP VIEW IF EXISTS vista_ejercicio20;

CREATE VIEW vista_ejercicio20 AS
SELECT title_id, title, type
FROM titles
WHERE title_id IS NOT NULL
WITH CHECK OPTION

update vista_ejercicio20
SET title_id =50, title='LA CASA EMBRUJADA'
where title_id = 99;

