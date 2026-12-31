-- Test ID: N13
-- Requirement: R6 - a signup status must be one of confirmed, waitlisted, withdrawn, attended or no_show
-- Expected error: 3819 (CHECK constraint on status)
-- Prerequisites: Fresh seed database. Volunteer 9 and shift 4 both exist and volunteer 9 has no signup, so the only thing wrong is the status value.

INSERT INTO Signup (volunteer_id, shift_id, status)
VALUES (9, 4, 'pending');

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 21 signups, nothing added

SELECT COUNT(*) FROM Signup;
