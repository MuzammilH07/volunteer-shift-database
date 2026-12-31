-- Query ID: Q05
-- Technique slot: scalar subquery, view (ShiftFill), join
-- Business question: which shifts have more places left than the average shift?
-- How it works: the subquery in brackets works out the average number of places left across all shifts,
--   and the outer query keeps only the shifts above that average.
-- Expected result: shift 4 (Beach Clean-up, 3 left) and shift 5 (Elderly Care Visits, 2 left). The average is 1.0.
-- It is a single SELECT that only reads data.

SELECT ShiftFill.shift_id,
       Programme.name AS programme,
       ShiftFill.capacity,
       ShiftFill.filled,
       ShiftFill.remaining
FROM ShiftFill
JOIN Programme ON Programme.programme_id = ShiftFill.programme_id
WHERE ShiftFill.remaining > (SELECT AVG(remaining) FROM ShiftFill)
ORDER BY ShiftFill.shift_id;