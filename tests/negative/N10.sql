-- Test ID: N10
-- Requirement: R7 - an attended signup cannot have negative hours
-- Expected error: 3819 (CHECK constraint on hours_worked)
-- Prerequisites: Fresh seed database. Volunteer 1 on shift 6 is attended with 3.00 hours.

UPDATE Signup
SET hours_worked = -1.00
WHERE volunteer_id = 1
  AND shift_id = 6;

-- Check afterwards (same connection, straight after the statement above)
-- You should see: still attended, 3.00

SELECT status, hours_worked FROM Signup WHERE volunteer_id = 1 AND shift_id = 6;
