
SELECT
    location,
    job_title_short,
    COUNT(*) AS count_jobs,
    COUNT(salary_year>0) AS count_jobs_with_salary
FROM project
GROUP BY location, job_title_short
ORDER BY count_jobs_with_salary DESC;

/*
Выясняем сколько вакансий без указания ЗП и с указаннием ЗП по регионам поиска и наименованию вакансий
По России есть всего 4 вакансии с указанной ЗП, слишком мало для подсчёта (будет делаться просто так)
По США и ЕС данных достаточно, буду исследовать начальные позиции аналитиков
(Data Analyst, Data Engineer, Data Scientist).
*/;

SELECT 
    job_title,
    job_title_short,
    company_dim.name AS company_name,
    salary_year
FROM project
LEFT JOIN company_dim ON project.company_id = company_dim.company_id
WHERE job_title_short LIKE 'Data%' AND location LIKE 'EU' AND salary_year IS NOT NULL
ORDER BY salary_year DESC
LIMIT 15;

/* Ищу данные по аналитикам начального уровня в ЕС */;


SELECT 
    job_title,
    job_title_short,
    company_dim.name AS company_name,
    salary_year
FROM project
LEFT JOIN company_dim ON project.company_id = company_dim.company_id
WHERE job_title_short LIKE 'Data%' AND location LIKE 'USA' AND salary_year IS NOT NULL
ORDER BY salary_year DESC
LIMIT 15;

/* Ищу данные по аналитикам начального уровня в США */;



SELECT 
    job_title,
    job_title_short,
    company_dim.name AS company_name,
    salary_year
FROM project
LEFT JOIN company_dim ON project.company_id = company_dim.company_id
WHERE location LIKE 'Russia' AND salary_year IS NOT NULL
ORDER BY salary_year DESC;

/* Ищу данные по всем аналитикам в России */;



WITH eu_da_top_jobs AS (
    SELECT
        project.job_id,
        project.job_title,
        project.job_title_short,
        company_dim.name AS company_name,
        project.salary_year
    FROM project
    LEFT JOIN company_dim ON project.company_id = company_dim.company_id
    WHERE job_title_short LIKE 'Data Analyst' AND location LIKE 'EU' AND salary_year IS NOT NULL
    ORDER BY salary_year DESC
    LIMIT 5
), eu_de_top_jobs AS (
    SELECT
        project.job_id,
        project.job_title,
        project.job_title_short,
        company_dim.name AS company_name,
        project.salary_year
    FROM project
    LEFT JOIN company_dim ON project.company_id = company_dim.company_id
    WHERE job_title_short LIKE 'Data Engineer' AND location LIKE 'EU' AND salary_year IS NOT NULL
    ORDER BY salary_year DESC
    LIMIT 5
), eu_ds_top_jobs AS (
    SELECT
        project.job_id,
        project.job_title,
        project.job_title_short,
        company_dim.name AS company_name,
        project.salary_year
    FROM project
    LEFT JOIN company_dim ON project.company_id = company_dim.company_id
    WHERE job_title_short LIKE 'Data Scientist' AND location LIKE 'EU' AND salary_year IS NOT NULL
    ORDER BY salary_year DESC
    LIMIT 5
)

SELECT 
    project.job_id,
    project.job_title,
    project.job_title_short,
    company_dim.name AS company_name,
    project.salary_year
FROM project
LEFT JOIN company_dim ON project.company_id = company_dim.company_id
LEFT JOIN eu_ds_top_jobs ON eu_ds_top_jobs.job_id = project.job_id
LEFT JOIN eu_da_top_jobs ON eu_da_top_jobs.job_id = project.job_id
LEFT JOIN eu_de_top_jobs ON eu_de_top_jobs.job_id = project.job_id
WHERE
    project.job_id IN (eu_ds_top_jobs.job_id) OR
    project.job_id IN (eu_da_top_jobs.job_id) OR
    project.job_id IN (eu_de_top_jobs.job_id)
ORDER BY project.salary_year DESC;

/*
Ищу данные топ 5 аналитиков по каждой специальности, всего 15 вакансий (ЕС)
*/;



WITH usa_da_top_jobs AS (
    SELECT
        project.job_id,
        project.job_title,
        project.job_title_short,
        company_dim.name AS company_name,
        project.salary_year
    FROM project
    LEFT JOIN company_dim ON project.company_id = company_dim.company_id
    WHERE job_title_short LIKE 'Data Analyst' AND location LIKE 'USA' AND salary_year IS NOT NULL
    ORDER BY salary_year DESC
    LIMIT 5
), usa_de_top_jobs AS (
    SELECT
        project.job_id,
        project.job_title,
        project.job_title_short,
        company_dim.name AS company_name,
        project.salary_year
    FROM project
    LEFT JOIN company_dim ON project.company_id = company_dim.company_id
    WHERE job_title_short LIKE 'Data Engineer' AND location LIKE 'USA' AND salary_year IS NOT NULL
    ORDER BY salary_year DESC
    LIMIT 5
), usa_ds_top_jobs AS (
    SELECT
        project.job_id,
        project.job_title,
        project.job_title_short,
        company_dim.name AS company_name,
        project.salary_year
    FROM project
    LEFT JOIN company_dim ON project.company_id = company_dim.company_id
    WHERE job_title_short LIKE 'Data Scientist' AND location LIKE 'USA' AND salary_year IS NOT NULL
    ORDER BY salary_year DESC
    LIMIT 5
)

SELECT 
    project.job_id,
    project.job_title,
    project.job_title_short,
    company_dim.name AS company_name,
    project.salary_year
FROM project
LEFT JOIN company_dim ON project.company_id = company_dim.company_id
LEFT JOIN usa_ds_top_jobs ON usa_ds_top_jobs.job_id = project.job_id
LEFT JOIN usa_da_top_jobs ON usa_da_top_jobs.job_id = project.job_id
LEFT JOIN usa_de_top_jobs ON usa_de_top_jobs.job_id = project.job_id
WHERE
    project.job_id IN (usa_ds_top_jobs.job_id) OR
    project.job_id IN (usa_da_top_jobs.job_id) OR
    project.job_id IN (usa_de_top_jobs.job_id)
ORDER BY project.salary_year DESC;

/*
Ищу данные топ 5 аналитиков по каждой специальности, всего 15 вакансий (США)
*/;




WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        job_title_short,
        company_dim.name AS company_name,
        salary_year,
        location,
        ROW_NUMBER() OVER (
            PARTITION BY location, job_title_short
            ORDER BY salary_year DESC
        ) AS top_job
    FROM project
    LEFT JOIN company_dim ON project.company_id = company_dim.company_id
    WHERE
        job_title_short IN ('Data Analyst', 'Data Engineer', 'Data Scientist')
        AND location IN ('EU', 'USA')
        AND salary_year IS NOT NULL
)

SELECT
    job_id,
    job_title,
    job_title_short,
    company_name,
    location,
    salary_year
FROM top_paying_jobs
WHERE top_job <= 5
ORDER BY salary_year DESC;


/*
Изучил PARTITION, сложил два верхних запроса в один
Достаёт 5 вакансий с наивысшей ЗП по специальности и местоположению (всего 30 вакансий)
*/;