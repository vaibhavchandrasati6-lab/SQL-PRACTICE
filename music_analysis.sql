

-- ============================================
-- Q1: Who is the senior most employee based on job title?
-- Logic: Highest level (levels column) = senior most
-- ============================================
SELECT *
FROM employee
ORDER BY levels DESC
LIMIT 1;



-- ============================================
-- Q2: Which country has the most invoices?
-- Logic: Count invoices grouped by country
-- ============================================
SELECT 
    billing_country,
    COUNT(*) AS no_of_invoices
FROM invoice
GROUP BY billing_country
ORDER BY no_of_invoices DESC;



-- ============================================
-- Q3: What are the top 3 highest invoice totals?
-- Logic: Sort invoice totals in descending order
-- ============================================
SELECT total
FROM invoice
ORDER BY total DESC
LIMIT 3;



-- ============================================
-- Q4: Which city has the highest total revenue?
-- Logic: Sum invoice totals per city and pick highest
-- ============================================
SELECT 
    billing_city,
    SUM(total) AS total_invoice
FROM invoice
GROUP BY billing_city
ORDER BY total_invoice DESC;



-- ============================================
-- Q5: Who is the best customer (highest spender)?
-- Logic: Sum total spending per customer
-- ============================================
SELECT 
    CONCAT(c1.first_name, ' ', c1.last_name) AS customer_name,
    c1.customer_id,
    SUM(c2.total) AS total_spent
FROM customer AS c1
INNER JOIN invoice AS c2
    ON c1.customer_id = c2.customer_id
GROUP BY c1.customer_id, c1.first_name, c1.last_name
ORDER BY total_spent DESC
LIMIT 1;



-- ============================================
-- Q6: List all Rock music listeners (email starts with 'A')
-- Logic: Join multiple tables and filter by genre and email
-- ============================================
SELECT DISTINCT 
    customer.email,
    customer.first_name,
    customer.last_name,
    genre.name AS genre
FROM customer
JOIN invoice 
    ON customer.customer_id = invoice.customer_id
JOIN invoice_line 
    ON invoice_line.invoice_id = invoice.invoice_id
JOIN track 
    ON track.track_id = invoice_line.track_id
JOIN genre 
    ON track.genre_id = genre.genre_id
WHERE genre.name = 'Rock'
AND customer.email LIKE 'A%'
ORDER BY customer.email ASC;



-- ============================================
-- Q7: Top 10 artists with most Rock songs
-- Logic: Count number of tracks per artist in Rock genre
-- ============================================
SELECT 
    artist.artist_id,
    artist.name,
    COUNT(track.track_id) AS no_of_songs
FROM track
JOIN album 
    ON album.album_id = track.album_id
JOIN artist 
    ON artist.artist_id = album.artist_id
JOIN genre 
    ON genre.genre_id = track.genre_id
WHERE genre.name = 'Rock'
GROUP BY artist.artist_id, artist.name
ORDER BY no_of_songs DESC
LIMIT 10;



-- ============================================
-- Q8: Tracks longer than average song length
-- Logic: Compare each track length with average length
-- ============================================
SELECT 
    name,
    milliseconds
FROM track
WHERE milliseconds > (
    SELECT AVG(milliseconds) 
    FROM track
)
ORDER BY milliseconds DESC;








