-- Query ID: Q07
-- Technique slot: LEFT JOIN, GROUP BY, COALESCE (missing values)
-- Business question: how many signups does every volunteer have, and what is their phone number?
-- How it works: the LEFT JOIN keeps volunteers with no signups at all, COUNT on the signup column gives
--   them 0, and COALESCE shows the text 'no phone' where the phone number is missing.
-- Expected result: 9 rows. Jack Yip has 0 signups, Henry Ng shows 'no phone', and the signups add up to 21.
-- It is a single SELECT that only reads data.

SELECT Volunteer.name AS volunteer,
       COALESCE(Volunteer.phone, 'no phone') AS phone,
       COUNT(Signup.signup_id) AS signups
FROM Volunteer
LEFT JOIN Signup ON Signup.volunteer_id = Volunteer.volunteer_id
GROUP BY Volunteer.volunteer_id, Volunteer.name, Volunteer.phone
ORDER BY Volunteer.name;