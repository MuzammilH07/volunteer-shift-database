-- Test ID: N07
-- Requirement: R8 - a shift must belong to a programme that exists
-- Expected error: 1452 (foreign key: Shift.programme_id must exist in Programme)
-- Prerequisites: Fresh seed database.

INSERT INTO Shift (programme_id, shift_date, start_time, end_time, location, capacity, required_training_id)
VALUES (99, '2026-12-20', '09:00:00', '12:00:00', 'Hall A', 3, NULL);

-- Check afterwards (same connection, straight after the statement above)
-- You should see: 6 shifts, nothing added

SELECT COUNT(*) FROM Shift;
