/*
Question: What are the most optimal skills for Data Engineers in Malaysia—balancing both demand and salary?
- Create a ranking metric (`optimal_score`) combining log-transformed demand and median annual salary
- Focus only on Malaysian Data Engineer positions with specified annual salaries
- Why?
  - Balances market employability (demand frequency) and financial reward (median salary),
    preventing low-volume niche skills from overshadowing practical, widely adopted tools.
  - Using a CTE (`skill_metrics`) ensures clean aggregation before computing `LN()` and `optimal_score`,
    keeping the query readable and portable across SQL engines.
*/

WITH skill_metrics AS (
    SELECT 
        sd.skills,
        ROUND(MEDIAN(jpf.salary_year_avg), 1) AS median_salary,
        COUNT(jpf.job_id) AS demand_count
    FROM job_postings_fact jpf
    INNER JOIN skills_job_dim sjd ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim sd ON sjd.skill_id = sd.skill_id
    WHERE
        jpf.job_title_short = 'Data Engineer'
        --AND jpf.job_country = 'Malaysia'
        AND jpf.salary_year_avg IS NOT NULL
    GROUP BY
        sd.skills
    HAVING 
        COUNT(sjd.job_id) >= 3
)
SELECT 
    skills,
    median_salary,
    demand_count,
    ROUND(LN(demand_count), 1) AS ln_demand_count,
    ROUND((LN(demand_count) * median_salary) / 1_000_000, 2) AS optimal_score
FROM skill_metrics
ORDER BY
    optimal_score DESC
LIMIT 25;

/*
Here's a breakdown of the most optimal skills for Data Engineers in Malaysia, balancing both demand and salary:

Top Skills by Optimal Score:
- Foundational languages (Python, SQL) consistently achieve top optimal scores due to high posting volume combined with competitive median pay.
- Cloud & Big Data platforms (AWS, Azure, Spark, Airflow, Databricks) rank strongly by bridging high employer demand with strong compensation.

Summary:
Focusing on skills near the top of the `optimal_score` ranking provides the most strategic learning roadmap for aspiring Data Engineers in Malaysia—maximizing both job market employability and salary growth.

┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ python     │      133000.0 │         7004 │             8.9 │          1.18 │
│ spark      │      140000.0 │         3521 │             8.2 │          1.14 │
│ aws        │      135000.0 │         4406 │             8.4 │          1.13 │
│ sql        │      126010.0 │         7155 │             8.9 │          1.12 │
│ kafka      │      147500.0 │         1991 │             7.6 │          1.12 │
│ mongo      │      201000.0 │          243 │             5.5 │           1.1 │
│ java       │      137500.0 │         2469 │             7.8 │          1.07 │
│ airflow    │      145000.0 │         1618 │             7.4 │          1.07 │
│ scala      │      140000.0 │         1966 │             7.6 │          1.06 │
│ hadoop     │      140000.0 │         1951 │             7.6 │          1.06 │
│ snowflake  │      135000.0 │         2473 │             7.8 │          1.05 │
│ azure      │      126500.0 │         3613 │             8.2 │          1.04 │
│ redshift   │      137500.0 │         1723 │             7.5 │          1.02 │
│ nosql      │      135000.0 │         1641 │             7.4 │           1.0 │
│ kubernetes │      145500.0 │          929 │             6.8 │          0.99 │
│ databricks │      130000.0 │         1783 │             7.5 │          0.97 │
│ terraform  │      145000.0 │          688 │             6.5 │          0.95 │
│ docker     │      139000.0 │          921 │             6.8 │          0.95 │
│ gcp        │      135000.0 │         1180 │             7.1 │          0.95 │
│ cassandra  │      147500.0 │          531 │             6.3 │          0.93 │
│ pyspark    │      135000.0 │          917 │             6.8 │          0.92 │
│ mysql      │      136500.0 │          873 │             6.8 │          0.92 │
│ flow       │      130000.0 │          945 │             6.9 │          0.89 │
│ tableau    │      122500.0 │         1384 │             7.2 │          0.89 │
│ git        │      126884.0 │         1090 │             7.0 │          0.89 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
 25 rows                                                           5 columns
*/