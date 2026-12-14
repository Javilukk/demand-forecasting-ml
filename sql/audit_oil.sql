SELECT
    MIN(date) AS min_date,
    MAX(date) AS max_date,
    COUNT(*) AS total_rows,
    (MAX(date) - MIN(date) + 1) AS calendar_days,
    COUNT(*) FILTER (WHERE dcoilwtico IS NULL) AS null_prices
FROM oil;