-- Autor: [Daniel Augusto Eller]
-- Data: 15/09/2025
-- Descrição: Este script normaliza a coluna 'genres', criando uma tabela de associação
-- entre títulos e gêneros (um título pode ter vários gêneros).

DROP TABLE IF EXISTS titles_by_genre;
CREATE TABLE titles_by_genre AS
SELECT
    show_id,
    TRIM(UNNEST(STRING_TO_ARRAY(genres, ','))) AS genre
FROM
    titles_clean;