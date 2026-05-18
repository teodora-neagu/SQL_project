# Introduction
Welcome to my SQL Portfolio Project, where I dive into the data job market with a focus on data analyst role. This project consists of identifying the top-paying jobs, in-demand skills, and the intersection of high demand with high salary in the field of data analytics.

Check out my SQL queries here: [project_sql folder](/project_sql/)

# Background
The motivation behind this project is to understand the data analyst job market better. I aimed to discover which skills are paid the most and in demand, making my job search more targeted and effective. 

The data for this analysis is from Luke Barousse’s SQL Course (https://lukebarousse.com/sql). This data includes details on job titles, salaries, locations, and required skills. 

### The questions I wanted to answer through my SQL queries were:

1. What are the top-paying data analyst jobs?
2. What are the top-paying data analyst jobs and the corresponding skills required?
3. What are the most in-demand skills for data analysis?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills (in high demand and a high-paying skill)?

# Tools I Used
In this project, I utilized a variety of tools to conduct my analysis:

- **SQL:** Enabled me to interact with the database, extract insights, and answer my key questions through queries.
- **PostgreSQL:** As the database management system, PostgreSQL allowed me to store, query, and manipulate the job posting data.
- **Visual Studio Code:** This open-source administration and development platform helped me manage the database and execute SQL queries.
- **Git & GitHub:** essential for version control and sharing my SQL scripts and analysis, enrusing collaboration and project tracking.

# The Analysis
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here’s how each question was aimed to be answered:

### 1. Top Paying Data Analyst Jobs

To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field. To also see the corresponding companies, I joined the job postings with the companies data.

```sql
SELECT
	job_id,
	job_title,
	name AS company_name,
	job_location,
	job_schedule_type,
	salary_year_avg,
	job_posted_date
FROM
	job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
	job_title = 'Data Analyst' AND
	job_location = 'Anywhere' AND 
	salary_year_avg IS NOT NULL
ORDER BY
	salary_year_avg DESC
LIMIT 10;
```

| job_id | job_title | company_name | job_location | job_schedule_type | salary_year_avg | job_posted_date |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 226942 | Data Analyst | Mantys | Anywhere | Full-time | 650000.0 | 2023-02-20 15:13:33 |
| 1246069 | Data Analyst | Plexus Resource Solutions | Anywhere | Full-time | 165000.0 | 2023-12-08 09:16:37 |
| 712473 | Data Analyst | Get It Recruit - Information Technology | Anywhere | Full-time | 165000.0 | 2023-08-14 16:01:19 |
| 456042 | Data Analyst | Get It Recruit - Healthcare | Anywhere | Full-time | 151500.0 | 2023-09-25 10:59:56 |
| 405581 | Data Analyst | CyberCoders | Anywhere | Full-time | 145000.0 | 2023-05-01 13:00:20 |
| 479485 | Data Analyst | Level | Anywhere | Full-time | 145000.0 | 2023-03-15 16:59:55 |
| 1090975 | Data Analyst | Uber | Anywhere | Full-time | 140500.0 | 2023-03-24 07:06:43 |
| 1482852 | Data Analyst | Overmind | Anywhere | Full-time | 138500.0 | 2023-11-23 12:38:59 |
| 1326467 | Data Analyst | EPIC Brokers | Anywhere | Full-time | 135000.0 | 2023-06-26 17:00:18 |
| 479965 | Data Analyst | InvestM Technology LLC | Anywhere | Full-time | 135000.0 | 2023-02-26 01:04:44 |

### 2. Skills for Top Paying Jobs

To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.

```sql
WITH top_paying_jobs AS (
	SELECT
		job_id,
		job_title,
		name AS company_name,
		salary_year_avg
	FROM
		job_postings_fact
	LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
	WHERE
		job_title = 'Data Analyst' AND
		job_location = 'Anywhere' AND 
		salary_year_avg IS NOT NULL
	ORDER BY
		salary_year_avg DESC
	LIMIT 10

)
SELECT
	top_paying_jobs.*,
	skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
	salary_year_avg DESC;
```
![Too Paying skills](assets/chart_top_paying_jobs_skills.png)

*Bar graph visualizing the salary the for the top skills for data analysts across diverse companies; graph generated with VSPlot*

### 3. In-Demand Skills for Data Analysts

This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand. I was interested to look at those position that were on-site.

```sql
SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title = 'Data Analyst'
    AND job_work_from_home = FALSE
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5;
```
| skills | demand_count |
| :--- | :--- |
| sql | 22393 |
| excel | 14246 |
| python | 13254 |
| tableau | 11252 |
| power bi | 9555 |

### 4. Skills Based on Salary

Exploring the average salaries associated with different skills revealed which skills are the highest paying across thos position announced to be on-site.

```sql
SELECT 
    skills_dim.skills AS skill,
    ROUND(AVG(job_postings_fact.salary_year_avg), 2) AS avg_salary
FROM 
    job_postings_fact
    INNER JOIN 
        skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN 
        skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_postings_fact.job_title = 'Data Analyst'
    AND job_postings_fact.salary_year_avg IS NOT NULL
    AND job_postings_fact.job_work_from_home = False
GROUP BY
    skills_dim.skills
ORDER BY
    avg_salary DESC
LIMIT 25;
```
| skill | avg_salary |
| :--- | :--- |
| redis | 128500.00 |
| dynamodb | 115000.00 |
| pytorch | 112500.00 |
| tensorflow | 112500.00 |
| npm | 111175.00 |
| unify | 111175.00 |
| bitbucket | 111175.00 |
| node.js | 111175.00 |
| elasticsearch | 109000.00 |
| airflow | 106527.78 |
| jupyter | 105605.56 |
| ssis | 105429.52 |
| mongo | 104625.00 |
| kafka | 104529.17 |
| scikit-learn | 103250.00 |
| mongodb | 102798.43 |
| ibm cloud | 102600.00 |
| qlik | 102305.83 |
| cassandra | 101250.00 |
| t-sql | 101005.31 |
| nosql | 100750.31 |
| chef | 100500.00 |
| bash | 100293.75 |
| jenkins | 100000.00 |
| mxnet | 100000.00 |

### 5. Most Optimal Skills to Learn

Combining insights from demand and salary data, this query aimed to highlight the skills that are both in high demand and have high salaries, which can guide and focus for skill development.

```sql
WITH skills_demand AS (
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM 
        job_postings_fact
        INNER JOIN 
            skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
        INNER JOIN 
            skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_postings_fact.job_title = 'Data Analyst'
        AND job_postings_fact.salary_year_avg IS NOT NULL
        AND job_postings_fact.job_work_from_home = False
    GROUP BY
        skills_dim.skill_id
), average_salary AS (
    SELECT 
        skills_job_dim.skill_id,
        AVG(job_postings_fact.salary_year_avg) AS avg_salary
    FROM 
        job_postings_fact
        INNER JOIN 
            skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    WHERE
        job_postings_fact.job_title = 'Data Analyst'
        AND job_postings_fact.salary_year_avg IS NOT NULL
        AND job_postings_fact.job_work_from_home = False
    GROUP BY
        skills_job_dim.skill_id
)

SELECT
    skills_demand.skills,
    skills_demand.demand_count,
    ROUND(average_salary.avg_salary, 2) AS avg_salary
FROM
    skills_demand
    INNER JOIN 
        average_salary ON skills_demand.skill_id = average_salary.skill_id
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT 10;
```
| skills | demand_count | avg_salary |
| :--- | :--- | :--- |
| sql | 727 | 89946.85 |
| excel | 478 | 80764.37 |
| python | 417 | 93483.79 |
| tableau | 395 | 88764.71 |
| power bi | 288 | 86553.50 |
| r | 234 | 91469.15 |
| powerpoint | 97 | 81279.18 |
| word | 90 | 77966.45 |
| aws | 84 | 92484.16 |
| sas | 83 | 84413.37 |

# What I Learned

Each query not only served to answer a specific question, but also learn and understand SQL skills and database analysis through real data:

- **Complex Query Construction**: learning to build advanced SQL queries that combine multiple tables and employ functions like **`WITH`** clauses for temporary tables.
- **Data Aggregation**: utilizing **`GROUP BY`** and aggregate functions like **`COUNT()`** and **`AVG()`** to summarize data effectively.
- **Analytical Thinking**: developing the ability to translate real-world questions into actionable SQL queries that got insightful answers.

# Conclusions
## Insights
From the analysis, several general insights emerged:

1. **Top-Paying Data Analyst Jobs**: The highest-paying jobs for data analysts that allow remote work offer a wide range of salaries, the highest at $650,000!
2. **Skills for Top-Paying Jobs**: High-paying data analyst jobs require advanced proficiency in python, mysql and aws, suggesting it’s a critical skill for earning a top salary.
3. **Most In-Demand Skills**: SQL is also the most demanded skill in the data analyst job market followed by Excel and Python, thus making it essential for job seekers.
4. **Skills with Higher Salaries**: Specialized skills, such as redis and dynamodb, are associated with the highest average salaries, indicating a premium on niche expertise.
5. **Optimal Skills for Job Market Value**: SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value. Excel and Python are the second and third most optimal skills, respectively.

## Closing thoughts
This project developed my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis, while has educational purpose to learn a new data analysis skill has also served as a guide to prioritizing my skill development and understanding of what companies demand. This exploratory analysis highlights the importance of continuous learning and adaptation to the field of data analytics.