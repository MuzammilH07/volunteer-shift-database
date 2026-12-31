-- Test ID: N18
-- Requirement: R7 - a waitlisted signup cannot be marked attended (a SQL check, so no error is raised)
-- Expected error: NONE - the UPDATE simply changes 0 rows
-- Prerequisites: Fresh seed database. Volunteer 4 is waitlisted on shift 2.

UPDATE Signup
SET status = 'attended', hours_worked = 3.00
WHERE volunteer_id = 4
  AND shift_id = 2
  AND status = 'confirmed';

-- Check afterwards (same connection, straight after the statement above)
-- You should see: ROW_COUNT is 0, and the signup is still waitlisted with NULL hours

SELECT ROW_COUNT();
SELECT status, hours_worked FROM Signup WHERE volunteer_id = 4 AND shift_id = 2;
