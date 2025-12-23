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
),

-- CTE 1
-- Student Total Marks
student_total_marks AS
(
SELECT
	student_id,
    name,
    class,
    SUM(marks) AS each_student_marks
FROM join_table
GROUP BY student_id,name,class
),-- SELECT* FROM student_total_marks;

-- CTE 2
-- Class Average Marks
class_avg_marks AS
(
SELECT
	class,
    ROUND(AVG(each_student_marks),2) AS avg_marks
FROM student_total_marks
GROUP BY class
),-- SELECT* FROM class_avg_marks;

-- CTE 3
-- Students Above Class Average
student_above_avg AS
(
SELECT 
	stm.student_id,
    stm.name,
    stm.class,
    stm.each_student_marks,
    cam.avg_marks
FROM student_total_marks stm
JOIN class_avg_marks cam
ON stm.class=cam.class
WHERE stm.each_student_marks>cam.avg_marks
),-- SELECT* FROM student_above_avg;

-- CTE 4
-- Ranking in each class
ranking_each_class AS
(
SELECT*,
	DENSE_RANK() OVER(PARTITION BY class
					  ORDER BY each_student_marks DESC)
                      AS ranking_in_class
FROM student_above_avg
)

SELECT* 
FROM ranking_each_class
WHERE ranking_in_class=1
ORDER BY each_student_marks DESC;

