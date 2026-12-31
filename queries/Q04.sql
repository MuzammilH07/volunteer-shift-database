-- Query ID: Q04
-- Technique slot: correlated subquery, view (WaitlistQueue)
-- Business question: F4 - for each shift, in what order would the eligible waiting volunteers be promoted?
-- How it works: WaitlistQueue tells us who is waiting and whether they hold the training the shift needs (R4).
--   For every eligible person, the subquery counts the eligible people ahead of them on the same shift
--   (earlier signup time, or the same time with a lower signup_id, as in R3) and adds 1.
-- Expected result: 3 rows. Shift 1: Farid Khan is 1st. Shift 2: Chloe Chan is 1st and Farid Khan is 2nd.
--   Emma Ho (shift 2) and Henry Ng and Ivy Tam (shift 5) are skipped because they lack the training.
--   Chloe and Farid signed up at the same time, so the lower signup_id puts Chloe first.
-- It is a single SELECT that only reads data.

SELECT w.shift_id,
       w.volunteer_name,
       w.signup_time,
       (SELECT COUNT(*)
        FROM WaitlistQueue w2
        WHERE w2.shift_id = w.shift_id
          AND w2.eligible = 1
          AND (w2.signup_time < w.signup_time
               OR (w2.signup_time = w.signup_time AND w2.signup_id < w.signup_id))
       ) + 1 AS queue_position
FROM WaitlistQueue w
WHERE w.eligible = 1
ORDER BY w.shift_id, queue_position;