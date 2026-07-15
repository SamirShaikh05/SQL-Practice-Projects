-- Top rated books
SELECT
    b.title,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM reviews r
JOIN books b ON b.id = r.book_id
GROUP BY b.id, b.title
ORDER BY average_rating DESC;

-- Total sales per author
SELECT
    a.name AS author,
    SUM(s.quantity * b.price) AS total_sales
FROM sales s
JOIN books b ON b.id = s.book_id
JOIN authors a ON a.id = b.author_id
GROUP BY a.id, a.name
ORDER BY total_sales DESC;

-- Books with no stock
SELECT id, title
FROM books
WHERE stock = 0;

-- Top customers by total spending
SELECT
    c.name,
    SUM(s.quantity * b.price) AS total_spent
FROM sales s
JOIN customers c ON c.id = s.customer_id
JOIN books b ON b.id = s.book_id
GROUP BY c.id, c.name
ORDER BY total_spent DESC;
