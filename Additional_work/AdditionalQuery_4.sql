WITH skill_avg_salary AS (
    SELECT
        job_title_short,
        skills,
        ROUND(AVG(salary_year), 0) AS avg_salary_for_skill,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY ROUND(AVG(salary_year), 0) DESC, skills_dim.skills
        ) AS top_salary
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location = 'EU'
        AND salary_year IS NOT NULL
    GROUP BY job_title_short, skills
)

SELECT
    job_title_short,
    skills,
    avg_salary_for_skill,
    demand_count
FROM skill_avg_salary
WHERE top_salary <= 5
ORDER BY job_title_short, avg_salary_for_skill DESC;

/*
Определеине топ 5 навыков по ЗП по начальным специальностям в ЕС
*/;




WITH skill_avg_salary AS (
    SELECT
        job_title_short,
        skills,
        ROUND(AVG(salary_year), 0) AS avg_salary_for_skill,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY ROUND(AVG(salary_year), 0) DESC, skills_dim.skills
        ) AS top_salary
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location = 'USA'
        AND salary_year IS NOT NULL
    GROUP BY job_title_short, skills
)

SELECT
    job_title_short,
    skills,
    avg_salary_for_skill,
    demand_count
FROM skill_avg_salary
WHERE top_salary <= 5
ORDER BY job_title_short, avg_salary_for_skill DESC;


/*
Определеине топ 5 навыков по ЗП по начальным специальностям в США
*/;



WITH skill_avg_salary AS (
    SELECT
        job_title_short,
        skills,
        ROUND(AVG(salary_year), 0) AS avg_salary_for_skill,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY ROUND(AVG(salary_year), 0) DESC, skills_dim.skills
        ) AS top_salary
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        location = 'Russia'
        AND salary_year IS NOT NULL
    GROUP BY job_title_short, skills
)

SELECT
    job_title_short,
    skills,
    avg_salary_for_skill,
    demand_count
FROM skill_avg_salary
WHERE top_salary <= 5
ORDER BY job_title_short, avg_salary_for_skill DESC;



/*
Определеине топ 5 навыков по ЗП в России
*/;


WITH skill_avg_salary AS (
    SELECT
        job_title_short,
        location,
        skills,
        ROUND(AVG(salary_year), 0) AS avg_salary_for_skill,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY location, job_title_short
            ORDER BY ROUND(AVG(salary_year), 0) DESC, skills_dim.skills
        ) AS top_salary
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location IN ('EU', 'USA')
        AND salary_year IS NOT NULL
    GROUP BY location, job_title_short, skills
)

SELECT
    location,
    job_title_short,
    skills,
    avg_salary_for_skill,
    demand_count
FROM skill_avg_salary
WHERE top_salary <= 5
ORDER BY location, job_title_short, avg_salary_for_skill DESC;


/*
Общий запрос без РФ
*/;








WITH skill_avg_salary AS (
    SELECT
        job_title_short,
        location,
        skills,
        ROUND(AVG(salary_year), 0) AS avg_salary_for_skill,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY location, job_title_short
            ORDER BY ROUND(AVG(salary_year), 0) DESC, skills_dim.skills
        ) AS top_salary
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location IN ('EU', 'USA', 'Russia')
        AND salary_year IS NOT NULL
    GROUP BY location, job_title_short, skills
)

SELECT
    location,
    job_title_short,
    skills,
    avg_salary_for_skill,
    demand_count
FROM skill_avg_salary
WHERE top_salary <= 5
ORDER BY location, job_title_short, avg_salary_for_skill DESC;


/*
Общий запрос
*/;