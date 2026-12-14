-- 1. Distribución por tipo de feriado y cuántos fueron transferidos
SELECT
    type,
    transferred,
    COUNT(*) AS total_rows
FROM holidays_events
GROUP BY type, transferred
ORDER BY total_rows DESC;

-- 2. Revisar si hay fechas duplicadas en la tabla
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT date) AS unique_dates
FROM holidays_events;