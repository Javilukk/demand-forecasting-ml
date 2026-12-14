SELECT
    MIN(date) AS min_date,
    MAX(date) AS max_date,
    COUNT(DISTINCT date) AS unique_dates,
    (MAX(date) - MIN(date) + 1) AS calendar_days,
    COUNT(DISTINCT store_nbr) AS unique_stores,
    COUNT(DISTINCT family) AS unique_families,
    COUNT(*) FILTER (WHERE sales IS NULL) AS null_sales,
    COUNT(*) FILTER (WHERE sales < 0) AS negative_sales
FROM train;