-- Query ID: Q01
-- Technique slot: join of 3 tables, GROUP BY, HAVING
-- Business question: MQ2 - which programmes have more than 2 volunteers stuck on a waiting list?
-- Expected result: just Food Bank, with 4 waitlisted. Elderly Care Visits has 2 (not more than 2)
--   and Beach Clean-up has none, so HAVING drops both of them.
-- It is a single SELECT that only reads data.

SELECT Programme.name, COUNT(*) AS waitlisted
FROM Signup
JOIN Shift ON Shift.shift_id = Signup.shift_id
JOIN Programme ON Programme.programme_id = Shift.programme_id
WHERE Signup.status = 'waitlisted'
GROUP BY Programme.name
HAVING COUNT(*) > 2;