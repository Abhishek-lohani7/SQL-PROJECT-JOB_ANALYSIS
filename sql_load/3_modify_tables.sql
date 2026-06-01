select *
from job_postings_fact
limit 100;
select job_posted_date
from job_postings_fact
limit 10;
select '2023-02-19'::date
select job_posted_date at time zone 'utc' at time zone 'ist' as date_time,
    EXTRACT (
        month
        from job_posted_date
    ) as job_month,
    job_location as location,
    job_title_short as title
from job_postings_fact
limit 5
select count(job_id) as job_posted_count,
    extract (
        month
        from job_posted_date
    ) as Months
from job_postings_fact
where job_title_short = 'Data Analyst'
group by Months
order by job_posted_count
select avg(salary_hour_avg) as hourly_salary,
    avg(salary_year_avg) as yearly_salary,
    job_posted_date,
    job_title
from job_postings_fact
where job_posted_date > '2023-06-01'
group by job_schedule_type,
    job_posted_date,
    job_title
order by job_posted_date;
create table january_jobs as
select *
from job_postings_fact
where extract(
        months
        from job_posted_date
    ) = 1;
select job_posted_date::date
from january_jobs
select job_title,
    job_id,
    job_location,
    CASE
        WHEN job_location = 'Anywhere' then 'Remote'
        WHEN job_location = 'Bangkok,Thailand' then 'Local'
        else 'Onsite'
    End as Updated_location
from job_postings_fact
limit 100;
select count(job_id) as no_of_jobs,
    case
        WHEN job_location = 'Anywhere' then 'Remote'
        WHEN job_location = 'Bangkok, Thailand' then 'Local'
        else 'Onsite'
    End as Updated_location,
    case
        when salary_year_avg > 164000
        and salary_year_avg < 200000 then 'Match'
    end as matched_salary
from job_postings_fact
where job_title_short = 'Data Analyst'
    AND salary_year_avg > 164000
    AND salary_year_avg < 200000
group by Updated_location,
    matched_salary;
with no_of_job_posting as(
    select company_id,
        count(*) as total_jobs
    from job_postings_fact
    group by company_id
)
select name,
    company_dim.company_id,
    total_jobs
from company_dim
    left join no_of_job_posting on company_dim.company_id = no_of_job_posting.company_id
order by total_jobs desc
limit 1;
select skills,
    count(*) as top_5_skills
from skills_dim s
    inner join skills_job_dim sd on s.skill_id = sd.skill_id
where s.skill_id in (
        select skill_id
        from skills_job_dim
        group by skill_id
        order by count(*) desc
        limit 5
    )
group by skills
order by top_5_skills desc;
create table march_jobs as
select *
from job_postings_fact
where extract (
        month
        from job_posted_date
    ) = 3;
select *
from february_jobs;
select quarter1_job_posting.job_id,
    quarter1_job_posting.company_id,
    quarter1_job_posting.job_location,
    quarter1_job_posting.job_posted_date::date,
    quarter1_job_posting.salary_year_avg,
    quarter1_job_posting.job_title_short
from(
        select *
        from january_jobs
        union
        select *
        from february_jobs
        union
        select *
        from march_jobs
    ) as quarter1_job_posting
where quarter1_job_posting.salary_year_avg > 70000
    and quarter1_job_posting.job_title_short = 'Data Analyst'