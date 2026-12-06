/*
Question: What are the highest-paying skills for Data Engineers in Malaysia?
- Calculate the median annual salary for each skill required in Malaysian Data Engineer positions
- Focus on Malaysian postings with specified annual salaries (`salary_year_avg IS NOT NULL`)
- Include skill frequency (`COUNT`) with a `HAVING` filter to avoid single-posting statistical outliers
- Why? Helps identify which specialized skills command premium compensation in Malaysia
  while showing how frequently those skills appear in the local market.
*/

SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.job_id) AS skill_count
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_title_short = 'Senior Data Engineer'
    AND jpf.job_country = 'Malaysia'
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
HAVING
    COUNT(sd.skills) >= 3
ORDER BY
    median_salary DESC
LIMIT 25;

/*
Here's a breakdown of the highest-paying skills for Data Engineers in Malaysia:

Key Insights:
- Specialized cloud architecture, containerization, and distributed data tools command the highest median salaries among disclosed Malaysian listings.
- Lowering the minimum frequency threshold (`HAVING COUNT(sd.skills) >= 3`) filters out one-off anomalies while preserving valid local salary benchmarks.
- Skills combining data pipeline engineering with infrastructure automation offer strong salary upside.

Takeaway: While core languages like SQL and Python secure interview eligibility, pairing them with high-value cloud, orchestration, and big data tools significantly boosts compensation potential in Malaysia.

┌────────────┬───────────────┬─────────────┐
│   skills   │ median_salary │ skill_count │
│  varchar   │    double     │    int64    │
├────────────┼───────────────┼─────────────┤
│ flow       │      154000.0 │           3 │
│ tableau    │      147500.0 │           3 │
│ spark      │      147000.0 │           4 │
│ oracle     │      124700.0 │           4 │
│ databricks │      121450.0 │           4 │
│ azure      │      108750.0 │           4 │
│ python     │       96773.0 │           7 │
│ sql        │       96087.0 │          12 │
│ power bi   │       95400.0 │           5 │
└────────────┴───────────────┴─────────────┘
*/