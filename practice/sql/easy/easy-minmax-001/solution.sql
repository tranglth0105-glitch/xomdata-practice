-- Xom Data · Highest and lowest score in the cohort
-- Problem: https://xomdata.com/practice/easy-minmax-001
-- Solved: 2026-08-17

SELECT 
    max(avg_score) max_score,
    min(avg_score) min_score
FROM students
