/*
Question: what are the most optimal skills to learn in terms of high demand and salary?
- Identify skills in high demand and associated with high average salaries for data analyst roles.
- Concentrates with on-site positions with specified salaries.
Why? This targets skills that offer job security (high demand) and financial benefits (high salaries),
offering strategic insights for career development in data analysis
*/

WITH skills_demand AS (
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
    LIMIT 5
)
