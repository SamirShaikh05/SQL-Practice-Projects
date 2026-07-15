-- Average marks per class
SELECT
    c.name AS class_name,
    AVG(g.marks) AS average_marks
FROM grades g
JOIN students s ON s.id = g.student_id
JOIN classes c ON c.id = s.class_id
GROUP BY c.id, c.name
ORDER BY c.id;

-- Top performing students per subject
SELECT subject, student_name, marks
FROM (
    SELECT
        sub.name AS subject,
        s.name AS student_name,
        g.marks,
        RANK() OVER (
            PARTITION BY g.subject_id
            ORDER BY g.marks DESC
        ) AS rnk
    FROM grades g
    JOIN students s ON s.id = g.student_id
    JOIN subjects sub ON sub.id = g.subject_id
) t
WHERE rnk = 1;

-- Students per class
SELECT
    c.name AS class_name,
    COUNT(s.id) AS total_students
FROM students s
JOIN classes c ON c.id = s.class_id
GROUP BY c.id, c.name
ORDER BY c.id;

-- Good vs bad score count per subject
SELECT
    sub.name AS subject_name,
    COUNT(*) FILTER (WHERE g.marks >= 80) AS good_score_count,
    COUNT(*) FILTER (WHERE g.marks < 80) AS bad_score_count
FROM grades g
JOIN subjects sub ON sub.id = g.subject_id
GROUP BY sub.id, sub.name;
