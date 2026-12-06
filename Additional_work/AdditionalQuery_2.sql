WITH job_count AS (
    SELECT
        project.job_id,
        project.job_title_short,
        ROW_NUMBER() OVER (
                PARTITION BY project.job_title_short
                ORDER BY salary_year DESC, project.job_id ASC
            ) AS top_jobs
    FROM project
    WHERE
        job_title_short LIKE 'Data%'
        AND location = 'EU'
        AND salary_year IS NOT NULL
        AND EXISTS (
            SELECT 1 FROM skills_job_dim
            WHERE skills_job_dim.job_id = project.job_id
    )
)

SELECT
    job_count.job_title_short,
    skills_dim.skills,
    COUNT(DISTINCT job_count.job_id) AS count_skills
FROM job_count 
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_count.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE top_jobs <= 5
GROUP BY job_count.job_title_short, skills_dim.skills
ORDER BY job_count.job_title_short, count_skills DESC;


/*
В коде из основного файла (Query_2) учитывались вакансии где не указан не один навык
Из-за этого условно выбиралось 10 вакансий, но если 2 были без указанных навыков
учитывало только навыки оставшихся 8.
В этом запросе учитываются только вакансии где указан хотя бы один навык,
если у вакансии не указаны навыки она не учитывается.
К сути запроса:
Выясняем какие навыки необходимы для наивысшей заработной платы
по вакансиям аналитиков начального уровня в ЕС (топ 5 по каждой специальности)
*/;


WITH job_count AS (
    SELECT
        project.job_id,
        project.job_title_short,
        ROW_NUMBER() OVER (
                PARTITION BY project.job_title_short
                ORDER BY salary_year DESC, project.job_id ASC
            ) AS top_jobs
    FROM project
    WHERE
        job_title_short LIKE 'Data%'
        AND location = 'USA'
        AND salary_year IS NOT NULL
        AND EXISTS (
            SELECT 1 FROM skills_job_dim
            WHERE skills_job_dim.job_id = project.job_id
    )
)

SELECT
    job_count.job_title_short,
    skills_dim.skills,
    COUNT(DISTINCT job_count.job_id) AS count_skills
FROM job_count 
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_count.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE top_jobs <= 5
GROUP BY job_count.job_title_short, skills_dim.skills
ORDER BY job_count.job_title_short, count_skills DESC;

/*Выясняем какие навыки необходимы для наивысшей заработной платы
по вакансиям аналитиков начального уровня в США*/;


WITH job_count AS (
    SELECT
        project.job_id,
        project.job_title_short,
        ROW_NUMBER() OVER (
                PARTITION BY project.job_title_short
                ORDER BY salary_year DESC, project.job_id ASC
            ) AS top_jobs
    FROM project
    WHERE
        location = 'Russia'
        AND salary_year IS NOT NULL
        AND EXISTS (
            SELECT 1 FROM skills_job_dim
            WHERE skills_job_dim.job_id = project.job_id
    )
)

SELECT
    job_count.job_title_short,
    skills_dim.skills,
    COUNT(DISTINCT job_count.job_id) AS count_skills
FROM job_count 
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_count.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE top_jobs <= 5
GROUP BY job_count.job_title_short, skills_dim.skills
ORDER BY job_count.job_title_short, count_skills DESC;

/*Выясняем какие навыки необходимы для наивысшей заработной платы по вакансиям в России*/;



WITH job_count AS (
    SELECT
        job_id,
        location,
        job_title_short,
        ROW_NUMBER() OVER (
                PARTITION BY location, job_title_short
                ORDER BY salary_year DESC, job_id ASC
            ) AS top_jobs
    FROM project
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location IN ('EU', 'USA')
        AND salary_year IS NOT NULL
        AND EXISTS (
            SELECT 1 FROM skills_job_dim
            WHERE skills_job_dim.job_id = project.job_id
    )
)

SELECT
    job_count.location,
    job_count.job_title_short,
    skills_dim.skills,
    COUNT(DISTINCT job_count.job_id) AS count_skills
FROM job_count 
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_count.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE top_jobs <= 5
GROUP BY job_count.location, job_count.job_title_short, skills_dim.skills
ORDER BY job_count.location, job_count.job_title_short, count_skills DESC;


/*
Общий запрос с EU и USA
*/;



WITH job_count AS (
    SELECT
        job_id,
        location,
        job_title_short,
        ROW_NUMBER() OVER (
                PARTITION BY location, job_title_short
                ORDER BY salary_year DESC, job_id ASC
            ) AS top_jobs
    FROM project
    WHERE
        job_title_short IN ('Data Engineer', 'Data Scientist', 'Data Analyst')
        AND location IN ('EU', 'USA', 'Russia')
        AND salary_year IS NOT NULL
        AND EXISTS (
            SELECT 1 FROM skills_job_dim
            WHERE skills_job_dim.job_id = project.job_id
    )
)

SELECT
    job_count.location,
    job_count.job_title_short,
    skills_dim.skills,
    COUNT(DISTINCT job_count.job_id) AS count_skills
FROM job_count 
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_count.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE top_jobs <= 5
GROUP BY job_count.location, job_count.job_title_short, skills_dim.skills
ORDER BY job_count.location, job_count.job_title_short, count_skills DESC;


/*
Общий запрос со всеми 3 локациями
*/;