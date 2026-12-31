-- Test ID: N17
-- Requirement: R2 - a volunteer who withdrew cannot sign up for the same shift again
-- Expected error: 1062 (duplicate entry, UNIQUE on volunteer_id + shift_id)
-- Prerequisites: Fresh seed database. Volunteer 3 is withdrawn on shift 1.

INSERT INTO Signup (volunteer_id, shift_id)
VALUES (3, 1);

-- Check afterwards (same connection, straight after the statement above)
-- You should see: still withdrawn, and 21 signups

SELECT status FROM Signup WHERE volunteer_id = 3 AND shift_id = 1;
SELECT COUNT(*) FROM Signup;
