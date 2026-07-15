-- Sample data for hospital management

INSERT INTO departments (name) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology');

INSERT INTO doctors (name, specialization, department_id) VALUES
('Dr. Rajesh Sharma', 'Cardiologist', 1),
('Dr. Priya Mehta', 'Cardiologist', 1),
('Dr. Vikram Singh', 'Neurologist', 2),
('Dr. Anjali Verma', 'Orthopedic Surgeon', 3),
('Dr. Rohit Kapoor', 'Pediatrician', 4),
('Dr. Sneha Joshi', 'Dermatologist', 5);

INSERT INTO patients (name, dob, gender) VALUES
('Amit Kumar', '1998-05-12', 'Male'),
('Neha Sharma', '2001-11-20', 'Female'),
('Rahul Verma', '1995-07-08', 'Male'),
('Priya Singh', '1988-03-14', 'Female'),
('Karan Patel', '2000-01-25', 'Male');

INSERT INTO appointments (patient_id, doctor_id, appointment_time, status) VALUES
(1, 1, '2026-07-20 10:00:00', 'Completed'),
(2, 3, '2026-07-20 11:30:00', 'Scheduled'),
(3, 2, '2026-07-21 09:00:00', 'Completed'),
(4, 4, '2026-07-21 14:00:00', 'Cancelled'),
(5, 5, '2026-07-22 10:30:00', 'Scheduled');
