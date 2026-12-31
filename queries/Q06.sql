-- Query ID: Q06
-- Technique slot: correlated EXISTS / NOT EXISTS
-- Business question: MQ3 - which volunteers have signed up for a shift but never actually attended one?
-- Expected result: Chloe Chan (2), Emma Ho (4), Farid Khan (5), Grace Liu (6), Henry Ng (7) and Ivy Tam (8).
--   Ben and David have attended, and Jack has not signed up for anything, so they are not listed.
-- It is a single SELECT that only reads data.

SELECT
    v.volunteer_id,
    v.name AS volunteer_name
FROM Volunteer v
WHERE EXISTS (
    SELECT 1
    FROM Signup sg
    WHERE sg.volunteer_id = v.volunteer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM Signup sg
    WHERE sg.volunteer_id = v.volunteer_id
    AND sg.status = 'attended'
)
ORDER BY v.volunteer_id;