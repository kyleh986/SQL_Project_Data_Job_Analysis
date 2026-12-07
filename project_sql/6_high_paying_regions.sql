/*
Question: What regions have the highest paying jobs?
- Look at the average salary.
- Bin the results by region: North America, South America, Europe, Africa, Asia, Oceania
*/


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

FROM job_postings_fact

WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE

GROUP BY region

ORDER BY avg_salary DESC;
