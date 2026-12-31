-- Positive tests: things that should work. One block per case, each with its own Test ID.
-- Run them in order on a freshly built seed database. Each block uses different rows,
-- except POS09, which deletes the row that POS02 created.


-- Test ID: POS01
-- Requirement: R1 - a signup is confirmed while the shift still has free places
-- Initial state: Shift 4 has capacity 3 and nobody signed up yet. Volunteer 9 has no signup.
-- Expected: 1 row inserted, status confirmed, and 2 places left on shift 4

INSERT INTO Signup (volunteer_id, shift_id, status)
SELECT 9, 4, 'confirmed'
FROM ShiftFill f
WHERE f.shift_id = 4
  AND f.remaining > 0;

SELECT ROW_COUNT();
SELECT status FROM Signup WHERE volunteer_id = 9 AND shift_id = 4;
SELECT remaining FROM ShiftFill WHERE shift_id = 4;


-- Test ID: POS02
-- Requirement: R2, R6 - signing up for a full shift puts the volunteer on the waiting list (the default status)
-- Initial state: Shift 1 is full (capacity 2, volunteers 1 and 2 confirmed). Volunteer 9 has no signup on it.
-- Expected: 1 row inserted with status waitlisted

INSERT INTO Signup (volunteer_id, shift_id)
VALUES (9, 1);

SELECT status FROM Signup WHERE volunteer_id = 9 AND shift_id = 1;


-- Test ID: POS03
-- Requirement: R3 - the earliest eligible waiting volunteer is promoted, including a tie on time
-- Initial state: Shift 2 needs Food Safety. Volunteers 1 and 6 are confirmed, so it is full.
--   The waiting list is Emma (4, 10:00, no Food Safety), Chloe (2, 10:30) and Farid (5, 10:30, same time as Chloe).
--   Volunteer 6 withdraws, then the next eligible person is promoted. Emma is skipped for lacking the training,
--   and Chloe and Farid tie on time, so the lower signup_id (Chloe) wins.
-- Expected: volunteer 6 withdrawn, volunteer 2 confirmed, volunteers 4 and 5 still waitlisted

UPDATE Signup
SET status = 'withdrawn'
WHERE volunteer_id = 6
  AND shift_id = 2
  AND status = 'confirmed';

UPDATE Signup
SET status = 'confirmed'
WHERE signup_id = (
  SELECT signup_id FROM (
    SELECT sg.signup_id
    FROM Signup sg
    JOIN Shift sh ON sh.shift_id = sg.shift_id
    WHERE sg.shift_id = 2
      AND sg.status = 'waitlisted'
      AND (sh.required_training_id IS NULL
           OR EXISTS (SELECT 1
                      FROM VolunteerTraining vt
                      WHERE vt.volunteer_id = sg.volunteer_id
                        AND vt.training_id = sh.required_training_id))
    ORDER BY sg.signup_time, sg.signup_id
    LIMIT 1
  ) AS nxt
);

SELECT volunteer_id, status FROM Signup WHERE shift_id = 2 ORDER BY signup_id;


-- Test ID: POS04
-- Requirement: R4 - volunteers without the training are skipped, so nobody gets promoted
-- Initial state: Shift 5 needs First Aid and has free places. Henry (7) and Ivy (8) are waiting and neither has First Aid.
-- Expected: the promotion changes 0 rows and both stay waitlisted

UPDATE Signup
SET status = 'confirmed'
WHERE signup_id = (
  SELECT signup_id FROM (
    SELECT sg.signup_id
    FROM Signup sg
    JOIN Shift sh ON sh.shift_id = sg.shift_id
    WHERE sg.shift_id = 5
      AND sg.status = 'waitlisted'
      AND (sh.required_training_id IS NULL
           OR EXISTS (SELECT 1
                      FROM VolunteerTraining vt
                      WHERE vt.volunteer_id = sg.volunteer_id
                        AND vt.training_id = sh.required_training_id))
    ORDER BY sg.signup_time, sg.signup_id
    LIMIT 1
  ) AS nxt
);

SELECT ROW_COUNT();
SELECT volunteer_id, status FROM Signup WHERE shift_id = 5 ORDER BY signup_id;


-- Test ID: POS05
-- Requirement: R7 - attendance is recorded with valid hours
-- Initial state: Volunteer 3 is confirmed on shift 3.
-- Expected: status attended, hours 3.00

UPDATE Signup
SET status = 'attended', hours_worked = 3.00
WHERE volunteer_id = 3
  AND shift_id = 3
  AND status = 'confirmed';

SELECT status, hours_worked FROM Signup WHERE volunteer_id = 3 AND shift_id = 3;


-- Test ID: POS06
-- Requirement: R7 - the lower boundary is accepted (0.01 hours)
-- Initial state: Volunteer 4 is confirmed on shift 3.
-- Expected: status attended, hours 0.01

UPDATE Signup
SET status = 'attended', hours_worked = 0.01
WHERE volunteer_id = 4
  AND shift_id = 3
  AND status = 'confirmed';

SELECT status, hours_worked FROM Signup WHERE volunteer_id = 4 AND shift_id = 3;


-- Test ID: POS07
-- Requirement: R7 - the upper boundary is accepted (24.00 hours)
-- Initial state: Volunteer 5 is confirmed on shift 3.
-- Expected: status attended, hours 24.00

UPDATE Signup
SET status = 'attended', hours_worked = 24.00
WHERE volunteer_id = 5
  AND shift_id = 3
  AND status = 'confirmed';

SELECT status, hours_worked FROM Signup WHERE volunteer_id = 5 AND shift_id = 3;


-- Test ID: POS08
-- Requirement: R6 - the guarded status change works on a signup that is not withdrawn
-- Initial state: Volunteer 1 (Ben) is confirmed on shift 1.
-- Expected: 1 row changed and the status becomes withdrawn. The same guard changes 0 rows in N05, where the signup is already withdrawn.

UPDATE Signup
SET status = 'withdrawn'
WHERE volunteer_id = 1
  AND shift_id = 1
  AND status <> 'withdrawn';

SELECT ROW_COUNT();
SELECT status, hours_worked FROM Signup WHERE volunteer_id = 1 AND shift_id = 1;


-- Test ID: POS09
-- Requirement: a waitlisted signup can be cancelled by deleting it
-- Initial state: Volunteer 9 is waitlisted on shift 1. That row is not in the seed data, POS02 creates it, so run this after POS02 (the blocks run in order).
-- Expected: 1 row deleted, and volunteer 9 has no signup left on shift 1

DELETE FROM Signup
WHERE volunteer_id = 9
  AND shift_id = 1
  AND status = 'waitlisted';

SELECT ROW_COUNT();
SELECT COUNT(*) FROM Signup WHERE volunteer_id = 9 AND shift_id = 1;


-- Test ID: POS10
-- Requirement: R6, R7 - a confirmed signup can be recorded as no_show, and the hours stay empty
-- Initial state: Volunteer 1 is confirmed on shift 3 with NULL hours.
-- Expected: 1 row changed, status no_show, hours NULL

UPDATE Signup
SET status = 'no_show'
WHERE volunteer_id = 1
  AND shift_id = 3
  AND status = 'confirmed';

SELECT ROW_COUNT();
SELECT status, hours_worked FROM Signup WHERE volunteer_id = 1 AND shift_id = 3;
