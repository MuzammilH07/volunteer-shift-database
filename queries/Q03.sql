-- Query ID: Q03
-- Technique slot: view (ShiftFill), join, GROUP BY, aggregation
-- Business question: MQ1 - what share of each programme's places has been filled?
-- How it works: ShiftFill already counts the filled places for every shift, so adding them up
--   per programme never counts a shift's capacity twice.
-- Expected result: Food Bank 4 of 4 (100.0), Elderly Care Visits 3 of 5 (60.0), Beach Clean-up 4 of 8 (50.0).
-- It is a single SELECT that only reads data.

SELECT Programme.name AS programme,
       SUM(ShiftFill.capacity) AS total_places,
       SUM(ShiftFill.filled) AS places_filled,
       ROUND(100.0 * SUM(ShiftFill.filled) / SUM(ShiftFill.capacity), 1) AS fill_rate_pct
FROM ShiftFill
JOIN Programme ON Programme.programme_id = ShiftFill.programme_id
GROUP BY Programme.name
ORDER BY fill_rate_pct DESC;