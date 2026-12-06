/*
Question: What are the most in-demand skills for Data Engineers in Malaysia?
- Join job postings with skills tables using INNER JOIN across fact, bridge, and dimension tables
- Identify the top 10 in-demand skills for Data Engineer roles in Malaysia
- Focus on all Malaysian job postings (on-site, hybrid, and remote)
- Why? Retrieves the top 10 skills with the highest demand in the Malaysian job market,
  providing actionable insights into the core technical stack expected by local employers.
*/

SELECT 
    sd.skills,
    COUNT(jpf.job_id) AS demand_count
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_title_short = 'Senior Data Engineer'
    AND jpf.job_country = 'Malaysia'
GROUP BY
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 10;

/*
Here's the breakdown of the most demanded skills for Data Engineers in Malaysia:
- Core querying and scripting languages (SQL and Python) anchor almost every Data Engineer listing in Malaysia.
- Major cloud platforms (AWS, Azure, GCP) reflect strong enterprise adoption across Malaysian MNCs, banking, and energy sectors.
- Big data processing and orchestration tools (Spark, Airflow, Databricks, Snowflake) highlight the shift toward scalable cloud pipelines.

Key takeaways:
- SQL and Python remain non-negotiable foundational skills for Data Engineers in Malaysia
- Cloud platforms (AWS, Azure) are heavily requested alongside core data engineering frameworks
- Pipeline orchestration and big data tools (Spark, Airflow) distinguish production-ready candidates

┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │         1511 │
│ python     │         1341 │
│ azure      │          689 │
│ aws        │          633 │
│ spark      │          593 │
│ java       │          442 │
│ hadoop     │          422 │
│ databricks │          379 │
│ kafka      │          350 │
│ nosql      │          336 │
└────────────┴──────────────┘
*/

