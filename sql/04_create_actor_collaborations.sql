-- Autor: [Daniel Augusto Eller]
-- Data: 15/09/2025
-- Descrição: Este script realiza uma análise avançada para identificar as duplas de atores
-- que mais colaboraram em diferentes títulos do catálogo.

DROP TABLE IF EXISTS top_actor_collaborations;

CREATE TABLE top_actor_collaborations AS
WITH RECURSIVE SplitCast AS (
    SELECT
        show_id,
        TRIM(UNNEST(STRING_TO_ARRAY(cast_members, ','))) AS actor
    FROM
        titles_clean
    WHERE
        cast_members IS NOT NULL AND cast_members != ''
),
ActorPairs AS (
    SELECT
        a1.actor AS actor1,
        a2.actor AS actor2,
        a1.show_id
    FROM
        SplitCast a1
    JOIN
        SplitCast a2 ON a1.show_id = a2.show_id AND a1.actor < a2.actor 
)
SELECT
    actor1,
    actor2,
    COUNT(DISTINCT show_id) AS collaborations
FROM
    ActorPairs
GROUP BY
    actor1,
    actor2
ORDER BY
    collaborations DESC
LIMIT 10; -- Limita o resultado final aos 10 pares com mais colaborações.