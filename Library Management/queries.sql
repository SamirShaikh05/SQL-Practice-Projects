-- Currently borrowed books
SELECT
    m.name AS member_name,
    b.title AS book_title,
    br.borrow_date
FROM borrow_records br
JOIN members m ON m.id = br.member_id
JOIN books b ON b.id = br.book_id
WHERE br.status = 'Borrowed';

-- Books with available copies
SELECT
    title,
    available_copies
FROM books
WHERE available_copies > 0
ORDER BY available_copies DESC;

-- Members with active borrowings
SELECT
    m.name,
    COUNT(br.id) AS active_borrows
FROM members m
JOIN borrow_records br ON br.member_id = m.id
WHERE br.status = 'Borrowed'
GROUP BY m.id, m.name;

-- Popular books by borrow count
SELECT
    b.title,
    COUNT(br.id) AS borrow_count
FROM borrow_records br
JOIN books b ON b.id = br.book_id
GROUP BY b.id, b.title
ORDER BY borrow_count DESC;
