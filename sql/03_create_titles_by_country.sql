-- Autor: [Daniel Augusto Eller]
-- Data: 15/09/2025
-- Descrição: Este script normaliza a coluna 'country', criando uma tabela de associação
-- entre títulos e países (um título pode ser produzido por vários países).

DROP TABLE IF EXISTS titles_by_country;
CREATE TABLE titles_by_country AS
SELECT
    show_id,
    TRIM(UNNEST(STRING_TO_ARRAY(country, ','))) AS country
FROM
    titles_clean
WHERE
    country != 'Unknown';