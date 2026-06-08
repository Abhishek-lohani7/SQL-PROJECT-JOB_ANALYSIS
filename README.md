# Introduction 
📊 Dive into the data job market! Focusing on data analyst roles, this project explores 💰 top-paying jobs, 🔥 in-demand skills, and 📈 where high demand meets high salary in data analytics.

🔍 SQL queries? Check them out here: [ project_sql folder](/project_sql/)

# Background
Driven by a quest to navigate the data analyst job market more effectively, this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others work to find optimal jobs.

### The questions I wanted to answer through my SQL queries were:

1.What are the top-paying data analyst jobs?
2.What skills are required for these top-paying jobs?
3.What skills are most in demand for data analysts?
4.Which skills are associated with higher salaries?
5.What are the most optimal skills to learn?

# Tools I Used

For my deep dive into the data analyst job market, I harnessed the power of several key tools:

**SQL**: The backbone of my analysis, allowing me to query the database and unearth critical insights.
**PostgreSQL**: The chosen database management system, ideal for handling the job posting data.
**Visual Studio Code**: My go-to for database management and executing SQL queries.
**Git & GitHub**: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis

Each query for this project aimed at investigating specific aspects of the data analyst job market. Here’s how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.
```sql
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
```
![Top Paying Jobs](project_sql/assets/01_top_paying_jobs.png)

### 2.Skills for Top Paying Jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.
```sql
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
```
![SKills Required for Top Paying Jobs](project_sql/assets/02_skills_for_top_jobs.png)

### 3. In-Demand Skills for Data Analysts
This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.
```sql
SELECT skills as Skills,
    count(j.job_id) as demand_count
from job_postings_fact j
    inner JOIN skills_job_dim sd ON j.job_id = sd.job_id
    inner JOIN skills_dim s on sd.skill_id = s.skill_id
where job_title_short = 'Data Analyst'
group by skills
order by demand_count desc
limit 5;
```
Here's the breakdown of the most demanded skills for data analysts 

SQL and Excel remain fundamental, emphasizing the need for strong foundational skills in data processing and spreadsheet manipulation.
Programming and Visualization Tools like Python, Tableau, and Power BI are essential, pointing towards the increasing importance of technical skills in data storytelling and decision support.
![List Of the Most In Demand Skills](project_sql/assets/03_Top_demanded_skills_table.png)

### 4.Skills Based on Salary
Exploring the average salaries associated with different skills revealed which skills are the highest paying.
```sql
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
```
![Top Paying Skills](project_sql/assets/04_top_paying_skills_table.png)
Table of the average salary for the top 10 paying skills for data analysts

### 5.Most Optimal Skills to Learn
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.
```sql
WITH skills_demand AS (
    SELECT skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
        INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
        INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = True
    GROUP BY skills_dim.skill_id
),
average_salary AS (
    SELECT skills_job_dim.skill_id,
        ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
    FROM job_postings_fact
        INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
        INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = True
    GROUP BY skills_job_dim.skill_id
)
SELECT skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM skills_demand
    INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
WHERE demand_count > 10
ORDER BY avg_salary DESC,
    demand_count DESC
LIMIT 25;
```
![Optimal Skills](project_sql/assets/05_Optimal_Skills.png)
Here's a breakdown of the most optimal skills for Data Analysts in 2023:



# What I Learned
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:

🧩 Complex Query Crafting: Mastered the art of advanced SQL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.
📊 Data Aggregation: Got cozy with GROUP BY and turned aggregate functions like COUNT() and AVG() into my data-summarizing sidekicks.
💡 Analytical Wizardry: Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.

# Conclusion

Insights
From the analysis, several general insights emerged:

### 1)Top-Paying Data Analyst Jobs: 
The highest-paying jobs for data analysts that allow remote work offer a wide range of salaries, the highest at $650,000!
### Skills for Top-Paying Jobs: 
High-paying data analyst jobs require advanced proficiency in SQL, suggesting it’s a critical skill for earning a top salary.
### Most In-Demand Skills: 
SQL is also the most demanded skill in the data analyst job market, thus making it essential for job seekers.
### Skills with Higher Salaries: 
Specialized skills, such as SVN and Solidity, are associated with the highest average salaries, indicating a premium on niche expertise.
### Optimal Skills for Job Market Value: 
SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value.
### Closing Thoughts
This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.
