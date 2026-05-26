-- Xom Data · Patients without a health-insurance declaration
-- Problem: https://xomdata.com/practice/easy-isnull-002
-- Solved: 2026-05-26

-- Viết SQL của bạn ở đây
select full_name
from patients
where health_insurance is null
