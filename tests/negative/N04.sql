-- Test ID: N04
-- Requirement: R5 - a shift with capacity 0 is rejected
-- Expected error: 3819 (CHECK constraint capacity > 0)
-- Prerequisites: Fresh seed database.

INSERT INTO Shift (programme_id, shift_date, start_time, end_time, location, capacity, required_training_id)
VALUES (1, '2026-12-20', '09:00:00', '12:00:00', 'Hall A', 0, NULL);

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 6 shifts, nothing added

SELECT COUNT(*) FROM Shift;
