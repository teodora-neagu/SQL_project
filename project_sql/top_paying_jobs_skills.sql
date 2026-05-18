/*
Question to solve: What are the top-paying data analyst jobs and the corresponding skills required?
- Identify the top 10 highest-paying remote Data Analyst roles and the specific skills required.
- Focuses on job postings with specified salaries.
- Why? It provides an overview at which these high-paying jobs demand certain skills, 
	helping jobs seekers understand what skills to develop to aling with top salaries.
*/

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