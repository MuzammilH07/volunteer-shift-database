-- Test ID: N14
-- Requirement: a volunteer's email must be unique
-- Expected error: 1062 (duplicate entry, UNIQUE on Volunteer.email)
-- Prerequisites: Fresh seed database. ben.wong@example.com already belongs to volunteer 1.

INSERT INTO Volunteer (name, email)
VALUES ('Test Person', 'ben.wong@example.com');

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 9 volunteers, nothing added

SELECT COUNT(*) FROM Volunteer;
