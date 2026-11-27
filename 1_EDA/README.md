# Exploratory Data Analysis with SQL: Job Market Analytics

An analysis of remote data-engineering job postings using DuckDB and SQL. Three queries examine skill demand, median salary, and a combined salary-demand score.
![EDA project overview](./1_1_Project1_EDA.png)

## Executive summary

- **Scope:** Three analyses of remote Data Engineer postings.
- **Data model:** Joins a job-postings fact table to skill mappings and a skill dimension.
- **Methods:** Multi-table joins, aggregation, filtering, median salary, and logarithmic scoring.
- **Findings:** SQL and Python lead in demand; Rust leads the salary results; Terraform ranks highest on the combined score.

Start with these queries:

1. [`01_top_demanded_skill.sql`](./01_top_demanded_skill.sql) — top 10 skills by demand.
2. [`2_top_paying_skills.sql`](./2_top_paying_skills.sql) — top 25 skills by median salary.
3. [`03_optimal_skills.sql`](./03_optimal_skills.sql) — top 25 skills by combined salary-demand score.

## Problem and data model

The analyses answer three questions:

- **Demand:** Which skills appear most often in remote data-engineering postings?
- **Compensation:** Which skills have the highest median annual salary?
- **Trade-off:** Which skills combine salary with demand?

The underlying warehouse uses a fact-and-dimension model. These queries use:

![Data warehouse schema showing job postings, companies, and the skills bridge](./1_2_Data_Warehouse.png)

- **Fact table:** `job_postings_fact` — job title, work-from-home status, salary, and posting identifiers.
- **Bridge table:** `skills_job_dim` — maps postings to skills in a many-to-many relationship.
- **Dimension table:** `skills_dim` — skill names.

All three queries filter for `job_title_short = 'Data Engineer'` and `job_work_from_home = TRUE`. The salary analyses use `salary_year_avg`; the optimal-skills query excludes rows without a reported salary.

## Technology

- **Query engine:** DuckDB
- **Language:** SQL
- **Data model:** Fact table, bridge table, and dimension table
- **Development:** VS Code and the DuckDB CLI

## Repository structure

```text
1_EDA/
├── 01_top_demanded_skill.sql
├── 2_top_paying_skills.sql
├── 03_optimal_skills.sql
├── 1_1_Project1_EDA.png
├── 1_2_Data_Warehouse.png
├── data_engineering_skill_demand.png
├── skill_salary_vs_demand.png
├── optimal_skill_score.png
└── README.MD
```

Run the SQL files in DuckDB with the three required tables available in the connected database.

## Analysis and visualizations

### 1. Most demanded skills

[`01_top_demanded_skill.sql`](./01_top_demanded_skill.sql) counts job-to-skill associations and returns the ten most frequent skills.

![Bar chart of the ten most demanded data engineering skills](./data_engineering_skill_demand.png)

**Insight:** SQL (29,221 postings) and Python (28,776) lead demand. AWS and Azure are the most frequently listed cloud platforms, while Spark and Airflow are prominent data tools. Skills can overlap within a posting, so these counts do not represent unique jobs.

### 2. Highest-paying skills

[`2_top_paying_skills.sql`](./2_top_paying_skills.sql) ranks skills by median annual salary and includes a demand count. It returns skills appearing in more than 100 postings; the median is calculated from available salary values.

![Scatter plot of median salary versus job demand for the highest-paying skills](./skill_salary_vs_demand.png)

Demand is on a logarithmic x-axis, median annual salary is on the y-axis, and larger markers indicate more postings.

**Insight:** Rust has the highest median salary ($210,000) but appears in 232 postings. Terraform has a lower median ($184,000) and appears in substantially more postings. Airflow is a high-demand skill with a lower median salary ($150,000). The query's demand count includes matching postings regardless of whether salary is reported.

### 3. Skills balancing salary and demand

[`03_optimal_skills.sql`](./03_optimal_skills.sql) ranks skills using this score:

`median_salary * ln(demand_count) / 1,000,000`

It requires a reported annual salary and more than 100 matching postings, so its counts are not directly comparable to the demand counts in the other queries.

![Bar chart of the top 25 skills ranked by the combined salary-demand score](./optimal_skill_score.png)

**Insight:** Terraform leads the combined ranking (0.97). Python (0.95), AWS (0.91), and SQL (0.91) pair high demand with competitive median salaries. Airflow and Spark also rank strongly, reflecting a useful balance of compensation and prevalence.

## SQL skills demonstrated

- **Joins:** `INNER JOIN` across job postings, skill mappings, and skills.
- **Aggregations:** `COUNT`, `MEDIAN`, and `ROUND`.
- **Filtering:** `WHERE` clauses for job title, remote status, and salary availability.
- **Grouping and ranking:** `GROUP BY`, `HAVING`, `ORDER BY`, and `LIMIT`.
- **Calculated metric:** `LN` to combine demand and median salary in the optimal-skills score.
- **NULL handling:** Excludes missing annual salaries for the combined score.

## Overall takeaways

- SQL and Python are the strongest foundational skills by posting volume.
- Cloud platforms and data-processing tools are consistently represented.
- Terraform offers a strong salary-demand balance; rare high-salary skills such as Rust are less broadly requested.
- The optimal score is a comparison heuristic, not a salary prediction. It depends on the salary-reporting subset, the 100-posting cutoff, and logarithmic weighting.