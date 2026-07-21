-- Xom Data · Classify student academic performance
-- Problem: https://xomdata.com/practice/medium-case-124
-- Solved: 2026-07-21

WITH avg_score AS(
SELECT 
    s.full_name,
    s.student_code,
    ROUND(AVG(c.final_score),2) avg_score
FROM students s
JOIN scores c on s.id=c.student_id
GROUP BY
    s.id, s.full_name, s.student_code
)
SELECT
    full_name,
    student_code,
    avg_score,
    CASE
        WHEN avg_score >= 9 THEN 'Excellent'
        WHEN avg_score >= 8 THEN 'Good'
        WHEN avg_score >= 7 THEN 'Fair'
        WHEN avg_score >= 5 THEN 'Average'
        ELSE 'Poor'
    END grade,
    DENSE_RANK() OVER (
        ORDER BY avg_score DESC
    ) AS class_rank
FROM avg_score
ORDER BY avg_score DESC, student_code ASC
LIMIT 20;
