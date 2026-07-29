--- Bucket Salaries
--- < 25 = 'low'
--- 25-50 = 'Medium'
-- > 50 = 'High'

SELECT 
job_title_short,
salary_hour_avg,
CASE
when salary_hour_avg < 25 THEN 'low'
when salary_hour_avg < 50 THEN 'Medium'
ELSE 'High'
end as salary_category
from job_postings_fact
where salary_hour_avg is not null
limit 10;

--- Handling Missing Data (Nulls)
--- Filter NULL Salary values

SELECT 
job_title_short,
salary_hour_avg,
CASE
when salary_hour_avg is null THEN 'Missing'
when salary_hour_avg < 25 THEN 'low'
when salary_hour_avg < 50 THEN 'Medium'
ELSE 'High'
end as salary_category
from job_postings_fact
limit 10;


--- Categorizing Categorical Values
--- Classify the 'job title' column values as:
-- 'data Analyst'
-- 'data Engineer'
-- 'data Scientist'

Select 
job_title,
CASE
when job_title LIKE '%Data%' AND job_title LIKE '%Analyst%' THEN 'data Analyst'
when job_title LIKE '%Data%' AND job_title LIKE '%Engineer%' THEN 'data Engineer'
when job_title LIKE '%Data%' AND job_title LIKE '%Scientist%' THEN 'data Scientist'
ELSE 'Other'
End as job_title_category,
job_title_short
From job_postings_fact
order by random()
limit 20;

--- Conditional Aggregation
--- Calculate Median Salaries for Different Buckets
---< $100k
-- >= $100k

select 
job_title_short,
count(*) as total_postings,
median(
    CASE
    when salary_year_avg < 100000 THEN salary_year_avg
    End
) as median_low_salary,
median(
    CASE 
    WHEN salary_year_avg >= 100_000 THEN salary_year_avg
    END
) as median_high_salary
from job_postings_fact
where salary_year_avg IS NOT NULL
GROUP BY job_title_short;


--- Final Example: Conditional Calculations
--- Compute a standardize_salary using yearly salary and adjusted hourly salary (e.g 2080 hours/year)
--- Categorize salries into tiers of;
--- <75k 'Low'
--- 75k-150k 'Medium'
--- >= 150k 'High'

with salaries as(
Select 
job_title_short,
salary_hour_avg,
salary_year_avg,
CASE
when salary_year_avg is not null then salary_year_avg
when salary_hour_avg is not null then salary_hour_avg*2000
end as standardized_salary
from
job_postings_fact
)

Select *,
CASE
WHEN standardized_salary is  null then 'Missing'
when standardized_salary < 75_000 then 'Low'
when standardized_salary < 150_000 then 'Medium'
ELSE 'High'
END AS salary_bucket
FROM salaries
order by standardized_salary desc
limit 10;


