-- table of 5
WITH RECURSIVE cte_name AS
(
    SELECT
        1 AS k,
        5 AS "table"
    UNION ALL
    SELECT
        k+1,
        (k+1)*5
    FROM cte_name
    WHERE k<10
)
SELECT*
FROM cte_name;


-- Power of 8 using recursive cte
WITH RECURSIVE cte_name AS
(
SELECT
	8 as k,
	0 AS n,
    1 AS exp
UNION ALL
SELECT
	k,
    n+1,
    exp*k
FROM cte_name
WHERE n<k
)

SELECT*
FROM cte_name;


-- Fibonacci using recursive CTE
WITH RECURSIVE cte_name AS
(
SELECT
    0 AS n,
    1 AS series
UNION ALL
SELECT
	series,
    series+n
FROM cte_name
WHERE n<10
)

SELECT*
FROM cte_name

