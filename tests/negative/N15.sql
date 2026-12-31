-- Test ID: N15
-- Requirement: a volunteer who has signups cannot be deleted (referential integrity)
-- Expected error: 1451 (foreign key: Signup.volunteer_id points at Volunteer)
-- Prerequisites: Fresh seed database. Volunteer 1 (Ben) has 4 signups and 1 training record.

DELETE FROM Volunteer
WHERE volunteer_id = 1;

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 9 volunteers, and volunteer 1 still has 4 signups

SELECT COUNT(*) FROM Volunteer;
SELECT COUNT(*) FROM Signup WHERE volunteer_id = 1;
