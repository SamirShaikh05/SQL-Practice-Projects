-- Sample data for school management

INSERT INTO classes (name) VALUES
('Class 8'),
('Class 9'),
('Class 10'),
('Class 11'),
('Class 12');

INSERT INTO subjects (name) VALUES
('Mathematics'),
('Science'),
('English'),
('Computer Science'),
('History'),
('Geography');

INSERT INTO teachers (name, subject_id) VALUES
('Mr. Rajesh Sharma', 1),
('Ms. Priya Verma', 2),
('Mrs. Anita Singh', 3),
('Mr. Rohit Kapoor', 4),
('Mrs. Kavita Mehta', 5),
('Mr. Vikram Das', 6);

INSERT INTO students (name, class_id, dob) VALUES
('Amit Kumar', 3, '2009-05-12'),
('Neha Sharma', 3, '2009-09-18'),
('Rahul Verma', 2, '2010-01-22'),
('Priya Singh', 4, '2008-11-15'),
('Arjun Patel', 5, '2007-07-10');

INSERT INTO grades (student_id, subject_id, marks) VALUES
(1, 1, 91.50),
(1, 2, 88.00),
(1, 3, 93.00),
(2, 1, 84.00),
(2, 2, 90.50),
(2, 3, 89.00),
(3, 1, 76.00),
(3, 2, 81.50),
(3, 3, 79.00),
(4, 1, 95.00),
(4, 2, 97.50),
(4, 3, 92.00),
(5, 1, 68.00),
(5, 2, 72.50),
(5, 3, 75.00);
