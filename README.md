# 🔍 Exploratory Data Analysis w/ SQL: Malaysia Data Engineer Job Market

![EDA Project Overview](1_EDA/images/1_1_Project1_EDA.jpg)

A SQL project analyzing the **Data Engineer job market in Malaysia** (`job_country = 'Malaysia'`) using real-world job posting data. It demonstrates my ability to **write production-quality analytical SQL, design efficient multi-table queries, and turn business questions into data-driven insights**.

---

## 🧾 Executive Summary (For Hiring Managers)

- ✅ **Project scope:** Built **3 analytical queries** focused on Data Engineer roles in Malaysia
- ✅ **Data modeling:** Used **multi-table `INNER JOIN` operations** across fact, bridge, and dimension tables to extract insights
- ✅ **Analytics:** Applied **aggregations, `MEDIAN()`, natural log normalization (`LN()`), and `HAVING` filters** to rank skills by demand, salary, and overall value
- ✅ **Outcomes:** Delivered **actionable insights** on SQL/Python dominance, cloud platform adoption, and salary patterns in Malaysia

If you only have a minute, review these:

1. [`01_top_demanded_skills.sql`](1_EDA/01_top_demand_skills.sql) – demand analysis with multi-table joins (Malaysia)
2. [`02_top_paying_skills.sql`](1_EDA/02_top_paying_skills.sql) – median salary analysis with sample-size filtering (Malaysia)
3. [`03_optimal_skills.sql`](1_EDA/03_optimal_skills.sql) – combined demand and salary optimization query (Malaysia)

---

## 🧩 Problem & Context

Job market analysts and aspiring data engineers in Malaysia need to answer questions like:

- 🎯 **Most in-demand:** *Which skills are most in-demand for Data Engineers in Malaysia?*
- 💰 **Highest paid:** *Which skills command the highest median salaries?*
- ⚖️ **Best trade-off:** *What is the optimal skill set balancing local demand and compensation?*

This project analyzes a **data warehouse** built using a **Star Schema** design. The warehouse structure consists of:

![Data Warehouse Schema](1_EDA/images/1_2_Data_Warehouse.jpg)

- **Fact Table:** `job_postings_fact` – Central table containing job posting details (`job_id`, `company_id`, `job_title_short`, `job_location`, `job_work_from_home`, `job_country`, `salary_year_avg`, etc.)
- **Dimension Tables:**
  - `company_dim` – Company information linked to job postings via `company_id`
  - `skills_dim` – Standardized skills catalog with skill names and types
- **Bridge Table:** `skills_job_dim` – Resolves the many-to-many relationship between job postings and skills

By querying across these interconnected tables, I extracted insights about skill demand, salary patterns, and optimal skill combinations for Data Engineering roles in Malaysia.

---

## 🧰 Tech Stack

- 🐤 **Query Engine:** DuckDB / MotherDuck for fast OLAP-style analytical queries
- 🧮 **Language:** SQL (ANSI-style with CTEs, analytical, and mathematical functions)
- 📊 **Data Model:** Star Schema with fact, bridge, and dimension tables
- 🛠️ **Development:** VS Code for SQL editing + Terminal for DuckDB CLI
- 📦 **Version Control:** Git/GitHub for versioned SQL scripts

---

## 📂 Repository Structure

```text
1_EDA/
├── images/
│   ├── 1_1_Project1_EDA.png      # Project workflow & architecture diagram
│   └── 1_2_Data_Warehouse.png    # Star schema ERD (data_jobs)
├── 01_top_demanded_skills.sql    # Demand analysis query (Malaysia)
├── 02_top_paying_skills.sql      # Salary analysis query (Malaysia)
├── 03_optimal_skills.sql         # Combined demand/salary optimization (Malaysia)
└── README.md                     # Project documentation
```

---

## 🏗 Analysis Overview

### Query Structure

1. **[Top Demanded Skills](1_EDA/01_top_demand_skills.sql)** – Identifies the 10 most in-demand skills for Data Engineer positions in Malaysia
2. **[Top Paying Skills](1_EDA/02_top_paying_skills.sql)** – Analyzes up to 25 highest-paying skills with median annual salary and demand metrics
3. **[Optimal Skills](1_EDA/03_optimal_skills.sql)** – Uses a CTE and natural log transformation (`LN()`) combined with median salary to rank the most valuable skills to learn

### Key Insights (Malaysia Market)

- 🧠 **Core languages:** SQL and Python form the primary technical baseline across Malaysian Data Engineer postings
- ☁️ **Cloud platforms:** AWS, Azure, and GCP are key differentiators for enterprise data roles
- 🧱 **Pipeline & orchestration:** Airflow, Spark, and Databricks represent high-value production engineering skills
- ⚖️ **Optimal combination:** Pairing core SQL/Python fluency with cloud and orchestration frameworks delivers the strongest balance of employability and pay

---

## 💻 SQL Skills Demonstrated

### Query Design & Optimization

- **Complex Joins:** Multi-table `INNER JOIN` operations across `job_postings_fact`, `skills_job_dim`, and `skills_dim`
- **CTEs (`WITH`):** Modular query structuring in `03_optimal_skills.sql` to separate aggregation from score calculation
- **Aggregations:** `COUNT()`, `MEDIAN()`, `ROUND()` for statistical analysis
- **Filtering:** Multi-condition `WHERE` clauses (`job_title_short = 'Data Engineer'`, `job_country = 'Malaysia'`, `salary_year_avg IS NOT NULL`)
- **Sorting & Limiting:** `ORDER BY ... DESC` with `LIMIT` for top-N analysis

### Data Analysis Techniques

- **Grouping:** `GROUP BY` for categorical analysis by skill
- **Mathematical Functions:** `LN()` natural logarithm transformation to normalize demand metrics
- **Calculated Metrics:** Derived `optimal_score` combining log-transformed demand with median salary
- **HAVING Clause:** Post-aggregation filtering (`COUNT(...) >= 3`) to remove single-posting salary outliers