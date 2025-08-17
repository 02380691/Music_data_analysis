/*============================================================
    Music Data Analysis – SQL Solutions
    Dataset: music_data
    Author: Ritesh Duvedi
    Purpose: Answers to various business questions using SQL
============================================================*/


/*============================================================
    QUESTION SET 1 – EASY
============================================================*/

/* Q1: Find the senior-most employee based on job title */
SELECT title, last_name, first_name
FROM employee
ORDER BY levels DESC
LIMIT 1;


/* Q2: Find countries with the most invoices */
SELECT COUNT(*) AS invoice_count, billing_country
FROM invoice
GROUP BY billing_country
ORDER BY invoice_count DESC;


/* Q3: Get the top 3 invoice totals */
SELECT total
FROM invoice
ORDER BY total DESC
LIMIT 3;


/* Q4: Find the city with the highest total invoice amount */
SELECT billing_city, SUM(total) AS total_invoice_amount
FROM invoice
GROUP BY billing_city
ORDER BY total_invoice_amount DESC
LIMIT 1;


/* Q5: Identify the best customer (highest spending) */
SELECT c.customer_id, first_name, last_name, SUM(total) AS total_spending
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY c.customer_id
ORDER BY total_spending DESC
LIMIT 1;



/*============================================================
    QUESTION SET 2 – MODERATE
============================================================*/

/* Q1: List Rock music listeners (email, name, genre), ordered by email */

/* Method 1 – Using Subquery */
SELECT DISTINCT email, first_name, last_name
FROM customer
JOIN invoice ON customer.customer_id = invoice.customer_id
JOIN invoiceline ON invoice.invoice_id = invoiceline.invoice_id
WHERE track_id IN (
    SELECT track_id
    FROM track
    JOIN genre ON track.genre_id = genre.genre_id
    WHERE genre.name = 'Rock'
)
ORDER BY email;


/* Method 2 – Direct JOINs */
SELECT DISTINCT email AS Email, first_name AS FirstName, last_name AS LastName, genre.name AS Genre
FROM customer
JOIN invoice ON invoice.customer_id = customer.customer_id
JOIN invoiceline ON invoiceline.invoice_id = invoice.invoice_id
JOIN track ON track.track_id = invoiceline.track_id
JOIN genre ON genre.genre_id = track.genre_id
WHERE genre.name = 'Rock'
ORDER BY email;


/* Q2: Find top 10 rock artists by track count */
SELECT a.artist_id, a.name, COUNT(*) AS number_of_songs
FROM track t
JOIN album al ON al.album_id = t.album_id
JOIN artist a ON a.artist_id = al.artist_id
JOIN genre g ON g.genre_id = t.genre_id
WHERE g.name = 'Rock'
GROUP BY a.artist_id
ORDER BY number_of_songs DESC
LIMIT 10;


/* Q3: Tracks longer than the average track length */
SELECT name, milliseconds
FROM track
WHERE milliseconds > (
    SELECT AVG(milliseconds) FROM track
)
ORDER BY milliseconds DESC;



/*============================================================
    QUESTION SET 3 – ADVANCED
============================================================*/

/* Q1: Find amount spent by each customer on the best-selling artist */
WITH best_selling_artist AS (
    SELECT a.artist_id, a.name AS artist_name,
           SUM(il.unit_price * il.quantity) AS total_sales
    FROM invoice_line il
    JOIN track t ON t.track_id = il.track_id
    JOIN album al ON al.album_id = t.album_id
    JOIN artist a ON a.artist_id = al.artist_id
    GROUP BY a.artist_id
    ORDER BY total_sales DESC
    LIMIT 1
)
SELECT c.customer_id, c.first_name, c.last_name, bsa.artist_name,
       SUM(il.unit_price * il.quantity) AS amount_spent
FROM invoice i
JOIN customer c ON c.customer_id = i.customer_id
JOIN invoice_line il ON il.invoice_id = i.invoice_id
JOIN track t ON t.track_id = il.track_id
JOIN album al ON al.album_id = t.album_id
JOIN best_selling_artist bsa ON bsa.artist_id = al.artist_id
GROUP BY c.customer_id, c.first_name, c.last_name, bsa.artist_name
ORDER BY amount_spent DESC;


/* Q2: Find most popular music genre in each country */

/* Method 1 – Using CTE */
WITH popular_genre AS (
    SELECT COUNT(il.quantity) AS purchases, c.country, g.name, g.genre_id,
           ROW_NUMBER() OVER(PARTITION BY c.country ORDER BY COUNT(il.quantity) DESC) AS RowNo
    FROM invoice_line il
    JOIN invoice i ON i.invoice_id = il.invoice_id
    JOIN customer c ON c.customer_id = i.customer_id
    JOIN track t ON t.track_id = il.track_id
    JOIN genre g ON g.genre_id = t.genre_id
    GROUP BY c.country, g.name, g.genre_id
)
SELECT * 
FROM popular_genre
WHERE RowNo = 1;


/* Method 2 – Using Recursive */
WITH sales_per_country AS (
    SELECT COUNT(*) AS purchases_per_genre, c.country, g.name, g.genre_id
    FROM invoice_line il
    JOIN invoice i ON i.invoice_id = il.invoice_id
    JOIN customer c ON c.customer_id = i.customer_id
    JOIN track t ON t.track_id = il.track_id
    JOIN genre g ON g.genre_id = t.genre_id
    GROUP BY c.country, g.name, g.genre_id
),
max_genre_per_country AS (
    SELECT country, MAX(purchases_per_genre) AS max_purchases
    FROM sales_per_country
    GROUP BY country
)
SELECT spc.*
FROM sales_per_country spc
JOIN max_genre_per_country mgpc
    ON spc.country = mgpc.country
WHERE spc.purchases_per_genre = mgpc.max_purchases;


/* Q3: Find top spending customer for each country */

/* Method 1 – Using CTE */
WITH customer_with_country AS (
    SELECT c.customer_id, c.first_name, c.last_name, billing_country,
           SUM(total) AS total_spending,
           ROW_NUMBER() OVER(PARTITION BY billing_country ORDER BY SUM(total) DESC) AS RowNo
    FROM invoice i
    JOIN customer c ON c.customer_id = i.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, billing_country
)
SELECT *
FROM customer_with_country
WHERE RowNo = 1;


/* Method 2 – Using Recursive */
WITH customer_with_country AS (
    SELECT c.customer_id, c.first_name, c.last_name, billing_country,
           SUM(total) AS total_spending
    FROM invoice i
    JOIN customer c ON c.customer_id = i.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, billing_country
),
country_max_spending AS (
    SELECT billing_country, MAX(total_spending) AS max_spending
    FROM customer_with_country
    GROUP BY billing_country
)
SELECT cw.billing_country, cw.total_spending, cw.first_name, cw.last_name, cw.customer_id
FROM customer_with_country cw
JOIN country_max_spending cms
    ON cw.billing_country = cms.billing_country
WHERE cw.total_spending = cms.max_spending
ORDER BY cw.billing_country;
