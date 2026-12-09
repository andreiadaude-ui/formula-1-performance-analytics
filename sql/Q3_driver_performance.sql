SELECT driver, COUNT(positions_gained) AS comparable_entries,

       ROUND(AVG(positions_gained), 2) AS avg_gain

FROM workspace.f1.race_performance

WHERE positions_gained IS NOT NULL

GROUP BY driver

HAVING COUNT(*) >= 20

ORDER BY avg_gain DESC;