USE memory;
-- CREATE/DROP DATABASE jobs_mart--
DROP DATABASE jobs_mart;

CREATE DATABASE jobs_mart;

SHOW DATABASES;


SELECT * FROM information_schema.schemata;


--CREATE/DROP SCHEMA jobs_mart--
USE jobs_mart;

CREATE SCHEMA IF NOT EXISTS staging;

DROP SCHEMA IF EXISTS staging; 

--CREATE, INSERT, SELECT, UPDATE, ALTER, DROP TABLES--
--CREATE--
CREATE TABLE staging.preferred_role(
   role_id INTEGER PRIMARY KEY,
   role_name VARCHAR
);

--INSERT--
INSERT INTO staging.preferred_role(role_id, role_name) 
VALUES 
   (1, 'Data Analyst'),
   (2, 'Data Engineer')
;

INSERT INTO staging.preferred_role(role_id, role_name) 
VALUES 
   (3, 'Data Scientist'),
   (4, 'Machine Learning Engineer')
; 

--ALTER--
ALTER TABLE staging.preferred_role
ADD COLUMN preferred BOOLEAN;

ALTER TABLE staging.preferred_role
DROP COLUMN preferred;

--UPDATE--
UPDATE staging.preferred_role
SET preferred = FALSE
WHERE role_id = 3 OR role_id = 4;

Update staging.preferred_role
SET preferred = TRUE
WHERE role_id = 1 OR role_id = 2;

ALTER TABLE staging.preferred_role
RENAME COLUMN is_preferred TO priority;

ALTER TABLE staging.preferred_role
ALTER COLUMN is_preferred TYPE INTEGER;

select * from staging.preferred_role;
