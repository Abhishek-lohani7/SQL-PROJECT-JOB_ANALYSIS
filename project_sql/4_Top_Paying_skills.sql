/*
 Answer: What are the top skills based on salary?
 - Look at the average salary associated with each skill for Data Analyst positions
 - Focuses on roles with specified salaries, regardless of location
 - Why? It reveals how different skills impact salary levels for Data Analysts and 
 helps identify the most financially rewarding skills to acquire or improve
 */
SELECT skills as Skills,
    round(avg(salary_year_avg)) as Average_Salary
from job_postings_fact j
    inner JOIN skills_job_dim sd ON j.job_id = sd.job_id
    inner JOIN skills_dim s on sd.skill_id = s.skill_id
where job_title_short = 'Data Analyst'
    and salary_year_avg IS NOT NULL
group by skills
order by Average_Salary desc
limit 25;