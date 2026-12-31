-- Test ID: N11
-- Requirement: R7 - a signup cannot become attended without hours
-- Expected error: 3819 (CHECK constraint on hours_worked)
-- Prerequisites: Fresh seed database. Volunteer 1 on shift 3 is confirmed with NULL hours.

UPDATE Signup
SET status = 'attended'
WHERE volunteer_id = 1
  AND shift_id = 3;

-- Check afterwards (same connection, straight after the statement above)
-- You should see: still confirmed, NULL

SELECT status, hours_worked FROM Signup WHERE volunteer_id = 1 AND shift_id = 3;
