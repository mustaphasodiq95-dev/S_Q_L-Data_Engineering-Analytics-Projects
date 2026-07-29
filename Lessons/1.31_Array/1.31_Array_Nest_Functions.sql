--- Array Intro
SELECT [1, 2, 3];

--- Array of Structs
SELECT[
    {skill: 'python', type: 'programming'},
    {skill: 'sql', type: 'query_language'}
] AS skills_array_of_structs;


-- Arrays - Final Example
-- Build a flat table for co-workers to access job_titles; salary info and skills in one table

SELECT
jpf.job_id,
jpf.job_title_short,
jpf.salary_year_avg,
ARRAY_AGG(sd.skills) as skills_array
FROM job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim as sd
on sd.skill_id = sjd.skill_id
GROUP BY ALL;


CREATE OR REPLACE TEMP TABLE job_skills_array AS
SELECT
jpf.job_id,
jpf.job_title_short,
jpf.salary_year_avg,
ARRAY_AGG(sd.skills) as skills_array
FROM job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim as sd
on sd.skill_id = sjd.skill_id
GROUP BY ALL;


--- From the perspective of a Data Anlayst, analyze the median slary per skill

WITH flat_skills AS(
    SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_array) as skill
FROM 
    job_skills_array
)
SELECT 
    skill,
    median(salary_year_avg) as median_salary
FROM flat_skills
GROUP BY skill
ORDER BY median_salary DESC
LIMIT 50;

--- Array of Structs - Final Example
--- Build a flat skill & type table for co-workers to access job titles, salary info, skills and type in one table

SELECT *
FROM skills_dim;

CREATE OR REPLACE TEMP TABLE job_skills_array_struct AS
SELECT
jpf.job_id,
jpf.job_title_short,
jpf.salary_year_avg,
ARRAY_AGG(
    STRUCT_PACK(
        skill_type := sd.type,
        skill_name := sd.skills
    ) 
)AS skills_type
FROM job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim as sd
on sd.skill_id = sjd.skill_id
GROUP BY ALL
LIMIT 100;

--- from the perspective of a Data Analyst, analyze the median salary per type of skill

With flat_skills as (
    SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_type).Skill_type as skill_type,
    UNNEST(skills_type).Skill_name as skill_name
    FROM
    job_skills_array_struct
)
SELECT 
skill_type,
COALESCE(MEDIAN(salary_year_avg)) as median_salary
FROM flat_skills
GROUP BY skill_type;






















































