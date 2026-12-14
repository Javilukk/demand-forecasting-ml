SELECT
    MIN(date) AS min_date,
    MAX(date) AS max_date,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT store_nbr) AS unique_stores,
    COUNT(*) FILTER (WHERE transactions IS NULL) AS null_transactions
FROM transactions;