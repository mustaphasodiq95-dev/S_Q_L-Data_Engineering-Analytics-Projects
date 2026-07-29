SELECT LENGHT('SQL');

WITH title_lower as (
select 
job_title,
LOWER(TRIM(job_title)) as job_title_clean
FROM job_postings_fact
)

SELECT
    job_title,
    CASE
    WHEN job_title_clean LIKE '%data'
    AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
    WHEN job_title_clean LIKE '%data%'
    AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
    WHEN job_title_clean LIKE '%data%'
    AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
    ELSE 'Other'
    END AS job_title_category
FROM title_lower
ORDER BY RANDOM()
limit 30;

SELECT 
    salary_year_avg,
    salary_hour_avg
FROM
    job_postings_fact
    WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg
    LIMIT 10;


SELECT 
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2000)
FROM
    job_postings_fact
    WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
    LIMIT 10;

WITH salaries AS(
    SELECT 
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    CASE
    WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
    WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg * 2000
    ELSE NULL
    END AS standardized_salary
    FROM job_postings_fact
)

SELECT 
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    standardized_salary,
    CASE
    WHEN standardized_salary IS NOT NULL THEN 'Missing'
    WHEN standardized_salary < 75000 THEN 'Low'
    WHEN standardized_salary < 150000 THEN 'Mid'
    ELSE 'High'
    END AS Salary_bucket
FROM salaries
ORDER BY standardized_salary DESC;

--- you can usethis instaed

SELECT 
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
   COALESCE(salary_year_avg, salary_hour_avg * 2000) as standardized_salary,
    CASE(
    WHEN COALESCE(salary_year_avg, salary_hour_avg * 2000) IS NULL THEN 'Missing'
    WHEN COALESCE(salary_year_avg, salary_hour_avg * 2000) < 75000 THEN 'Low'
    WHEN COALESCE(salary_year_avg, salary_hour_avg * 2000)< 150000 THEN 'Mid'
    ELSE 'High')
    END AS Salary_bucket
FROM job_postings_fact
ORDER BY standardized_salary DESC;
