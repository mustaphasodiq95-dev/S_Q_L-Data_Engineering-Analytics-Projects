Use data_jobs;
drop database if exists jobs_mart;
CREATE DATABASE if not exists jobs_mart;
show databases;


--- exists and if not exists is used to prevent errors when running automations..
--it kind of already gives a condition that makes it still run regardless without throwing error
Select *
from information_schema.schemata;

CREATE SCHEMA jobs_mart.staging;
SELECT schema_name
FROM information_schema.schemata
WHERE catalog_name = 'jobs_mart';
SHOW SCHEMAS;

USE jobs_mart;
drop schema if exists staging;

CREATE SCHEMA if not exists staging;


DROP table if exists preferred_roles;

create table if not exists staging.preferred_roles (
    role_id Integer PRIMARY KEY,
    role_name Varchar
);

select * 
from information_schema.tables
where table_catalog = 'jobs_mart';

SELECT table_name
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

SHOW SCHEMAS;

--- if you wnat to run this script..lets say ypu want to run the command heere..you can just use .read lessons?1.21/1.21_DDL_DML (relative path of this file)

--- .read Lessons/1.21_DDL_DML_Pt1.sql

INSERT INTO staging.preferred_roles (role_id, role_name)
VALUES
(1, 'Data Engineer'),
(2, 'Senior Data Engineer'),
(3, 'Software Engineer');

Select *
from staging.preferred_roles;

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

UPDATE staging.preferred_roles
SET preferred_role = TRUE
WHERE role_id = 1 or role_id = 2;

UPDATE staging.preferred_roles
SET preferred_role = FALSE
WHERE role_id = 3;

ALTER TABLE staging.preferred_roles
RENAME to priority_roles;

Select *
from staging.priority_roles;

---mkindly note the diff between preferred roles (table) and preferred role(column)

ALTER TABLE staging.priority_roles
RENAME COLUMN preferred_role to priority_lvl;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;

UPDATE staging.priority_roles
SET priority_lvl = 3
WHERE role_id = 3;


Select *
from staging.priority_roles;