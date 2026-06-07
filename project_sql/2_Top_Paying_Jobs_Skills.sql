/*Question: What are the top-paying data analyst jobs?
 - Identify the top 10 highest-paying Data Analyst roles that are available remotely
 - Focuses on job postings with specified salaries (remove nulls)
 - BONUS: Include company names of top 10 roles
 - Why? Highlight the top-paying opportunities for Data Analysts, offering insights into employment options and location flexibility.
 Helping Job seekers understand which skills to develop to align with top salaries
 */
WITH skills_req AS(
    select cd.name as Company_Name,
        job_id,
        job_title,
        salary_year_avg
    from job_postings_fact j
        LEFT JOIN company_dim cd ON j.company_id = cd.company_id
    where job_title_short = 'Data Analyst'
        and job_location = 'Anywhere'
        and salary_year_avg is NOT NULL
    order by salary_year_avg DESC
    limit 10
)
select skills_req.*,
    s.skills
from skills_req
    inner JOIN skills_job_dim sd ON skills_req.job_id = sd.job_id
    inner JOIN skills_dim s on sd.skill_id = s.skill_id
ORDER BY skills_req.salary_year_avg desc