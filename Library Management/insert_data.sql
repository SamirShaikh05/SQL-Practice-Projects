-- Sample data for library management

INSERT INTO authors (name, country) VALUES
('J.K. Rowling', 'United Kingdom'),
('George Orwell', 'United Kingdom'),
('Paulo Coelho', 'Brazil');

INSERT INTO books (title, author_id, published_year, available_copies) VALUES
('Harry Potter and the Philosopher\'s Stone', 1, 1997, 3),
('1984', 2, 1949, 2),
('The Alchemist', 3, 1988, 4);

INSERT INTO members (name, email, membership_status) VALUES
('Amit Kumar', 'amit@example.com', 'Active'),
('Neha Sharma', 'neha@example.com', 'Active'),
('Rahul Verma', 'rahul@example.com', 'Inactive');

INSERT INTO borrow_records (member_id, book_id, borrow_date, return_date, status) VALUES
(1, 1, '2026-07-01', '2026-07-10', 'Returned'),
(2, 2, '2026-07-03', NULL, 'Borrowed'),
(1, 3, '2026-07-05', NULL, 'Borrowed');
