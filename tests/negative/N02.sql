-- Test ID: N02
-- Requirement: R2 - the same volunteer cannot sign up twice for the same shift
-- Expected error: 1062 (duplicate entry, UNIQUE on volunteer_id + shift_id)
-- Prerequisites: Fresh seed database. Volunteer 1 already has a signup on shift 2.

INSERT INTO Signup (volunteer_id, shift_id)
VALUES (1, 2);

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 21 signups, nothing added

SELECT COUNT(*) FROM Signup;
