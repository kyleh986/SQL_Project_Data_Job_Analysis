# Data Analyst Job Market Analysis (SQL)

## Table of Contents

1. [Introduction](#introduction)
2. [Background](#background)
3. [Tools Used](#tools-used)
4. [The Analysis](#the-analysis)
   - [Top-Paying Data Analyst Jobs](#1-top-paying-data-analyst-jobs)
   - [Skills for Top-Paying Jobs](#2-skills-for-top-paying-jobs)
   - [In-Demand Skills for Data Analysts](#3-in-demand-skills-for-data-analysts)
   - [Skills Based on Salary](#4-skills-based-on-salary)
   - [Most Optimal Skills to Learn](#5-most-optimal-skills-to-learn)
   - [Highest-Paying Regions](#6-highest-paying-regions)
   - [Remote vs Non-Remote Salaries](#7-remote-vs-non-remote-salaries)
5. [What I Learned](#what-i-learned)
6. [Conclusions](#conclusions)
   - [Insights](#insights)
   - [Closing Thoughts](#closing-thoughts)

## Introduction

This project explores the Data Analyst job market using SQL and PostgreSQL. The objective was to identify the highest-paying Data Analyst roles, understand which technical skills are most in demand, and investigate how salaries vary across different regions and working arrangements.

Through SQL queries and data analysis, I explored the relationship between skill demand and salary, identified potentially valuable skills to develop, and compared remote and in-person opportunities.

The analysis focuses primarily on remote Data Analyst job postings with reported annual salaries, allowing for comparisons of skill demand, earning potential and geographical distribution. A separate analysis compares remote and non-remote opportunities.

The project was completed as part of my ongoing development in SQL and data analytics, using a dataset of job postings containing information on job titles, salaries, locations, and required skills.

The SQL queries used can be found here: [Project SQL folder](./project_sql/)

## Background
I started this project as an introduction to SQL to further my learning, and to start effectively analysing different types of data.

This project is from Luke Barousse's SQL for Data Analytics course, and the data can be found here: [SQL course](https://lukebarousse.com/sql).

The dataset includes job titles, salaries, locations, and skills required.

## The Questions that I set out to answer using my queries:

1. What are the top-paying data analyst jobs?
2. What are the skills required for these top-paying roles?
3. What are the most in-demand skills for a data analyst?
4. What are the top skills based on salary for a data analyst?
5. What are the most optimal skills to learn?
6. Which regions have the highest paying data analyst jobs?
7. Is there a salary difference between in-person and remote jobs for a data analyst? 

## Tools Used

- **SQL:** Used to query, filter, join and analyse the job postings dataset, identifying trends in salaries, skill demand and remote work opportunities.
- **PostgreSQL:** Relational database management system used to store and manage the dataset.
- **pgAdmin 4:** Database administration and management tool used to connect to PostgreSQL, execute SQL queries and inspect query results.
- **Visual Studio Code (VS Code):** Code editor used to write, organise and manage SQL scripts and project documentation.
- **Git & GitHub:** Used for version control, tracking project changes and publishing the project repository.

## The Analysis

I aimed to answer specific questions regarding the data analyst job market. Here is a detailed breakdown of each question.

### 1. Top-paying data analyst jobs

The aim of this query was to identify the highest paying data analyst roles. To do this I filtered remote data analyst roles based on job location and average yearly salary. 

``` SQL
SELECT
    job_id,
    job_title,
    job_title_short,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim 
    ON job_postings_fact.company_id = company_dim.company_id
WHERE 
    job_title_short = 'Data Analyst' AND 
    job_work_from_home = TRUE AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
```

Here is a breakdown of the top analyst jobs in 2023.

- **Wide salary gap:** The top 10 highest-paying remote Data Analyst job postings had average annual salaries ranging from $184,000 to $650,000, demonstrating the earning potential of certain senior and specialised roles.
- **Job variety:** Job titles are also very diverse, including Data Analyst, Director of Analytics, Principal Data Analyst, and ERM Data Analyst.
- **Diverse employers:** There are a variety of different employers of data analysts, including Mantys, AT&T, SmartAsset, and UCLA.

![Top Paying Data Analyst Jobs](assets/1.Top_Paying_Data_Analyst_Jobs.png)
*Bar graph visualizing the salary for the top 10 salaries for data analysts; the graph was created in excel from my SQL query results*

### 2. Skills for top paying jobs

The aim of this query was to understand which skills are associated with the highest paying data analyst roles. To do this I joined the job postings with the skills data, allowing me to see which roles fit the criteria.

```SQL
WITH top_paying_jobs AS (

    SELECT
        job_postings_fact.job_id,
        job_title,
        job_title_short,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim 
        ON job_postings_fact.company_id = company_dim.company_id
    WHERE 
        job_title_short = 'Data Analyst' AND 
        job_work_from_home = TRUE AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim 
    ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```

![Skills for Top Paying Jobs](assets/2.Skills_for_Top_Paying_Jobs.png)
*Bar graph visualizing the count of skills for the top paying jobs for data analysts; the graph was created in excel from my SQL query results*

Here's the breakdown of the most demanded skills for the top 10 highest paying data analyst jobs in 2023:

- **SQL** leads with a count of 8.
- **Python** follows closely with a count of 7.
- **Tableau** is also a highly sought-after skill, coming in 3rd with a count of 6.

### 3. In-Demand Skills for Data Analysts

This query allowed me to understand which were the most in-demand skills for a data analyst. 

```SQL
SELECT
    skills,
    ROUND(AVG(salary_year_avg),2) AS avg_salary,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = True AND 
    salary_year_avg IS NOT NULL
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 20;
```

![In-demand Skills for Data Analysts](assets/3.In_Demand_Skills_for_Data_Analysts.png)
*Scatter plot visualizing the top 20 in-demand skills for data analysts; the graph was created in excel from my SQL query results*

Here's the breakdown of the most demanded skills for data analysts in 2023:

- **Excel** and **SQL** show a strong demand for foundational skills in data processing.
- **Tableau**, **Power BI**, and **Python** also a strong demand, indicating the need for skills in data visualization.
- Skills like **Go**, **Snowflake**, **Azure** and **AWS** show lower demand, however they are associated with higher salaries.

### 4. Skills Based on Salary

This query explored the average salaries for certain skills, allowing me to identify the highest paying skills.

```SQL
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
HAVING 
    COUNT(skills_to_job.job_id) > 10
ORDER BY 
    avg_salary_per_skill DESC
LIMIT 20;
```

![Top Paying Skills](assets/4.Skills_Based_on_Salary.png)
*Bar graph visualizing the top 20 paying skills for data analysts; the graph was created in excel from my SQL query results*

Here's a breakdown of the results for top paying skills for Data Analysts:

- Cloud platforms and data management technologies such as **Snowflake**, **Azure**, **BigQuery** and **AWS** feature prominently among the highest-paying skills. This suggests that knowledge of cloud computing and data infrastructure can be valuable in higher-paying Data Analyst roles.
- Although **Python** and **R** are essential analytical tools, they rank below specialised technologies such as **Go**, **Hadoop** and **Java**. This suggests that specialised technical expertise may offer additional earning potential.
- **Tableau**, **Qlik**, **SSRS**, and **Looker** have relatively comparable average salaries. This suggests that visualisation tools alone may not significantly differentiate earning potential compared with broader technical capabilities.

### 5. Most Optimal Skills to Learn

This query combined both the demand and salary data, allowing me to narrow down skills that are both in demand and high paying, allowing the applicant to focus on learning the best skills.

```SQL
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
        job_work_from_home = TRUE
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
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = TRUE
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
    RANK() OVER (
        ORDER BY paid_skills.avg_salary_per_skill DESC
    ) AS salary_rank
FROM 
    demanded_skills
INNER JOIN paid_skills
    ON demanded_skills.skill_id = paid_skills.skill_id
WHERE
    demanded_skills.demand_count > 10
ORDER BY
    paid_skills.avg_salary_per_skill DESC,
    demanded_skills.demand_count DESC;
```
This query can be written more concisely

```SQL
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
    average_salary DESC,
    demand_count DESC;
```

![Most Optimal Skills](assets/5.Most_Optimal_Skills.png)
*Bar graph and line graph visualizing the top 10 optimal skills for data analysts; the graph was created in excel from my SQL query results*

Here's a breakdown of the most optimal skills for Data Analysts in 2023:

- **SQL** ranks first with 398 job postings, followed by **Excel** (256), **Python** (236) and **Tableau** (230). This highlights the importance of foundational analytical skills. Despite not having the highest average salaries, these skills appear consistently across Data Analyst job postings.
- **Go** ranks first for average salary ($115,320), but only appears in 27 job postings, ranking 19th for demand. Similarly, **Snowflake** ranks fourth for salary ($112,948) but 12th for demand. In contrast, **SQL** ranks first for demand but 27th for average salary ($97,237). This suggests that specialised skills may offer higher earning potential, while foundational skills provide access to a much larger pool of opportunities.
- **Excel**, **Tableau** and **Power BI** feature prominently in employer demand, with 256, 230 and 110 job postings respectively. 

However, their average salaries are comparatively lower:

    Excel: $87,288
    Tableau: $99,288
    Power BI: $97,431

This suggests that proficiency in commonly used analytical and reporting tools is important, but combining these skills with more specialised technical capabilities could improve earning potential.

### 6. Highest paying regions

This query allowed me to see which regions paid the most for remote data analyst roles. A CASE statement was used to classify countries in to 6 geographical regions.

```SQL
SELECT
    CASE
        -- Africa
        WHEN job_country IN (
            'Algeria', 'Angola', 'Benin', 'Botswana',
            'Burkina Faso', 'Burundi', 'Cabo Verde',
            'Cameroon', 'Central African Republic', 'Chad',
            'Comoros', 'Democratic Republic of the Congo',
            'Republic of the Congo', 'Djibouti', 'Egypt',
            'Equatorial Guinea', 'Eritrea', 'Eswatini',
            'Ethiopia', 'Gabon', 'Gambia', 'Ghana',
            'Guinea', 'Guinea-Bissau', 'Ivory Coast',
            'Kenya', 'Lesotho', 'Liberia', 'Libya',
            'Madagascar', 'Malawi', 'Mali', 'Mauritania',
            'Mauritius', 'Morocco', 'Mozambique', 'Namibia',
            'Niger', 'Nigeria', 'Rwanda',
            'Sao Tome and Principe', 'Senegal', 'Seychelles',
            'Sierra Leone', 'Somalia', 'South Africa',
            'South Sudan', 'Sudan', 'Tanzania', 'Togo',
            'Tunisia', 'Uganda', 'Zambia', 'Zimbabwe'
        ) THEN 'Africa'

        -- Asia
        WHEN job_country IN (
            'Afghanistan', 'Armenia', 'Azerbaijan',
            'Bahrain', 'Bangladesh', 'Bhutan', 'Brunei',
            'Cambodia', 'China', 'Cyprus', 'Georgia',
            'Hong Kong', 'India', 'Indonesia', 'Iran',
            'Iraq', 'Israel', 'Japan', 'Jordan',
            'Kazakhstan', 'Kuwait', 'Kyrgyzstan', 'Laos',
            'Lebanon', 'Macau', 'Malaysia', 'Maldives',
            'Mongolia', 'Myanmar', 'Nepal', 'North Korea',
            'Oman', 'Pakistan', 'Palestine', 'Philippines',
            'Qatar', 'Saudi Arabia', 'Singapore',
            'South Korea', 'Sri Lanka', 'Syria', 'Taiwan',
            'Tajikistan', 'Thailand', 'Timor-Leste',
            'Turkey', 'Turkmenistan', 'United Arab Emirates',
            'Uzbekistan', 'Vietnam', 'Yemen'
        ) THEN 'Asia'

        -- Europe
        WHEN job_country IN (
            'Albania', 'Andorra', 'Austria', 'Belarus',
            'Belgium', 'Bosnia and Herzegovina', 'Bulgaria',
            'Croatia', 'Czech Republic', 'Denmark', 'Estonia',
            'Finland', 'France', 'Germany', 'Greece',
            'Hungary', 'Iceland', 'Ireland', 'Italy',
            'Kosovo', 'Latvia', 'Liechtenstein', 'Lithuania',
            'Luxembourg', 'Malta', 'Moldova', 'Monaco',
            'Montenegro', 'Netherlands', 'North Macedonia',
            'Norway', 'Poland', 'Portugal', 'Romania',
            'Russia', 'San Marino', 'Serbia', 'Slovakia',
            'Slovenia', 'Spain', 'Sweden', 'Switzerland',
            'Ukraine', 'United Kingdom', 'Vatican City'
        ) THEN 'Europe'

        -- North America
        WHEN job_country IN (
            'Antigua and Barbuda', 'Bahamas', 'Barbados',
            'Belize', 'Canada', 'Costa Rica', 'Cuba',
            'Dominica', 'Dominican Republic', 'El Salvador',
            'Grenada', 'Guatemala', 'Haiti', 'Honduras',
            'Jamaica', 'Mexico', 'Nicaragua', 'Panama',
            'Saint Kitts and Nevis', 'Saint Lucia',
            'Saint Vincent and the Grenadines',
            'Trinidad and Tobago', 'United States'
        ) THEN 'North America'

        -- South America
        WHEN job_country IN (
            'Argentina', 'Bolivia', 'Brazil', 'Chile',
            'Colombia', 'Ecuador', 'Guyana', 'Paraguay',
            'Peru', 'Suriname', 'Uruguay', 'Venezuela'
        ) THEN 'South America'

        -- Oceania
        WHEN job_country IN (
            'Australia', 'Fiji', 'Kiribati',
            'Marshall Islands', 'Micronesia', 'Nauru',
            'New Zealand', 'Palau', 'Papua New Guinea',
            'Samoa', 'Solomon Islands', 'Tonga',
            'Tuvalu', 'Vanuatu'
        ) THEN 'Oceania'

        ELSE 'Other / Unknown'
    END AS region,

    COUNT(*) AS total_jobs,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary

FROM 
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY 
    region
ORDER BY 
    avg_salary DESC;
```
![Salaries by Region](assets/9.Salaries_by_region.png)

*Table of the avg salaries for regions around the world*

Here's a breakdown of the avg salaries based on region for Data Analysts in 2023:

- North America accounts for 568 of the 604 jobs in the dataset (approximately 94%). This makes it by far the largest source of Data Analyst opportunities in the analysis. This suggests that the North American market offers significantly more opportunities than the other regions represented.
- Africa has an average salary of $93,511, compared with North America's $94,060. Despite having substantially fewer opportunities (20 compared with 568), the average salaries are remarkably similar. This suggests that African Data Analyst roles in the dataset can offer competitive salaries.
- Within this dataset, Africa and North America demonstrate comparable average salaries for remote Data Analyst positions. However, the substantial difference in job posting volumes and the limited representation of other regions should be considered when interpreting these results.

### 7. Remote vs Non-Remote Salaries

This query had two parts to it. The first query aimed to look at the average non-remote vs remote salaries for a data analyst, and the second query aimed to determine if the average salary for a skill changes based on if the role is remote or not.

Non-remote vs remote salaries:
```SQL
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
```

Non-remote vs remote salaries based on skills:
```SQL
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
```

![Demand for Remote and Non-remote Jobs](assets/6.remote_vs_nonremote_jobs.png)

![Remote and Non-remote Salaries](assets/7.remote_vs_nonremote_avg_salaries.png)

![Top Paying Remote vs Non-remote skills](assets/8.top_paying_remote_vs_nonremote_skills.png)

Here's a breakdown of the remote vs non-remote jobs and salaries for Data Analysts in 2023:

- Remote positions have an average salary of $94,770, compared with $93,765 for non-remote positions. Despite the difference, remote jobs account for only 604 of the 5,463 postings (approximately 11%). This suggests that remote positions offer comparable earning potential, but are considerably less common in this dataset.
- **PySpark** ($208,172), **Bitbucket** ($189,155), **Watson** ($160,515) and **GitLab** ($154,500) have particularly high average salaries in remote positions. This suggests that specialised technical skills, particularly those associated with data engineering, development environments and infrastructure, may be valuable in remote roles.
- Although most skills listed have higher average remote salaries, there are exceptions.

For example:

    Golang: $145,000 remote vs $165,000 in-person.
    Twilio: $127,000 remote vs $150,000 in-person.

This highlights that the relationship between remote work and salary varies depending on the technical skill and potentially the types of roles requiring it.

## What I learned

Through this project, I developed practical experience in SQL and learned how to apply different querying techniques to analyse a real-world dataset.

Some of the key concepts I worked with included:

- **Joins:** Combining multiple tables to connect job postings, companies, and required skills.
- **Common Table Expressions (CTEs):** Breaking complex queries into smaller, more manageable steps.
- **Aggregations:** Using COUNT, AVG, and other aggregate functions to identify trends and patterns.
- **CASE statements:** Categorising countries into geographical regions for comparative analysis.
- **Window functions:** Using RANK() to compare and rank skills based on demand and salary.
- **Filtering and sorting:** Applying WHERE, HAVING, and ORDER BY to refine analytical results.
- **Data analysis:** Using SQL to investigate relationships between job demand, salaries, technical skills, and working arrangements.

An important takeaway was learning how to approach a business question, translate it into a SQL query, and interpret the resulting data.
## Conclusions
### Insights
1. Salary and job diversity: The top 10 salaries range from $184,000 to $650,000, highlighting substantial earning potential. Job titles and employers are also diverse, ranging from Data Analysts to Directors of Analytics, across organisations such as AT&T, SmartAsset and UCLA.

2. Foundational skills dominate demand: SQL, Python and Tableau are among the most frequently requested skills. Excel and Power BI also feature prominently, highlighting the importance of data processing, programming and visualisation capabilities.

3. Specialised technical skills command higher salaries: Cloud platforms and data infrastructure technologies such as Snowflake, Azure, AWS and BigQuery feature among the highest-paying skills, despite having lower demand than foundational tools.

4. Demand and earning potential differ: SQL leads demand with 398 job postings, followed by Excel (256), Python (236) and Tableau (230). However, Go ranks first for average salary ($115,320) with only 27 postings. This suggests a distinction between widely applicable skills and specialised skills associated with higher salaries.

5. Business intelligence tools offer comparable salaries: Tableau, Power BI, Qlik and Looker have relatively similar average salaries. This suggests that broader technical capabilities and data infrastructure knowledge may provide additional earning potential beyond visualisation tools alone.

6. North America dominates the job market, while Africa remains competitive: North America accounts for approximately 94% of the 604 region-classified job postings. However, Africa's average salary ($93,511) is comparable to North America's ($94,060), despite having considerably fewer opportunities.

7. Remote work offers comparable earning potential: Remote positions have a slightly higher average salary ($94,770) than non-remote positions ($93,765), but account for only 11% of all postings. Specialised skills such as PySpark, Bitbucket and GitLab are associated with particularly high remote salaries, although this varies by skill.

The Data Analyst job market places significant emphasis on foundational skills such as SQL, Excel and Python, while specialised expertise in cloud platforms, data infrastructure and programming can offer additional earning potential. North America dominates available opportunities, Africa demonstrates competitive salaries, and remote positions provide comparable earning potential despite being less common.

## Closing Thoughts
This project strengthened my SQL skills and provided valuable insights into the Data Analyst job market, particularly the relationship between skill demand, earning potential and remote work opportunities. The findings highlight the importance of building a strong foundation in widely demanded skills such as SQL, Python and Excel, while developing specialised technical expertise to improve career prospects. Overall, this analysis reinforced the value of continuous learning and adapting to evolving industry demands when pursuing a career in data analytics.
