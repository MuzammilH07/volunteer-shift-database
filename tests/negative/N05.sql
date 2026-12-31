-- Test ID: N05
-- Requirement: R6 - a withdrawn signup cannot be moved to another status (a SQL check, so no error is raised)
-- Expected error: NONE - the UPDATE simply changes 0 rows
-- Prerequisites: Fresh seed database. Volunteer 3 is withdrawn on shift 1.

UPDATE Signup
SET status = 'waitlisted'
WHERE volunteer_id = 3
  AND shift_id = 1
  AND status <> 'withdrawn';

-- Check afterwards (same connection, straight after the statement above)
-- You should see: ROW_COUNT is 0, the status is still withdrawn, and there are still 21 signups

SELECT ROW_COUNT();
SELECT status FROM Signup WHERE volunteer_id = 3 AND shift_id = 1;
SELECT COUNT(*) FROM Signup;
