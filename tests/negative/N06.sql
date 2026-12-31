-- Test ID: N06
-- Requirement: R7 - hours cannot be put on a no_show signup
-- Expected error: 3819 (CHECK constraint on hours_worked)
-- Prerequisites: Fresh seed database. Volunteer 4 is a no_show on shift 6.

UPDATE Signup
SET hours_worked = 2.00
WHERE volunteer_id = 4
  AND shift_id = 6;

-- Check afterwards (same connection, straight after the statement above)
-- You should see: still no_show, hours NULL

SELECT status, hours_worked FROM Signup WHERE volunteer_id = 4 AND shift_id = 6;
