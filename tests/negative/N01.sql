-- Test ID: N01
-- Requirement: R1 - confirming a signup on a full shift gets refused (a SQL check, so no error is raised)
-- Expected error: NONE - the UPDATE simply changes 0 rows
-- Prerequisites: Fresh seed database. Shift 1 holds 2 people and is full (volunteers 1 and 2 are confirmed). Volunteer 5 is on its waiting list.

UPDATE Signup sg
JOIN ShiftFill f ON f.shift_id = sg.shift_id
SET sg.status = 'confirmed'
WHERE sg.volunteer_id = 5
  AND sg.shift_id = 1
  AND sg.status = 'waitlisted'
  AND f.remaining > 0;

-- Check afterwards (same connection, straight after the statement above)
-- You should see: ROW_COUNT is 0 and volunteer 5 is still waitlisted

SELECT ROW_COUNT();
SELECT status FROM Signup WHERE volunteer_id = 5 AND shift_id = 1;
