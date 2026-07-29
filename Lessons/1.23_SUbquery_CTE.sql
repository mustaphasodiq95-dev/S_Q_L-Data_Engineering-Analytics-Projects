--- SUbquery

Select *
from (
    select *
    from job_postings_fact
    where salary_year_avg is not null
    or salary_hour_avg is not null
) as valid_salaries
LIMIT 10;

with valid_salaries as (
    select *
    from job_postings_fact
    where salary_year_avg is not null
    or salary_hour_avg is not null
)
Select *
from valid_salaries
limit 10;

-- scemerio 1 - Subquery in 'SELECT'
-- show each job's salary next to the overall market
Select job_title_short, salary_year_avg, (SELECT median(salary_year_avg)
from job_postings_fact) as market_median_salary
from job_postings_fact
Where salary_year_avg is not null
limit 10;

- - scemerio 2 - Subquery in 'FROM'
-- stage only jobs that are remote before aggregatiing to determine the remote median salary per job
Select job_title_short, median(salary_year_avg) as median_salary,
(select median(salary_year_avg) 
from job_postings_fact 
where job_work_from_home = TRUE) 
as market_remote_median_salary
from (select 
 job_title_short,
  salary_year_avg
 from job_postings_fact
 where job_work_from_home = TRUE) as clean_jobs
Group by job_title_short
limit 10;

-- Scenerio 3 - Subquery in HAVING
-- keep only jobs that have a median salary above the overall market median salary

Select job_title_short, median(salary_year_avg) as median_salary,
(
    select median(salary_year_avg) 
from job_postings_fact 
where job_work_from_home = TRUE) 
as market_remote_median_salary
from (select 
 job_title_short,
  salary_year_avg
 from job_postings_fact
 where job_work_from_home = TRUE) as clean_jobs
Group by job_title_short
HAVING MEDIAN(salary_year_avg) > 
(select median(salary_year_avg)
from job_postings_fact
WHERE Job_work_from_home = TRUE)
limit 10;

-- CTE Example
-- Compare how much (or less) remote roles pay compared to the onsite roles for each job title
-- Use a CTE to calculate the median salary by title and work arrangement, then compare those medians.

   WIth title_median as
    (Select job_title_short,
        median(salary_year_avg)::INT as median_salary,
        job_work_from_home
        from job_postings_fact
        where job_country = 'United States'
        group by job_title_short, job_work_from_home)

        select r.job_title_short, 
        r.median_salary as remote_median_salary,
        o.median_salary as onsite_median_salary,
        (r.median_salary - o.median_salary) as remote_premium
        from title_median r
        inner join titLe_median o
        on r.job_title_short = o.job_title_short
        where r.job_work_from_home = TRUE
        AND o.job_work_from_home = FALSE
        ORDER BY remote_premium DESC;

Select range(3) 

Select range(3, 10);

Select *
from range(3) as src(key);
        
   Select *
from range(2) as tgt(key);  

Select *
from range(3) as src(key)
where exists (select 1 from range(2) as tgt(key) where src.key = tgt.key);   

Select *
from range(3) as src(key)
where not exists (select 1 from range(2) as tgt(key) where src.key = tgt.key);   

Select *
from job_postings_fact
order by job_id
limit 10;

Select *
from job_postings_fact as tgt
where not exists (select 1 from skills_job_dim as src
 where tgt.job_id = src.job_id)
order by job_id
limit 10;

Select *
from job_postings_fact as tgt
where exists (select 1 from skills_job_dim as src
 where tgt.job_id = src.job_id)
order by job_id
limit 10;