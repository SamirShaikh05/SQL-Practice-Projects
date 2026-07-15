-- List all appointments with patient and doctor names
SELECT
    a.id,
    p.name AS patient_name,
    d.name AS doctor_name,
    a.appointment_time,
    a.status
FROM appointments a
JOIN patients p ON p.id = a.patient_id
JOIN doctors d ON d.id = a.doctor_id
ORDER BY a.appointment_time;

-- Count appointments per department
SELECT
    dep.name AS department_name,
    COUNT(a.id) AS total_appointments
FROM appointments a
JOIN doctors doc ON doc.id = a.doctor_id
JOIN departments dep ON dep.id = doc.department_id
GROUP BY dep.id, dep.name
ORDER BY total_appointments DESC;

-- Upcoming appointments for a specific doctor
SELECT
    a.id,
    p.name AS patient_name,
    a.appointment_time
FROM appointments a
JOIN patients p ON p.id = a.patient_id
WHERE a.doctor_id = 3
  AND a.appointment_time > CURRENT_TIMESTAMP
ORDER BY a.appointment_time;

-- Gender breakdown of patients
SELECT gender, COUNT(*) AS patient_count
FROM patients
GROUP BY gender;

-- Cancelled appointments by month
SELECT
    TO_CHAR(appointment_time, 'YYYY-MM') AS month,
    COUNT(*) AS cancelled_count
FROM appointments
WHERE status = 'Cancelled'
GROUP BY TO_CHAR(appointment_time, 'YYYY-MM')
ORDER BY month;
