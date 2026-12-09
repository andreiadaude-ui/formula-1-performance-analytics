SELECT grid_valid AS starting_position,

       COUNT(*) AS entries,

       ROUND(100 * AVG(podium), 1) AS podium_pct

FROM workspace.f1.race_performance

WHERE grid_valid IS NOT NULL

GROUP BY grid_valid

ORDER BY starting_position;