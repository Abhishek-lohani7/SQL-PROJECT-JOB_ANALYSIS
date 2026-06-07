/*Question: What are the top-paying data analyst jobs?
 - Identify the top 10 highest-paying Data Analyst roles that are available remotely
 - Focuses on job postings with specified salaries (remove nulls)
 - BONUS: Include company names of top 10 roles
 - Why? Highlight the top-paying opportunities for Data Analysts, offering insights into employment options and location flexibility.
 */
select cd.name as Company_Name,
    job_id,
    job_location,
    job_title,
    salary_year_avg,
    job_posted_date
from job_postings_fact j
    LEFT JOIN company_dim cd ON j.company_id = cd.company_id
where job_title_short = 'Data Analyst'
    and job_location = 'Anywhere'
    and salary_year_avg is NOT NULL
order by salary_year_avg DESC
limit 10;