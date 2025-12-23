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
),-- SELECT* FROM join_table

-- CTE 1
/*Calculate the highest marks scored by 
each student in each subject.*/
max_mark_each_stud_class AS
(
SELECT
	student_id,
    name,
    class,
    subject,
    MAX(marks) max_marks
FROM join_table
GROUP BY student_id,name,class,subject
),-- SELECT* FROM max_mark_each_stud_class;

-- CTE 2
-- Calculate the overall highest mark in each class.
max_marks_each_class AS
(
SELECT
	class,
    max(max_marks) higest_marks_overall
FROM max_mark_each_stud_class
GROUP BY class
),-- SELECT* FROM max_marks_each_class

-- CTE 3
/*Select the students who have scored 
the highest mark in their respective 
class.*/
overall_max_stud AS
(
SELECT
	mmesc.student_id,
    mmesc.name,
    mmesc.class,
    mmesc.subject,
    mmec.higest_marks_overall
FROM max_marks_each_class mmec
JOIN max_mark_each_stud_class mmesc
ON mmec.class=mmesc.class AND 
mmesc.max_marks=mmec.higest_marks_overall
)

SELECT*
FROM overall_max_stud
ORDER BY student_id


