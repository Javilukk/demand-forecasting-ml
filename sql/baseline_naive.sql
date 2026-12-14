SELECT
    SQRT(
        AVG(
            POWER(
                LN(1 + val.sales) - LN(1 + COALESCE(prev.sales, 0)),
                2
            )
        )
    ) AS rmsle_lag_21,
    COUNT(*) AS val_rows
FROM train AS val
LEFT JOIN train AS prev
    ON prev.store_nbr = val.store_nbr
    AND prev.family = val.family
    AND prev.date = val.date - INTERVAL '21 days'
WHERE val.date BETWEEN '2017-07-31' AND '2017-08-15';