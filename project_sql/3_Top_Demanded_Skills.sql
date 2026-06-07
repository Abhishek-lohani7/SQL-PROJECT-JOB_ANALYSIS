/*
 Question: What are the most in-demand skills for data analysts?
 - Join job postings to inner join table similar to query 2
 - Identify the top 5 in-demand skills for a data analyst.
 - Focus on all job postings.
 - Why? Retrieves the top 5 skills with the highest demand in the job market, 
 providing insights into the most valuable skills for job seekers.
 */
SELECT skills as Skills,
    count(j.job_id) as demand_count
from job_postings_fact j
    inner JOIN skills_job_dim sd ON j.job_id = sd.job_id
    inner JOIN skills_dim s on sd.skill_id = s.skill_id
where job_title_short = 'Data Analyst'
group by skills
order by demand_count desc
limit 5;