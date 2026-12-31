-- Test ID: N16
-- Requirement: a volunteer must have a name (NOT NULL)
-- Expected error: 1048 (column 'name' cannot be null)
-- Prerequisites: Fresh seed database, MySQL in its default strict mode.

INSERT INTO Volunteer (name, email)
VALUES (NULL, 'new.person@example.com');

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 9 volunteers, nothing added

SELECT COUNT(*) FROM Volunteer;
