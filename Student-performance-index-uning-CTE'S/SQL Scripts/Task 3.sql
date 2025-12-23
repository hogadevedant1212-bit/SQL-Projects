WITH table_join AS
(
SELECT
	s.student_id,
    s.name,
    s.class,
    m.subject,
    m.marks
FROM students s
JOIN marks m
ON s.student_id=m.student_id
),-- SELECT* FROM table_join;

-- CTE 1
/*Calculate the average marks 
per subject for each student*/
avg_marks_student AS
(
SELECT
	student_id,
    name,
    class,
    AVG(marks) avg_marks_per_stud
FROM table_join
GROUP BY student_id,name,class
),-- SELECT* FROM avg_marks_student;

-- CTE 2
/*Select only those students whose 
average marks are greater than the 
class average marks.*/
greater_than_class_avg AS
(
SELECT
	ams.name,
    ams.class,
	ams.avg_marks_per_stud
FROM 
	(
	SELECT
		class,
		ROUND(AVG(avg_marks_per_stud),2) class_avg
	FROM avg_marks_student
	GROUP BY class
	)AS t
JOIN avg_marks_student ams
ON ams.class=t.class
WHERE avg_marks_per_stud > class_avg
),-- SELECT* FROM greater_than_class_avg;

-- CTE 3
-- Find the maximum average marks in each class.
max_avg_marks_each_class AS
(
SELECT
	class,
    MAX(avg_marks_per_stud) max_avg_marks
FROM greater_than_class_avg
GROUP BY class
)-- SELECT* FROM max_avg_marks_each_class;

-- Final Output
SELECT
	ams.student_id,
    ams.name,
    ams.class,
    mamec.max_avg_marks
FROM avg_marks_student ams
JOIN max_avg_marks_each_class mamec
ON ams.class=mamec.class
WHERE ams.avg_marks_per_stud=mamec.max_avg_marks












