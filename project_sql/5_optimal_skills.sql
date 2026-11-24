/*
Question: What are the most optimal skills to learn?
    a. Optimal: High demand AND High paying
- Identify skills in high demand and associated witth high average salaries for Data Analyst roles.
- Concentrates on remote positions with specified salaries.
- Why? Target skills that offer job security (high demand) and financial benefits (high salaries),
    offering strategic insights for career development in data analysis.
*/

WITH demanded_skills AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        AVG(salary_year_avg) AS avg_salary,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim 
        ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
        ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = True
        -- job_location LIKE '%South Africa%'
    GROUP BY
        skills_dim.skill_id,
        skills_dim.skills
),

paid_skills AS (
    SELECT
        skills_to_job.skill_id,
        ROUND(AVG(salary_year_avg), 2) AS avg_salary_per_skill
    FROM job_postings_fact
    INNER JOIN skills_job_dim AS skills_to_job
        ON job_postings_fact.job_id = skills_to_job.job_id
    INNER JOIN skills_dim AS skills
        ON skills_to_job.skill_id = skills.skill_id
    WHERE job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL 
        -- AND job_location LIKE '%South Africa%' 
        AND job_work_from_home = True
    GROUP BY
        skills_to_job.skill_id
)

SELECT
    demanded_skills.skill_id,
    demanded_skills.skills,
    demanded_skills.demand_count,
    paid_skills.avg_salary_per_skill,
    RANK() OVER (
        ORDER BY demanded_skills.demand_count DESC
    ) AS demand_rank,
    RANK() OVER(
        ORDER BY paid_skills.avg_salary_per_skill DESC
    ) AS salary_rank
From 
    demanded_skills
INNER JOIN paid_skills ON
    demanded_skills.skill_id = paid_skills.skill_id
WHERE
    demanded_skills.demand_count>10
ORDER BY
    paid_skills.avg_salary_per_skill DESC,
    demanded_skills.demand_count DESC
    
;


-- This query can be written more concisely as follows:

SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 2) AS average_salary
FROM
    job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_work_from_home = TRUE
GROUP BY
    skills_dim.skill_id
HAVING
    COUNT(skills_job_dim.job_id) > 10
ORDER BY
    demand_count DESC,
    average_salary DESC;