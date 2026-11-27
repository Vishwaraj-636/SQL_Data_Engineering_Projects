/* SELECT
   jpf.job_id,
   jpf.job_title_short,
   cd.company_id,
   cd.NAME AS company_name,
   jpf.job_location
FROM
   job_postings_fact as jpf
full outer join company_dim as cd
   ON cd.company_id =jpf.company_id
LIMIT 10; */

/* select * from skills_dim limit 10;
 */

 
/* SELECT 
   jpf.job_id,
   jpf.job_title_short,
   sjd.skill_id,
   sd.skills
FROM 
   job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
   ON sjd.job_id = jpf.job_id
LEFT JOIN skills_dim as sd
   ON sd.skill_id = sjd.skill_id
LIMIT 10; */

SELECT 
   jpf.job_id,
   jpf.job_title_short,
   sjd.skill_id,
   sd.skills
FROM 
   job_postings_fact as jpf
FULL JOIN skills_job_dim as sjd
   ON sjd.job_id = jpf.job_id
FULL JOIN skills_dim as sd
   ON sd.skill_id = sjd.skill_id
LIMIT 10;