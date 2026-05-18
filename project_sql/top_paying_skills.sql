/*
Question to be addressed: which skills are associated with higher salaries?
- Look a the average salary associated with each skill for data analyst on-site positions.
- Focuses on roles with specified salaries, regardless the location.
Why? It reveals how different skills impact salary levels for data analyst and 
helps identify the most financially rewarding skills to acquire or improve.
*/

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