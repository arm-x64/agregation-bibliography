WITH candidate_groups (
    candidate_work,
    book_ids
) AS (
    VALUES
        (
            'Rouvière — Petit guide de calcul différentiel',
            ARRAY[
                147,1025,1119,1401,1458,1474,1524,1628,
                1983,2247,2319,2970,
                470,919,1309,1754,1906,2050,3053,3079,3125
            ]::BIGINT[]
        ),
        (
            'Gourdon — Les maths en tête Analyse',
            ARRAY[
                457,1101,1117,1132,1453,1468,1507,1614,
                1723,1762,1896,2042,2242,2439,2942,3030,
                3069,2720,3028,3119
            ]::BIGINT[]
        ),
        (
            'Gourdon — Les maths en tête Algèbre',
            ARRAY[
                1100,1112,1131,1469,1508,1613,1763,
                1895,2041,2232,2438,2937,3029,3068,
                2719,3091
            ]::BIGINT[]
        ),
        (
            'Francinou, Gianella, Nicolas — Analyse 1',
            ARRAY[
                74,1450,1466,1503,1558,1611,1747,2046,
                692,1218,2026,3019
            ]::BIGINT[]
        ),
        (
            'Francinou, Gianella, Nicolas — Analyse 2',
            ARRAY[
                75,1504,1748,2047,
                693,1220,2027,3020
            ]::BIGINT[]
        ),
        (
            'Francinou, Gianella, Nicolas — Analyse 3',
            ARRAY[
                76,1452,1506,1749,2048,
                694,2028
            ]::BIGINT[]
        ),
        (
            'Francinou, Gianella, Nicolas — Algèbre 1',
            ARRAY[
                71,1465,1501,1608,1751,2043,
                689,1216,2023,2691,3018
            ]::BIGINT[]
        ),
        (
            'Francinou, Gianella, Nicolas — Algèbre 2',
            ARRAY[
                72,1502,1556,1609,1752,2044,
                690,1217,2024
            ]::BIGINT[]
        ),
        (
            'Francinou, Gianella, Nicolas — Algèbre 3',
            ARRAY[
                73,1557,1610,1753,2045,
                691,1219,2025
            ]::BIGINT[]
        ),
        (
            'Hirsch, Lacombe — Éléments d’analyse fonctionnelle',
            ARRAY[
                752,1244,1355,1455,1512,1617,
                2245,2348,2966,3032,1758,2744
            ]::BIGINT[]
        ),
        (
            'Rudin — Analyse réelle et complexe',
            ARRAY[
                149,922,1354,1394,1526,1629,
                1727,2364,2871,1310,1745,3055
            ]::BIGINT[]
        ),
        (
            'Briane, Pagès — Théorie de l’intégration',
            ARRAY[
                1487,1593,2243,2330,2969,
                31,448,3006,570,2601
            ]::BIGINT[]
        ),
        (
            'Zavidovique — Un max de maths',
            ARRAY[
                176,1636,1732,2320,
                987,1136,2933,1987,3065
            ]::BIGINT[]
        ),
        (
            'Rombaldi — Analyse matricielle',
            ARRAY[
                144,912,1024,1899,2868,
                468,2489
            ]::BIGINT[]
        ),
        (
            'Denis Serre — Les matrices',
            ARRAY[
                1353,1528,3164,
                944,1316,2974
            ]::BIGINT[]
        ),
        (
            'Dehornoy — Mathématiques de l’informatique',
            ARRAY[
                197,2648,1552,1814
            ]::BIGINT[]
        )
)
 
SELECT
    g.candidate_work,
    b.book_id,
    b.title,
    b.subtitle,
    b.authors,
    b.publisher,
    b.publication_year,
    b.edition_label,
    b.volume,
    b."language",
    b.isbn,
    b.subject,
    b.notes,
 
    COUNT(*) OVER (
        PARTITION BY g.candidate_work
    ) AS group_size
 
FROM candidate_groups AS g
INNER JOIN public.book AS b
    ON b.book_id = ANY(g.book_ids)
 
ORDER BY
    g.candidate_work,
    b.publication_year NULLS LAST,
    b.edition_label NULLS LAST,
    b.book_id;