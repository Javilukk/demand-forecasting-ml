DROP TABLE IF EXISTS features_baseline;

CREATE TABLE features_baseline AS
SELECT
    t.date,
    t.store_nbr,
    t.family,
    t.sales,
    t.onpromotion,
    s.city,
    s.state,
    s.type AS store_type,
    s.cluster,
EXTRACT(DOW FROM t.date) AS day_of_week,
    EXTRACT(DAY FROM t.date) AS day_of_month,
    EXTRACT(MONTH FROM t.date) AS month,
    AVG(t.sales) OVER (
        PARTITION BY t.store_nbr, t.family
        ORDER BY t.date
        RANGE BETWEEN INTERVAL '22 days' PRECEDING AND INTERVAL '16 days' PRECEDING
    ) AS rolling_mean_7,
    AVG(t.sales) OVER (
        PARTITION BY t.store_nbr, t.family
        ORDER BY t.date
        RANGE BETWEEN INTERVAL '29 days' PRECEDING AND INTERVAL '16 days' PRECEDING
    ) AS rolling_mean_14
FROM train AS t
LEFT JOIN stores AS s
    ON t.store_nbr = s.store_nbr;

-- Verificación de integridad 
SELECT COUNT(*) AS total_rows FROM features_baseline;  
