/* Is there a salary difference between in-person and remote jobs
- Identify average salary based on in-person vs remote
- Lookat whether the avaerage salary is different based on skills for in_person vs remote jobs.
Why? This will allow the applicant to decide whether getting an in-person or remote job 
makes sense from a financial stand-point.
*/

-- In-person vs remote salaries 


WITH remote_salary AS (
    SELECT
        COUNT(*) AS remote_job_count,
        ROUND(AVG(salary_year_avg), 2) AS avg_remote_salary
    FROM job_postings_fact
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = TRUE
),

non_remote_salary AS (
    SELECT
        COUNT(*) AS non_remote_job_count,
        ROUND(AVG(salary_year_avg), 2) AS avg_non_remote_salary
    FROM job_postings_fact
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = FALSE
)

SELECT
    remote_salary.remote_job_count,
    remote_salary.avg_remote_salary,
    non_remote_salary.non_remote_job_count,
    non_remote_salary.avg_non_remote_salary
FROM 
    remote_salary
CROSS JOIN 
    non_remote_salary;


-- In-person vs remote salaries based on skills

WITH avg_remote_salary AS (
    SELECT
    ROUND(AVG(salary_year_avg), 2) AS avg_salary_per_skill,
    skills.skills
FROM job_postings_fact
INNER JOIN skills_job_dim AS skills_to_job
    ON job_postings_fact.job_id = skills_to_job.job_id
INNER JOIN skills_dim AS skills
    ON skills_to_job.skill_id = skills.skill_id
WHERE job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND 
    job_work_from_home = True
GROUP BY
    skills.skills
),
avg_in_person_salary AS(
    SELECT
    ROUND(AVG(salary_year_avg), 2) AS avg_salary_per_skill,
    skills.skills
FROM job_postings_fact
INNER JOIN skills_job_dim AS skills_to_job
    ON job_postings_fact.job_id = skills_to_job.job_id
INNER JOIN skills_dim AS skills
    ON skills_to_job.skill_id = skills.skill_id
WHERE job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND 
    job_work_from_home = False
GROUP BY
    skills.skills
)

SELECT
    avg_remote_salary.skills,
    avg_remote_salary.avg_salary_per_skill AS remote_salary_per_skill,
    avg_in_person_salary.avg_salary_per_skill AS in_person_salary_per_skill
FROM
    avg_remote_salary
INNER JOIN avg_in_person_salary
    ON avg_remote_salary.skills = avg_in_person_salary.skills
ORDER BY
    remote_salary_per_skill DESC
LIMIT 20;