/* 
Question: What are the most in-demand skills for data engineers?
. Identify the top 10 in-demand skills for data engineers
· Focus on remote job postings
· Why?
   · Retrieves the top 10 skills with the highest demand in the remote job market, providing insights into the most valuable skills for data engineers seeking remote work 
*/


SELECT 
   sd.skills,
   COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
   ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
   ON sjd.skill_id = sd.skill_id
WHERE
   jpf.job_title_short = 'Data Engineer'
   AND jpf.job_work_from_home = True
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;

/* 


┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns

Insight:
- SQL (29,221 postings) and Python (28,776) are the most demanded skills, far ahead of any individual cloud platform.
- AWS (17,823) and Azure (14,143) lead cloud demand.
- Spark (12,799) and Airflow (9,996) are prominent data tools.
- Combining strong SQL/Python skills with cloud and data-processing experience is valuable for remote data engineering roles.

 */