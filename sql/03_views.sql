-- 03_views.sql
-- Two views that the queries and the promotion steps reuse.

-- ShiftFill: for every shift, how many places are taken (confirmed or attended) and how many are left
CREATE VIEW ShiftFill AS
SELECT s.shift_id, s.programme_id, s.capacity,
       COUNT(sg.signup_id) AS filled,
       s.capacity - COUNT(sg.signup_id) AS remaining
FROM Shift s
LEFT JOIN Signup sg
    ON sg.shift_id = s.shift_id
    AND sg.status IN ('confirmed', 'attended')
GROUP BY s.shift_id, s.programme_id, s.capacity;

-- WaitlistQueue: everyone currently on a waiting list, with a flag saying whether they hold the training
-- the shift needs (R4). Handy for deciding who to promote next.
CREATE VIEW WaitlistQueue AS
SELECT sg.signup_id, v.name AS volunteer_name, sg.shift_id, p.name AS programme_name, sg.signup_time,
       CASE WHEN s.required_training_id IS NULL OR vt.volunteer_id IS NOT NULL
            THEN 1 ELSE 0 END AS eligible
FROM Signup sg
JOIN Volunteer v ON v.volunteer_id = sg.volunteer_id
JOIN Shift s ON s.shift_id = sg.shift_id
JOIN Programme p ON p.programme_id = s.programme_id
LEFT JOIN VolunteerTraining vt
    ON vt.volunteer_id = sg.volunteer_id
    AND vt.training_id = s.required_training_id
WHERE sg.status = 'waitlisted';