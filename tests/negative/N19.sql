-- Test ID: N19
-- Requirement: R8 - a programme must have a coordinator that exists
-- Expected error: 1452 (foreign key: Programme.coordinator_id must exist in Coordinator)
-- Prerequisites: Fresh seed database.

INSERT INTO Programme (name, description, coordinator_id)
VALUES ('Test Programme', NULL, 99);

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 3 programmes, nothing added

SELECT COUNT(*) FROM Programme;
