# Write your MySQL query statement below
SELECT id
FROM (
    SELECT
        id,
        temperature,
        LAG(temperature) OVER (ORDER BY recordDate) AS prev_temp,
        DATEDIFF(recordDate, LAG(recordDate) OVER (ORDER BY recordDate)) AS day_diff
    FROM Weather
) AS ordered_weather
WHERE temperature > prev_temp
  AND day_diff = 1;