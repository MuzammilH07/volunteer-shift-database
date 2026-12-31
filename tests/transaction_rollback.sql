-- Test ID: TXR01
-- Requirement: R6 - if the promotion fails, the withdrawal before it is rolled back too
-- How to run: one block at a time, in the same connection, on a freshly built database.
--   If your client stops at the error in Block 3, just carry on with Block 4 (ROLLBACK).
-- Initial state: shift 2 has volunteers 1 and 6 confirmed, and volunteers 4, 2 and 5 waitlisted.
-- The story: volunteer 6 withdraws. Volunteer 2 (who holds Food Safety) is the right person to promote,
--   but by mistake we promote them with an INSERT instead of an UPDATE, and that fails.
-- Expected: the failing step gives error 1062, and after the rollback volunteer 6 is confirmed again.

-- Block 1: look at the data before we start
-- You should see: 1 confirmed, 6 confirmed, 4 waitlisted, 2 waitlisted, 5 waitlisted; filled 2, remaining 0

SELECT volunteer_id, status FROM Signup WHERE shift_id = 2 ORDER BY signup_id;
SELECT filled, remaining FROM ShiftFill WHERE shift_id = 2;

-- Block 2: the withdrawal, inside a transaction

START TRANSACTION;

UPDATE Signup
SET status = 'withdrawn'
WHERE volunteer_id = 6
  AND shift_id = 2
  AND status = 'confirmed';

-- You should see: volunteer 6 withdrawn; filled 1, remaining 1
SELECT volunteer_id, status FROM Signup WHERE shift_id = 2 ORDER BY signup_id;
SELECT filled, remaining FROM ShiftFill WHERE shift_id = 2;

-- Block 3: the mistaken promotion (volunteer 2 already has a signup row on shift 2)
-- Expected error: 1062 (duplicate entry)

INSERT INTO Signup (volunteer_id, shift_id, status)
VALUES (2, 2, 'confirmed');

-- Block 4: undo everything since START TRANSACTION

ROLLBACK;

-- Block 5: look again after the rollback
-- You should see the original data: 1 confirmed, 6 confirmed, 4 waitlisted, 2 waitlisted, 5 waitlisted;
--   filled 2, remaining 0; 21 signups in total

SELECT volunteer_id, status FROM Signup WHERE shift_id = 2 ORDER BY signup_id;
SELECT filled, remaining FROM ShiftFill WHERE shift_id = 2;
SELECT COUNT(*) FROM Signup;