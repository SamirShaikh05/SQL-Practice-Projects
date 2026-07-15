-- Sample data for book store

INSERT INTO authors (name, country) VALUES
('James Clear', 'United States'),
('Robert C. Martin', 'United States'),
('J.K. Rowling', 'United Kingdom'),
('Yuval Noah Harari', 'Israel'),
('George Orwell', 'United Kingdom');

INSERT INTO books (title, author_id, price, stock) VALUES
('Atomic Habits', 1, 599.00, 30),
('Clean Code', 2, 899.00, 20),
('Harry Potter and the Philosopher''s Stone', 3, 699.00, 50),
('Sapiens', 4, 799.00, 25),
('1984', 5, 499.00, 40);

INSERT INTO reviews (book_id, rating, comment) VALUES
(1, 5, 'Life-changing book.'),
(2, 5, 'Excellent programming practices.'),
(3, 5, 'Magical and entertaining.'),
(4, 4, 'Very informative.'),
(5, 5, 'A timeless classic.');

INSERT INTO customers (name, email) VALUES
('Amit Kumar', 'amit@gmail.com'),
('Neha Sharma', 'neha@gmail.com'),
('Rahul Verma', 'rahul@gmail.com');

INSERT INTO sales (customer_id, book_id, sale_time, quantity) VALUES
(1, 1, '2026-07-01 10:15:00', 1),
(2, 2, '2026-07-02 12:30:00', 1),
(3, 3, '2026-07-03 09:45:00', 2),
(1, 4, '2026-07-04 14:10:00', 1),
(2, 5, '2026-07-05 11:20:00', 3);
