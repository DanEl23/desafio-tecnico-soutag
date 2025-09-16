-- Autor: [Daniel Augusto Eller]
-- Data: 15/09/2025
-- Descrição: Este script realiza a limpeza e padronização inicial da tabela raw_titles,
-- criando a tabela principal de análise, titles_clean.

DROP TABLE IF EXISTS titles_clean;

CREATE TABLE titles_clean AS
WITH titles_cleaned_pre AS (
    SELECT
        show_id,
        type,
        title,
        director,
        "cast" AS cast_members,
        country,
        date_added,
        release_year,
        rating,
        duration,
        listed_in,
        description
    FROM
        raw_titles 
)
SELECT
    show_id,
    LOWER(type) AS type,
    title,
    director,
    cast_members,

    COALESCE(country, 'Unknown') AS country,

    CAST(TRIM(date_added) AS DATE) AS date_added,
    MAKE_DATE(CAST(release_year AS INTEGER), 1, 1) AS release_date,

    COALESCE(NULLIF(rating, ''), 'not_rated') AS rating,

    CAST(REGEXP_REPLACE(duration, '\D', '', 'g') AS INTEGER) AS duration_value,
    
    CASE
        WHEN duration LIKE '%Season%' THEN 'season'
        WHEN duration LIKE '%Min%' THEN 'minute'
        ELSE NULL
    END AS duration_unit,

    listed_in AS genres,
    description
FROM
    titles_cleaned_pre;