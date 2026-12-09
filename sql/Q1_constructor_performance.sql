SELECT constructor, COUNT(*) AS race_entries,

       SUM(points) AS race_points, SUM(win) AS wins,

       ROUND(AVG(points), 2) AS points_per_entry

FROM workspace.f1.race_performance

GROUP BY constructor

HAVING COUNT(*) >= 20

ORDER BY points_per_entry DESC;