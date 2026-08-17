-- Xom Data · Basic-plan subscribers
-- Problem: https://xomdata.com/practice/easy-like-001
-- Solved: 2026-08-17

-- Viết SQL của bạn ở đây
select 
    phone_number,
    full_name,
    plans 
from subscribers
where plans LIKE '%basic%' COLLATE NOCASE
order by full_name asc
