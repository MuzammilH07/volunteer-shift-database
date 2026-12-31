-- Test ID: N03
-- Requirement: R4 - a volunteer without the required training cannot be confirmed (a SQL check, so no error is raised)
-- Expected error: NONE - the UPDATE simply changes 0 rows
-- Prerequisites: Fresh seed database. Shift 5 needs First Aid (training 1) and has free places. Volunteer 7 (Henry) is waitlisted on it and has no First Aid.

UPDATE Signup sg
JOIN Shift sh ON sh.shift_id = sg.shift_id
SET sg.status = 'confirmed'
WHERE sg.volunteer_id = 7
  AND sg.shift_id = 5
  AND sg.status = 'waitlisted'
  AND (sh.required_training_id IS NULL
       OR EXISTS (SELECT 1
                  FROM VolunteerTraining vt
                  WHERE vt.volunteer_id = sg.volunteer_id
                    AND vt.training_id = sh.required_training_id));

-- Check afterwards (same connection, straight after the statement above)
-- You should see: ROW_COUNT is 0 and volunteer 7 is still waitlisted

SELECT ROW_COUNT();
SELECT status FROM Signup WHERE volunteer_id = 7 AND shift_id = 5;
