-- Test ID: N08
-- Requirement: R9 - a shift cannot end before it starts
-- Expected error: 3819 (CHECK constraint end_time > start_time)
-- Prerequisites: Fresh seed database.

INSERT INTO Shift (programme_id, shift_date, start_time, end_time, location, capacity, required_training_id)
VALUES (1, '2026-12-20', '12:00:00', '09:00:00', 'Hall A', 3, NULL);

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 6 shifts, nothing added

SELECT COUNT(*) FROM Shift;
