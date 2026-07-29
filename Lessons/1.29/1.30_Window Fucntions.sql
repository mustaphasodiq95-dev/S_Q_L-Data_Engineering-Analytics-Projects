--- PARTIRION BY -- find hourly salary
SELECT 
job_id,
job_title_short,
company_id,
salary_hour_avg,
AVG(salary_hour_avg) over (
    PARTITION BY job_title_short, company_id
)
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY 
RANDOM()
LIMIT 10;

--- ORDER BY - Ranking Hourly salary
SELECT 
job_id,
job_title_short,
salary_hour_avg,
RANK() OVER (
    ORDER BY salary_hour_avg DESC
) as rank_hourly_salary
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY 
salary_hour_avg DESC
LIMIT 10;

--- PARTITION BY & ORDER BY -- Running Average Hourly salary
SELECT 
job_posted_date,
job_title_short,
salary_hour_avg,
AVG(salary_hour_avg) over (
    PARTITION BY job_title_short
    ORDER BY job_posted_date
) as running_avg_hourly_by_title
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY 
job_title_short,
job_posted_date
LIMIT 10;


--- PARTITION BY & ORDER BY --Ranking by job_title_short
SELECT
job_id,
job_title_short,
salary_hour_avg,
RANK() OVER (
    PARTITION BY job_title_short
    ORDER BY salary_hour_avg DESC
) as rank_hourly_salary
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY 
job_title_short,
salary_hour_avg DESC
LIMIT 10;

--- Ranking Functions -- RANK() vs DENSE_RANK
SELECT 
job_id,
job_title_short,
salary_hour_avg,
DENSE_RANK() OVER (
    ORDER BY salary_hour_avg DESC
) as rank_hourly_salary
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY 
salary_hour_avg DESC
LIMIT 10;

-- ROW_NUMBER() - Providing a new job_id
SELECT *, ROW_NUMBER() OVER (
    ORDER BY job_posted_date
)
FROM
job_postings_fact
ORDER BY 
job_posted_date
LIMIT 20;

-- lag and lead
select 
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LAG (salary_year_avg) OVER (
        PARTITION BY company_id
        order by job_posted_date
    ) as previous_posting_salary, 
    salary_year_avg - LAG(salary_year_avg) OVER(PARTITION BY company_id
        order by job_posted_date
    ) as salary_change
    FROM 
        job_postings_fact
    WHERE salary_year_avg IS NOT NULL
    ORDER BY company_id, job_posted_date
    LIMIT 40;