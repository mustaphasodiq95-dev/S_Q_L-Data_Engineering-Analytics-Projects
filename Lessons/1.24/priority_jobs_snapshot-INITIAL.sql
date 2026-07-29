CREATE OR REPLACE TABLE main.priority_jobs_snapshot(
    job_id INT PRIMARY KEY,
    job_title_short VARCHAR,
    company_name VARCHAR,
    job_posted_date TIMESTAMP,
    Salary_year_avg DOUBLE,
    priority_lvl INT,
    updated_at TIMESTAMP
);

INSERT INTO main.priority_jobs_snapshot (
    job_id, 
    job_title_short,
    company_name,
    job_posted_date,
    Salary_year_avg,
    priority_lvl,
    updated_at
)

SELECT
jpf.job_id,
jpf.job_title_short,
cd.name AS company_name,
jpf.job_posted_date,
jpf.salary_year_avg,
r.priority_lvl,
CURRENT_TIMESTAMP
FROM
data_jobs.job_postings_fact jpf
left join data_jobs.company_dim cd
on jpf.company_id = cd.company_id
inner join staging.priority_roles r
on jpf.job_title_short = r.role_name;

SELECT
job_title_short,
COUNT(*) AS job_count,
min(priority_lvl) as priority_lvl,
min(updated_at) as updated_at
FROM main.priority_jobs_snapshot
GROUP BY job_title_short
order by job_count DESC;

--- .read Lessons/1.24/priority_jobs_snapshot-INITIAL.sql