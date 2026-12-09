SELECT constructor, COUNT(avg_pit_seconds) AS entries_with_data,

       ROUND(AVG(avg_pit_seconds), 2) AS mean_seconds

FROM workspace.f1.race_performance

WHERE avg_pit_seconds IS NOT NULL

GROUP BY constructor

HAVING COUNT(avg_pit_seconds) >= 20

ORDER BY mean_seconds;