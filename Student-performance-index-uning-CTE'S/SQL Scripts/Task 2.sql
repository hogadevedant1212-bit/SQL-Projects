-- CTE 0
WITH join_table AS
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
),-- SELECT* FROM join_table;

-- CTE 1
/*Calculate the subject count and 
total marks of each student.*/
count_and_total_marks AS
(
SELECT
	student_id,
    name,
    class,
    COUNT(subject) appeared_subject,
    SUM(marks) total_marks
FROM join_table
GROUP BY student_id,name,class
),-- SELECT* FROM count_and_total_marks;
-- CTE 2
-- Students with at least 5 subjects
at_least_five_sub AS
(
SELECT*
FROM count_and_total_marks
WHERE appeared_subject>=5
),-- SELECT* FROM at_least_five_sub;

-- CTE 3
-- Rank students within each class based on total marks.
ranking_in_each_class AS
(
SELECT*,
	DENSE_RANK() OVER(PARTITION BY class 
					  ORDER BY total_marks DESC) 
                      AS ranking_in_class
FROM at_least_five_sub
)-- SELECT* FROM ranking_in_each_class;

-- Final output
-- Find the top 2 students of each class.
SELECT*
FROM ranking_in_each_class
WHERE ranking_in_class IN (1,2)
















