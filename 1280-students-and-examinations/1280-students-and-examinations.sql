SELECT s1.student_id,s1.student_name,s2.subject_name,COUNT(e.student_id) as attended_exams
FROM Students as s1
CROSS JOIN 
Subjects as s2
LEFT JOIN 
Examinations as e
ON s1.student_id=e.student_id AND
s2.subject_name=e.subject_name

GROUP BY s1.student_id,s1.student_name,s2.subject_name
ORDER BY s1.student_id,s2.subject_name