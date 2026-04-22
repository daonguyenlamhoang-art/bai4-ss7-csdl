-- để code sống sót ta vá mệnh đề WHERE course_id IS NOT NULL
SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);