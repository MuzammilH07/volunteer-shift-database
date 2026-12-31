-- Query ID: Q08
-- Technique slot: LEFT JOIN with the status test in ON, GROUP BY, arithmetic on COUNT
-- Business question: how many places are still free in each shift once confirmed and attended volunteers are counted?
-- Expected result: shift 1: 0 left, shift 2: 0, shift 3: 1, shift 4: 3, shift 5: 2, shift 6: 0
--   (capacities are 2, 2, 5, 3, 3 and 2).
-- It is a single SELECT that only reads data.

SELECT
    sh.shift_id,
    p.name AS programme_name,
    sh.shift_date,
    sh.capacity,
    COUNT(sg.signup_id) AS places_filled,
    sh.capacity - COUNT(sg.signup_id) AS places_remaining
FROM Shift sh
JOIN Programme p
    ON sh.programme_id = p.programme_id
LEFT JOIN Signup sg
    ON sh.shift_id = sg.shift_id
    AND sg.status IN ('confirmed', 'attended')
GROUP BY
    sh.shift_id,
    p.name,
    sh.shift_date,
    sh.capacity
ORDER BY sh.shift_id;