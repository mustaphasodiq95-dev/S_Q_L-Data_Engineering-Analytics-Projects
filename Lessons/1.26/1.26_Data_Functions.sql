Select job_posted_date,
job_posted_date::DATE as date,
job_posted_date::TIME as time,
job_posted_date::TIMESTAMP as timestamp,
job_posted_date::TIMESTAMPTZ as timestamptz
from job_postings_fact
limit 10;

SELECT
job_posted_date,
EXTRACT(YEAR FROM job_posted_date) AS job_posted_year,
EXTRACT(MONTH FROM job_posted_date) AS job_posted_month,
EXTRACT(DAY FROM job_posted_date) AS job_posted_day,
from job_postings_fact
limit 10;

SELECT
EXTRACT(YEAR FROM job_posted_date) AS job_posted_year,
EXTRACT(MONTH FROM job_posted_date) AS job_posted_month,
COUNT(job_id) as job_count
from job_postings_fact
where job_title_short = 'Data Engineer'
GROUP BY 
EXTRACT(YEAR FROM job_posted_date),
EXTRACT(MONTH FROM job_posted_date)
ORDER BY 
job_posted_year,
job_posted_month;

SELECT
job_posted_date,
DATE_TRUNC('month', job_posted_date) AS job_posted_month
FROM job_postings_fact
ORDER BY RANDOM()
limit 10;

select 
job_posted_date,
date_trunc('year', job_posted_date) as truncated_year,
date_trunc('quarter', job_posted_date) as truncated_quarter,
date_trunc('month', job_posted_date) as truncated_month,
date_trunc('week', job_posted_date) as truncated_week,
date_trunc('day', job_posted_date) as truncated_day,
date_trunc('hour', job_posted_date) as truncated_hour
from job_postings_fact
order by RANDOM()
LIMIT 10;

SELECT
DATE_TRUNC('month', job_posted_date) as job_posted_month,
COUNT(job_id) as job_count
from job_postings_fact
where job_title_short = 'Data Engineer'
AND DATE_TRUC('year', job_posted_year) = '2024-01-01'
--- its best to use extract for better readability (both ways work)
--- EXTRACT(YEAR FRON job_posted_date) = 2024
GROUP BY 
DATE_TRUNC('month', job_posted_date)
ORDER BY 
job_posted_month;


--- if you want to convert to a particulr timezone

SELECT
'2026-01-01 00:00:00+00'::TIMESTAMPTZ AT TIME ZONE 'CST';

SELECT 
job_posted_date
from job_postings_fact
limit 10;

--- convert from UTC to EST
select
job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
FROM job_postings_fact
LIMIT 10;

--- lets say you want to figure the time in which works are posted ina particular location

SELECT 
EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST') as job_posted_hour,
COUNT(job_id)
FROM job_postings_fact
WHERE job_location LIKE 'New York, NY'
GROUP BY 
EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST')
ORDER BY
job_posted_hour;








