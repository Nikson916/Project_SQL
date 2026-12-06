# Введение
В этом проекте исследуется рынок вакансий аналитиков данных. Основной фокус на трёх вопросах:
- Самая высокая заработная плата;
- Самые востребованные навыки;
- Пересечение востребованных навыков и высокой заработной платы.

В разделе [Основной Анализ](#основной-анализ) даны ответы на все 5 [вопросов](#вопросы) для вакансии "Аналитик данных" (Data Analyst) на удаленной работе. SQL-запросы приведены в соответствующих разделах с ответами на вопросы и продублированы в папках [Query_1](Query_1), [Query_2](Query_2) и т.д.

[Дополнительная Работа](#дополнительная-работа) также содержит ответы на вопросы по другим вакансиям и странам. Прежде всего этот раздел предназначен для тренировки навыков SQL, Excel и анализа полученных результатов. Все SQL-запросы можно будет найти в папке [Additional_work](Additional_work)

Источник данных [Hugging Face/Luke Barousse](https://huggingface.co/datasets/lukebarousse/data_jobs).

# Вопросы

1. Какая наивысшая заработная плата у аналитиков данных, работающих удалённо?
2. Какие навыки необходимы для работы аналитиком данных удалённо, чтобы получать наибольшую заработную плату?
3. Какие навыки являются самыми востребованными у аналитика данных удалённо?
4. Какие навыки для аналитика данных, работающего удалённо, связаны с наибольшей заработной платой?
5. Какие навыки являются оптимальными для аналитика данных на удалённой работе?

# Инструменты

- MySQL - база данных
- Visual Studio Code - инструмент для программирования
- Excel - визуализация данных

# Основной Анализ

### 1. 10 самых высокооплачиваемых вакансий среди аналитиков данных

Для получения ответа на этот вопрос выведем столбцы ID, наименование компании, полное наименование вакансии и заработную плату.
Отфильтруем данные, оставив только вакансии с названием 'Data Analyst', типом работы из дома и с указанной заработной платой. Отсортируем полученные данные по заработной плате по убыванию и оставим только 10 верхних значений.

Код SQL:

``` sql
SELECT 
    job_id,
    job_title,
    company_dim.name AS company_name,
    salary_year
FROM project
LEFT JOIN company_dim ON project.company_id = company_dim.company_id
WHERE job_title_short = 'Data Analyst' AND location LIKE 'Remote' AND salary_year IS NOT NULL
ORDER BY salary_year DESC
LIMIT 10;
```

![10 самых оплачиваемых вакансий среди аналитиков данных](Query_1/Query_1.png)

*10 самых оплачиваемых вакансий среди аналитиков данных (сделано в Excel)*

Благодаря этому запросу мы можем выяснить, какие компании предлагают наивысшую зарплату по вакансии Data Analyst удалённо.

Выводы:
1) Заметен высокий разброс в заработной плате (от 189 тыс. до 650 тыс. долларов в год).
2) Разнообразие компаний, предлагающих вакансии: ИТ (Meta), здравоохранение (Mantys, Uclahealthcareers), анализ финансов (SmartAsset) и т.д.
3) Разнообразные наименования вакансий, отражающие разные роли и специализации среди аналитиков данных.

### 2. Необходимые навыки для 10 самых высокооплачиваемых вакансий аналитиков данных

Теперь к результату, полученному ранее, добавлю навыки, требуемые в этих вакансиях.

Код SQL:

```sql
WITH top_paying_jobs AS (
    SELECT
            job_id,
            job_title_short,
            salary_year
        FROM project
        WHERE job_title_short = 'Data Analyst' AND location LIKE 'Remote' AND salary_year IS NOT NULL
        ORDER BY salary_year DESC
        LIMIT 10
)
SELECT
    top_paying_jobs.job_id,
    top_paying_jobs.job_title_short,
    top_paying_jobs.salary_year,
    skills_dim.skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id;
```

![Частота упоминания навыков в 10 самых оплачиваемых вакансиях аналитиков данных](Query_2/Query_2.png)

*Частота упоминания навыков в 10 самых оплачиваемых вакансиях аналитиков данных (сделано в Excel)*

На графике указаны навыки, появляющиеся 2 и более раз.

Таблица со всеми навыками
|  skills  | count_skills |
|----------|--------------|
|sql       |   6          |
|python    |   5          |
|tableau   |   5          |
|flow      |   2          |
|r         |   2          |
|azure     |   2          |
|aws       |   2          |
|pandas    |   2          |
|excel     |   2          |
|power bi  |   2          |
|oracle    |   2          |
|snowflake |   2          |
|sheets    |   1          |
|databricks|   1          |
|pyspark   |   1          |
|jupyter   |   1          |
|powerpoint|   1          |
|hadoop    |   1          |
|crystal   |   1          |
|go        |   1          |
|numpy     |   1          |
|gitlab    |   1          |
|sap       |   1          |
|jenkins   |   1          |
|bitbucket |   1          |
|atlassian |   1          |
|jira      |   1          |
|confluence|   1          |

Выводы: самый популярный навык - SQL (встречается 6 раз). Второе и третье места делят Python и Tableau (по 5 раз). Остальные навыки встречаются реже - 1-2 раза, но всё ещё показывают спрос.


### 3. 10 самых популярных навыков для аналитика данных

Теперь выделим 10 самых популярных навыков, необходимых для аналитика данных.

Код SQL:

```sql
SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM project
LEFT JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
LEFT JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Analyst' AND location = 'Remote'
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 10;
```

![10 самых популярных навыков для аналитика данных](Query_3/Query_3.png)

*10 самых популярных навыков для аналитика данных (сделано в Excel)*

Вывод: с большим отрывом лидирует SQL - ключевой инструмент для анализа данных. Следом идут Excel, Python и Tableau. Excel является базовым навыком для аналитиков данных, Python обладает обширной библиотекой для анализа данных, а Tableau используется для визуализации полученных результатов.


### 4. 10 самых высокооплачиваемых навыков аналитика данных

В прошлом вопросе удалось найти навыки, обладающие наивысшим спросом. Теперь необходимо узнать, какие навыки связаны с наивысшей заработной платой.

Код SQL:

```sql
SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(project.salary_year), 0) AS avg_salary_for_skill
FROM skills_dim
LEFT JOIN skills_job_dim ON skills_dim.skill_id = skills_job_dim.skill_id
LEFT JOIN project ON skills_job_dim.job_id = project.job_id
WHERE job_title_short = 'Data Analyst' AND location = 'Remote' AND project.salary_year IS NOT NULL
GROUP BY skills
ORDER BY avg_salary_for_skill DESC
LIMIT 10;
```

![10 самых оплачиваемых навыков для аналитика данных](Query_4/Query_4.png)

*10 самых оплачиваемых навыков для аналитика данных (сделано в Excel)*

Вывод: навыки относятся ко многим областям (большие данные, библиотеки Python, облачные технологии, инструменты машинного обучения и т.д.). Но при этом спрос на подобные навыки достаточно низок. Эти навыки чаще встречаются у специалистов высокого уровня в анализе данных.


### 5. Оптимальные навыки для изучения на аналитика данных

Теперь необходимо определить оптимальный набор навыков для аналитика данных.

Код SQL:

```sql
WITH demand_skills AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM project
    INNER JOIN skills_job_dim ON project.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Data Analyst' AND location = 'Remote' AND project.salary_year IS NOT NULL
    GROUP BY skills_dim.skill_id, skills_dim.skills
), average_salary AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        ROUND(AVG(project.salary_year), 0) AS avg_salary_for_skill
    FROM skills_dim
    INNER JOIN skills_job_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    INNER JOIN project ON skills_job_dim.job_id = project.job_id
    WHERE job_title_short = 'Data Analyst' AND location = 'Remote' AND project.salary_year IS NOT NULL
    GROUP BY skills_dim.skill_id, skills_dim.skills
)

SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    demand_count,
    avg_salary_for_skill
FROM skills_dim
INNER JOIN demand_skills ON skills_dim.skill_id = demand_skills.skill_id
INNER JOIN average_salary ON skills_dim.skill_id = average_salary.skill_id
WHERE demand_count >= 25
ORDER BY avg_salary_for_skill DESC, demand_count DESC
LIMIT 25;
```

![10 самых оптимальных навыков для аналитика данных](Query_5/Query_5.png)

*10 самых оптимальных навыков для аналитика данных (сделано в Excel)*

Таблица со всеми 25 навыками

|   skills   | demand_count | avg_salary_for_skill |
|------------|--------------|----------------------|
|hadoop      |   26         |    $113 449          |
|azure       |   53         |    $105 111          |
|java        |   32         |    $102 018          |
|snowflake   |   69         |    $100 841          |
|go          |   51         |    $99 309           |
|looker      |   65         |    $99 202           |
|oracle      |   68         |    $98 728           |
|aws         |   59         |    $98 165           |
|flow        |   54         |    $97 664           |
|sas         |   109        |    $96 734           |
|python      |   388        |    $95 764           |
|r           |   237        |    $95 279           |
|jira        |   33         |    $94 560           |
|sql         |   701        |    $93 048           |
|tableau     |   404        |    $92 892           |
|spark       |   28         |    $92 191           |
|power bi    |   196        |    $92 156           |
|sheets      |   55         |    $91 046           |
|qlik        |   26         |    $90 062           |
|sharepoint  |   34         |    $89 651           |
|sql server  |   63         |    $87 448           |
|sap         |   38         |    $87 181           |
|vba         |   41         |    $86 971           |
|powerpoint  |   91         |    $86 116           |


Выводы:
1) Языки программирования Python и R имеют достаточно высокий спрос (388 и 237 соответственно). Кроме того, эти навыки обладают ещё и высокой заработной платой ($95 764 и $95 279).
2) Azure, Snowflake и AWS - облачные технологии с достаточно высокими заработными платами ($105 111, $100 841 и $98 165) и значительным спросом (53, 69 и 59 соответственно).
3) Технологии для визуализации данных Tableau и Looker. Tableau показывает высокий спрос, но среднюю заработную плату (спрос 404, заработная плата $92 892). Looker, напротив, показывает средний спрос, но высокую заработную плату (спрос 65, заработная плата $99 202).
4) Среди технологий баз данных SQL показывает крайне высокий спрос и среднюю заработную плату (спрос 701, заработная плата $93 048). Oracle и SQL Server показывают средний спрос (спрос 68 и 63 соответственно), но заметно разную заработную плату ($98 728 и $87 448 соответственно).

# Итоги

По результатам анализа я сделал следующие выводы:
1) Аналитикам данных на удалённой работе предлагается достаточно широкий диапазон заработных плат. Самая высокая достигает 650 тыс. долларов.
2) SQL - один из самых востребованных навыков для аналитиков данных на любых уровнях: и на начальных, и на высоких.
3) Я узнал об узконаправленных навыках, которые связаны с более высокой заработной платой.
4) SQL является одним из ключевых навыков для изучения, так как повышает шансы на получение более высокой заработной платы.

Данный проект позволил мне улучшить свои навыки в работе с такими инструментами, как SQL, Python, Excel и VS Code. Также я лучше стал понимать, какие навыки необходимо изучать аналитику данных.      

# Дополнительная Работа

Больше практики с другими вводными для тренировки в использовании SQL и обучению анализу и подведении выводов из полученных результатов.

Прежде чем делать анализ необходимо выяснить по каким данным их можно провести.

Код SQL:

```sql
SELECT
    location,
    job_title_short,
    COUNT(*) AS count_jobs,
    COUNT(salary_year > 0) AS count_jobs_with_salary
FROM project
GROUP BY location, job_title_short
ORDER BY count_jobs_with_salary DESC;
```
Результат:

|location|job_title_short           |count_jobs|count_jobs_with_salary|
|--------|--------------------------|----------|----------------------|
|USA     |Data Analyst              |54054     |6358                  |
|USA     |Data Scientist            |43601     |4365                  |
|USA     |Data Engineer             |23176     |2955                  | 
|Remote  |Data Scientist            |14534     |1916                  |
|Remote  |Data Engineer             |21261     |1483                  |
|Remote  |Data Analyst              |13331     |1215                  |
|USA     |Senior Data Scientist     |9819      |1031                  |
|USA     |Senior Data Analyst       |9093      |907                   |
|USA     |Senior Data Engineer      |6075      |845                   |
|USA     |Business Analyst          |5553      |560                   |
|Remote  |Senior Data Scientist     |3809      |412                   |
|Remote  |Senior Data Engineer      |6564      |402                   |
|EU      |Data Analyst              |53965     |382                   |
|EU      |Data Engineer             |50774     |352                   |
|EU      |Data Scientist            |41778     |272                   |
|Remote  |Senior Data Analyst       |2352      |220                   |
|EU      |Machine Learning Engineer |4499      |175                   |
|USA     |Software Engineer         |1357      |162                   |
|Remote  |Business Analyst          |2786      |154                   |
|USA     |Machine Learning Engineer |729       |124                   |
|EU      |Senior Data Engineer      |10108     |108                   |
|EU      |Senior Data Scientist     |8139      |92                    |
|EU      |Software Engineer         |14375     |90                    |
|Remote  |Software Engineer         |2918      |83                    |
|EU      |Senior Data Analyst       |6058      |72                    |
|Remote  |Machine Learning Engineer |1480      |66                    |
|EU      |Business Analyst          |13166     |56                    |
|EU      |Cloud Engineer            |4344      |22                    |
|USA     |Cloud Engineer            |294       |22                    |
|Remote  |Cloud Engineer            |571       |12                    |
|Russia  |Data Scientist            |477       |2                     |
|Russia  |Software Engineer         |253       |1                     |
|Russia  |Cloud Engineer            |20        |1                     |
|Russia  |Machine Learning Engineer |214       |0                     |
|Russia  |Senior Data Scientist     |77        |0                     |
|Russia  |Senior Data Analyst       |18        |0                     |
|Russia  |Data Engineer             |1396      |0                     |
|Russia  |Business Analyst          |109       |0                     |
|Russia  |Senior Data Engineer      |131       |0                     |
|Russia  |Data Analyst              |151       |0                     |

Изначально я планировал делать анализ по вакансиям из России, но данных с заработной платной
оказалось слишком мало. Данных с заработной платой было очень много по США и достаточно по
странам входящим в Европеский союз. Было решено делать анализ по этим двум странам и
только начальным специалистам (Data Analyst, Data Engineer и Data Scientist).
Вопросы будут такими же как и в основном разделе:
1) Максимальная заработная плата (топ 5 по каждой вакансии и каждому региону, всего 30)
2) Навыки необходимые для максимальной заработной платы
3) Востребованные навыки (как и в первом запросе всего 30)
4) Навыки связанные с высокой заработной платой (как и в первом запросе всего 30)
5) Оптимальные навыки для изучения

Запросы в SQL будут писаться ниже, но только финальные версии, остальное будет в файлах AdditionalQuery_1 и т.д.

### Первый запрос. Максимальная заработная плата

Код SQL:

```sql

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
```
Результат графиком (не полный, вся информация занесена в xls файлы):

![Максимальная и минимальная заработная плата по ТОП 5 вакансиям с наивысшей заработной платой](Additional_work/AdditionalQuery_1.png)

*Максимальная и минимальная заработная плата по ТОП 5 вакансиям с наивысшей заработной платой (сделано в Excel)*

Таблица:

| job_title_short | location | salary_year |
|-----------------|----------|-------------|
| Data Scientist  | USA      | $960 000    |
| Data Analyst    | USA      | $791 384    |
| Data Scientist  | USA      | $585 000    |
| Data Engineer   | USA      | $525 000    |
| Data Analyst    | USA      | $491 832    |
| Data Scientist  | USA      | $481 712    |
| Data Scientist  | USA      | $450 000    |
| Data Scientist  | USA      | $450 000    |
| Data Analyst    | USA      | $425 040    |
| Data Engineer   | USA      | $425 000    |
| Data Analyst    | USA      | $404 800    |
| Data Engineer   | USA      | $400 000    |
| Data Engineer   | USA      | $390 000    |
| Data Analyst    | USA      | $375 000    |
| Data Engineer   | USA      | $375 000    |
| Data Engineer   | EU       | $249 000    |
| Data Engineer   | EU       | $249 000    |
| Data Analyst    | EU       | $200 000    |
| Data Analyst    | EU       | $200 000    |
| Data Analyst    | EU       | $200 000    |
| Data Analyst    | EU       | $200 000    |
| Data Engineer   | EU       | $200 000    |
| Data Engineer   | EU       | $200 000    |
| Data Engineer   | EU       | $200 000    |
| Data Analyst    | EU       | $199 675    |
| Data Scientist  | EU       | $192 000    |
| Data Scientist  | EU       | $192 000    |
| Data Scientist  | EU       | $191 000    |
| Data Scientist  | EU       | $186 928    |
| Data Scientist  | EU       | $171 121    |


Выводы:
1) Разница между максимальной заработной платой в USA и EU различается в несколько раз
2) Разброс между максимальной и минимальной заработной платой в ТОП 5 вакансиях в USA отличается вплоть до 2 раз, в свою очередь в EU разница не настолько большая.

### Второй запрос. Навыки необходимые для максимальной заработной платы


Код SQL:

```sql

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
```

Результат графиком (Указаны навыки хотя бы с частотой упоминания 2 и более):

![Частота упоминания навыков](Additional_work/AdditionalQuery_2.png)

*Частота упоминания навыков (сделано в Excel)*

Таблица:

| location | job_title_short | skills       | count_skills |
|----------|-----------------|--------------|--------------|
| EU       | Data Analyst    | spark        | 3            |
| EU       | Data Analyst    | github       | 2            |
| EU       | Data Analyst    | python       | 2            |
| EU       | Data Analyst    | c            | 1            |
| EU       | Data Analyst    | java         | 1            |
| EU       | Data Engineer   | spark        | 5            |
| EU       | Data Engineer   | github       | 2            |
| EU       | Data Engineer   | python       | 2            |
| EU       | Data Engineer   | airflow      | 1            |
| EU       | Data Engineer   | aws          | 1            |
| EU       | Data Engineer   | azure        | 1            |
| EU       | Data Engineer   | bash         | 1            |
| EU       | Data Engineer   | go           | 1            |
| EU       | Data Engineer   | hadoop       | 1            |
| EU       | Data Engineer   | kubernetes   | 1            |
| EU       | Data Engineer   | matlab       | 1            |
| EU       | Data Engineer   | nosql        | 1            |
| EU       | Data Engineer   | snowflake    | 1            |
| EU       | Data Scientist  | python       | 4            |
| EU       | Data Scientist  | sql          | 3            |
| EU       | Data Scientist  | aws          | 1            |
| EU       | Data Scientist  | azure        | 1            |
| EU       | Data Scientist  | databricks   | 1            |
| EU       | Data Scientist  | pyspark      | 1            |
| EU       | Data Scientist  | r            | 1            |
| EU       | Data Scientist  | snowflake    | 1            |
| EU       | Data Scientist  | spark        | 1            |
| EU       | Data Scientist  | tableau      | 1            |
| USA      | Data Analyst    | excel        | 3            |
| USA      | Data Analyst    | tableau      | 3            |
| USA      | Data Analyst    | python       | 2            |
| USA      | Data Analyst    | r            | 2            |
| USA      | Data Analyst    | sql          | 2            |
| USA      | Data Analyst    | airflow      | 1            |
| USA      | Data Analyst    | go           | 1            |
| USA      | Data Analyst    | looker       | 1            |
| USA      | Data Analyst    | matlab       | 1            |
| USA      | Data Analyst    | power bi     | 1            |
| USA      | Data Analyst    | sas          | 1            |
| USA      | Data Analyst    | spark        | 1            |
| USA      | Data Analyst    | vba          | 1            |
| USA      | Data Engineer   | python       | 5            |
| USA      | Data Engineer   | c++          | 1            |
| USA      | Data Engineer   | databricks   | 1            |
| USA      | Data Engineer   | excel        | 1            |
| USA      | Data Engineer   | flow         | 1            |
| USA      | Data Engineer   | git          | 1            |
| USA      | Data Engineer   | go           | 1            |
| USA      | Data Engineer   | kafka        | 1            |
| USA      | Data Engineer   | linux        | 1            |
| USA      | Data Engineer   | nosql        | 1            |
| USA      | Data Engineer   | pyspark      | 1            |
| USA      | Data Engineer   | azure        | 1            |
| USA      | Data Engineer   | spark        | 1            |
| USA      | Data Engineer   | sql          | 1            |
| USA      | Data Scientist  | python       | 3            |
| USA      | Data Scientist  | r            | 3            |
| USA      | Data Scientist  | excel        | 2            |
| USA      | Data Scientist  | sql          | 2            |
| USA      | Data Scientist  | c            | 1            |
| USA      | Data Scientist  | c++          | 1            |
| USA      | Data Scientist  | java         | 1            |
| USA      | Data Scientist  | looker       | 1            |
| USA      | Data Scientist  | spark        | 1            |



Выводы:
1) Python является самым востребованным навыком как в USA так и в EU. SQL достаточно востребован среди Data Scientist и Data Analyst, но только в USA
2) В EU достаточно востребованы навыки Github и Spark, а в USA в Excel.


### Третий запрос. Востребованные навыки.


Код SQL:

```sql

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
```

Результат графиком (Указаны навыки хотя бы с частотой упоминания 2 и более):

![Востребованные навыки](Additional_work/AdditionalQuery_3.png)

*Востребованные навыки (сделано в Excel)*

Таблица:

| location | job_title_short | skills   | demand_count |
|----------|-----------------|----------|--------------|
| EU       | Data Analyst    | sql      | 189          |
| EU       | Data Analyst    | python   | 138          |
| EU       | Data Analyst    | tableau  | 98           |
| EU       | Data Analyst    | excel    | 84           |
| EU       | Data Analyst    | power bi | 59           |
| EU       | Data Engineer   | python   | 224          |
| EU       | Data Engineer   | sql      | 224          |
| EU       | Data Engineer   | spark    | 157          |
| EU       | Data Engineer   | aws      | 139          |
| EU       | Data Engineer   | azure    | 106          |
| EU       | Data Scientist  | python   | 176          |
| EU       | Data Scientist  | sql      | 119          |
| EU       | Data Scientist  | r        | 56           |
| EU       | Data Scientist  | spark    | 48           |
| EU       | Data Scientist  | tableau  | 46           |
| USA      | Data Analyst    | sql      | 3221         |
| USA      | Data Analyst    | excel    | 2639         |
| USA      | Data Analyst    | tableau  | 1795         |
| USA      | Data Analyst    | python   | 1737         |
| USA      | Data Analyst    | power bi | 1048         |
| USA      | Data Engineer   | sql      | 2021         |
| USA      | Data Engineer   | python   | 1936         |
| USA      | Data Engineer   | aws      | 1307         |
| USA      | Data Engineer   | spark    | 952          |
| USA      | Data Engineer   | azure    | 901          |
| USA      | Data Scientist  | python   | 3125         |
| USA      | Data Scientist  | sql      | 2273         |
| USA      | Data Scientist  | r        | 1909         |
| USA      | Data Scientist  | tableau  | 899          |
| USA      | Data Scientist  | aws      | 674          |


Выводы:
1) Python и SQL являются самыми востребованным навыками вне зависимости от специальности или локации.
2) Tableua востребован среди Data Analyst и Data Scientist.
3) Azure среди Data Engineer.
4) Excel и Power Bi среди Data Analyst.



### Четвертый запрос. Навыки связанные с высокой заработной платой.


Код SQL:

```sql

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
```

Таблица:

| location | job_title_short | skills         | avg_salary_for_skill | demand_count |
|----------|-----------------|----------------|----------------------|--------------|
| EU       | Data Analyst    | c              | 200000               | 1            |
| EU       | Data Analyst    | terraform      | 165101               | 2            |
| EU       | Data Analyst    | mongo          | 165000               | 1            |
| EU       | Data Analyst    | unify          | 163782               | 1            |
| EU       | Data Analyst    | smartsheet     | 155000               | 1            |
| EU       | Data Engineer   | matlab         | 148387               | 2            |
| EU       | Data Engineer   | aurora         | 147500               | 2            |
| EU       | Data Engineer   | couchdb        | 147500               | 1            |
| EU       | Data Engineer   | dynamodb       | 147500               | 4            |
| EU       | Data Engineer   | golang         | 147500               | 1            |
| EU       | Data Scientist  | bitbucket      | 171121               | 1            |
| EU       | Data Scientist  | c              | 162040               | 3            |
| EU       | Data Scientist  | cassandra      | 157500               | 1            |
| EU       | Data Scientist  | django         | 157500               | 1            |
| EU       | Data Scientist  | dplyr          | 157500               | 1            |
| USA      | Data Analyst    | mxnet          | 198000               | 1            |
| USA      | Data Analyst    | dplyr          | 196250               | 2            |
| USA      | Data Analyst    | rust           | 179000               | 1            |
| USA      | Data Analyst    | solidity       | 179000               | 1            |
| USA      | Data Analyst    | hugging face   | 175000               | 1            |
| USA      | Data Engineer   | node           | 197447               | 16           |
| USA      | Data Engineer   | macos          | 172000               | 2            |
| USA      | Data Engineer   | rust           | 167746               | 6            |
| USA      | Data Engineer   | asana          | 166000               | 2            |
| USA      | Data Engineer   | zoom           | 156446               | 7            |
| USA      | Data Scientist  | asana          | 276400               | 5            |
| USA      | Data Scientist  | solidity       | 194500               | 3            |
| USA      | Data Scientist  | codecommit     | 191900               | 1            |
| USA      | Data Scientist  | ruby on rails  | 190333               | 3            |
| USA      | Data Scientist  | elixir         | 189971               | 1            |


Выводы: Хоть эти навыки и показывают высокую среднюю заработную плату, большая часть из них встречается достаточно редко (1-2 раза с несколькими исключения в виде node, zoom, rust, dynamodb и т.д.), поэтому сложно сказать насколько подобные навыки могут гарантировать такую заработную плату.



### Пятый запрос. Оптимальные навыки для изучения.


Код SQL:

```sql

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
    HAVING demand_count >= 25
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
```

Результат графиком (не полный, смотрите таблицу или xls файл чтоб увидеть все значения):

![Оптимальные навыки для изучения](Additional_work/AdditionalQuery_5.png)

*Оптимальные навыки для изучения (сделано в Excel)*

Таблица:

| location | job_title_short | skills     | avg_salary_for_skill | demand_count |
|----------|-----------------|------------|----------------------|--------------|
| EU       | Data Analyst    | spark      | 113239               | 39           |
| EU       | Data Analyst    | azure      | 112561               | 46           |
| EU       | Data Analyst    | looker     | 99441                | 34           |
| EU       | Data Analyst    | python     | 95188                | 138          |
| EU       | Data Analyst    | sql        | 94661                | 189          |
| EU       | Data Engineer   | snowflake  | 129710               | 43           |
| EU       | Data Engineer   | pyspark    | 127421               | 25           |
| EU       | Data Engineer   | go         | 127307               | 27           |
| EU       | Data Engineer   | airflow    | 124648               | 75           |
| EU       | Data Engineer   | bigquery   | 122988               | 34           |
| EU       | Data Scientist  | aws        | 136878               | 35           |
| EU       | Data Scientist  | pandas     | 124863               | 29           |
| EU       | Data Scientist  | azure      | 123418               | 35           |
| EU       | Data Scientist  | tableau    | 123245               | 46           |
| EU       | Data Scientist  | tensorflow | 121072               | 35           |
| USA      | Data Analyst    | kafka      | 120019               | 27           |
| USA      | Data Analyst    | airflow    | 117831               | 44           |
| USA      | Data Analyst    | perl       | 110604               | 31           |
| USA      | Data Analyst    | spark      | 110301               | 110          |
| USA      | Data Analyst    | pyspark    | 109733               | 38           |
| USA      | Data Engineer   | mongo      | 154572               | 99           |
| USA      | Data Engineer   | cassandra  | 143877               | 197          |
| USA      | Data Engineer   | c++        | 142508               | 94           |
| USA      | Data Engineer   | scala      | 141913               | 491          |
| USA      | Data Engineer   | kafka      | 141743               | 519          |
| USA      | Data Scientist  | express    | 167839               | 65           |
| USA      | Data Scientist  | airflow    | 154841               | 97           |
| USA      | Data Scientist  | looker     | 154810               | 93           |
| USA      | Data Scientist  | neo4j      | 154287               | 32           |
| USA      | Data Scientist  | bigquery   | 148351               | 72           |


Выводы:
1) Навыки Data Analyst показывают наименьшую заработную плату как в EU так и в USA.
2) Навыки Data Scientist наоборот показывают наивысшуюб заработную плату. При этом разница в заработной  плате между Data Engineer и Data Scientist небольшая.
3) Разброс в заработных платах между специалистами в EU достаточно небольшой, а в USA составляет вплоть до 1.5 раз. 