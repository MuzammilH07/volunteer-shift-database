-- Test ID: TXC01
-- Requirement: R6 + R3 + R1 - a withdrawal and the promotion that follows it succeed together and are committed
-- How to run: one block at a time, in the same connection, on a freshly built database.
-- Initial state: shift 1 (capacity 2) has volunteers 1 and 2 confirmed, volunteer 5 waitlisted
--   and volunteer 3 withdrawn.
-- Expected: volunteer 1 ends up withdrawn, volunteer 5 confirmed, shift 1 is still full,
--   and the change is still there after the COMMIT.

-- Block 1: check the autocommit setting (the README records its value) and look at the data before we start
-- You should see: 1 confirmed, 2 confirmed, 5 waitlisted, 3 withdrawn; filled 2, remaining 0

SELECT @@autocommit;
SELECT volunteer_id, status FROM Signup WHERE shift_id = 1 ORDER BY signup_id;
SELECT filled, remaining FROM ShiftFill WHERE shift_id = 1;

-- Block 2: the transaction itself

START TRANSACTION;

UPDATE Signup
SET status = 'withdrawn'
WHERE volunteer_id = 1
  AND shift_id = 1
  AND status = 'confirmed';

UPDATE Signup
SET status = 'confirmed'
WHERE signup_id = (
  SELECT signup_id FROM (
    SELECT signup_id
    FROM Signup
    WHERE shift_id = 1
      AND status = 'waitlisted'
    ORDER BY signup_time, signup_id
    LIMIT 1
  ) AS nxt
);

-- Still inside the transaction, just before COMMIT
-- You should see: 1 withdrawn, 2 confirmed, 5 confirmed, 3 withdrawn
SELECT volunteer_id, status FROM Signup WHERE shift_id = 1 ORDER BY signup_id;

COMMIT;

-- Block 3: look again after the commit
-- You should see: 1 withdrawn, 2 confirmed, 5 confirmed, 3 withdrawn; filled 2, remaining 0; 21 signups in total

SELECT volunteer_id, status FROM Signup WHERE shift_id = 1 ORDER BY signup_id;
SELECT filled, remaining FROM ShiftFill WHERE shift_id = 1;
SELECT COUNT(*) FROM Signup;