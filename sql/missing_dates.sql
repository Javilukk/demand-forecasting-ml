SELECT generate_series(
        (SELECT MIN(date) FROM train),
        (SELECT MAX(date) FROM train),
        INTERVAL '1 day' 
    )::date AS date_series
EXCEPT
SELECT DISTINCT date FROM train
order by date_series;