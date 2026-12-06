WITH skill_demand AS (
    SELECT
        job_title_short,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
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
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY job_title_short, demand_count DESC;



/*
Определение топ 5 навыков по спросу для каждой специальности в ЕС
*/;




WITH skill_demand AS (
    SELECT
        job_title_short,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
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
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY job_title_short, demand_count DESC;


/*
Определение топ 5 навыков по спросу для каждой специальности в США
*/;



WITH skill_demand AS (
    SELECT
        job_title_short,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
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
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY job_title_short, demand_count DESC;


/*
Определение топ 5 навыков по спросу в России
*/;




WITH skill_demand AS (
    SELECT
        job_title_short,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location = 'EU'
    GROUP BY job_title_short, skills
)

SELECT
    job_title_short,
    skills,
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY job_title_short, demand_count DESC;


/*
Определение топ 5 навыков по спросу для каждой специальности в ЕС (без учета ЗП)
*/;



WITH skill_demand AS (
    SELECT
        job_title_short,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location = 'USA'
    GROUP BY job_title_short, skills
)

SELECT
    job_title_short,
    skills,
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY job_title_short, demand_count DESC;


/*
Определение топ 5 навыков по спросу для каждой специальности в США (без учета ЗП)
*/;








WITH skill_demand AS (
    SELECT
        job_title_short,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location = 'Russia'
    GROUP BY job_title_short, skills
)

SELECT
    job_title_short,
    skills,
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY job_title_short, demand_count DESC;


/*
Определение топ 5 навыков по спросу по начальным специальностям в России (без учета ЗП)
*/;




WITH skill_demand AS (
    SELECT
        job_title_short,
        location,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY location, job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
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
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY location, job_title_short, demand_count DESC;


/*
Общий запрос без РФ
*/;





WITH skill_demand AS (
    SELECT
        job_title_short,
        location,
        skills,
        COUNT(DISTINCT project.job_id) AS demand_count,
        ROW_NUMBER() OVER(
            PARTITION BY location, job_title_short
            ORDER BY COUNT(DISTINCT project.job_id) DESC, skills_dim.skills
        ) AS top_skills
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location IN ('EU', 'USA', 'Russia')
    GROUP BY location, job_title_short, skills
)

SELECT
    location,
    job_title_short,
    skills,
    demand_count
FROM skill_demand
WHERE top_skills <= 5
ORDER BY location, job_title_short, demand_count DESC;

/*
Общий запрос без учета ЗП
*/;