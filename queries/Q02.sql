-- Query ID: Q02
-- Technique slot: join of 4 tables, correlated NOT EXISTS, GROUP BY
-- Business question: MQ4 - which shifts have a waiting list where nobody has the training the shift needs?
-- Expected result: one row, shift 5 (Elderly Care Visits, needs First Aid) with 2 waitlisted.
--   Shift 2 is left out because Chloe and Farid are waiting there and both hold Food Safety.
-- It is a single SELECT that only reads data.

SELECT sh.shift_id,
       p.name AS programme_name,
       t.name AS required_training,
       COUNT(*) AS waitlisted_count
FROM Shift sh
JOIN Programme p ON p.programme_id = sh.programme_id
JOIN Training t ON t.training_id = sh.required_training_id
JOIN Signup sg ON sg.shift_id = sh.shift_id
              AND sg.status = 'waitlisted'
WHERE NOT EXISTS (
    SELECT 1
    FROM Signup sg2
    JOIN VolunteerTraining vt ON vt.volunteer_id = sg2.volunteer_id
                             AND vt.training_id = sh.required_training_id
    WHERE sg2.shift_id = sh.shift_id
      AND sg2.status = 'waitlisted'
)
GROUP BY sh.shift_id, p.name, t.name
ORDER BY sh.shift_id;