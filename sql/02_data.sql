-- 02_data.sql
-- Made-up seed data for testing: 2 coordinators, 3 programmes, 2 trainings, 9 volunteers, 6 shifts
-- and 21 signups. Parents go in before children. It includes a full shift, a waiting list with a tie
-- on signup time, a past shift with attendance, and one volunteer (Jack) with no signups at all.

INSERT INTO Coordinator (name, email) VALUES
  ('Amy Lee',   'amy.lee@harbourside.example'),
  ('Raj Patel', 'raj.patel@harbourside.example');

INSERT INTO Training (name) VALUES
  ('First Aid'),
  ('Food Safety');

INSERT INTO Programme (name, description, coordinator_id) VALUES
  ('Food Bank',            'Sorting and packing food parcels',          1),
  ('Beach Clean-up',       'Collecting litter along the shoreline',     1),
  ('Elderly Care Visits',  NULL,                                        2);

INSERT INTO Volunteer (name, email, phone, registered_date) VALUES
  ('Ben Wong',    'ben.wong@example.com',    '91234501', '2026-08-15'),
  ('Chloe Chan',  'chloe.chan@example.com',  '91234502', '2026-08-20'),
  ('David Lam',   'david.lam@example.com',   '91234503', '2026-09-01'),
  ('Emma Ho',     'emma.ho@example.com',     '91234504', '2026-09-05'),
  ('Farid Khan',  'farid.khan@example.com',  '91234505', '2026-09-10'),
  ('Grace Liu',   'grace.liu@example.com',   '91234506', '2026-09-12'),
  ('Henry Ng',    'henry.ng@example.com',    NULL,       '2026-09-20'),
  ('Ivy Tam',     'ivy.tam@example.com',     '91234508', '2026-10-01'),
  ('Jack Yip',    'jack.yip@example.com',    '91234509', '2026-10-05');

INSERT INTO Shift (programme_id, shift_date, start_time, end_time, location, capacity, required_training_id) VALUES
  (1, '2026-12-01', '09:00:00', '12:00:00', 'Hall A',           2, NULL),
  (1, '2026-12-08', '09:00:00', '12:00:00', 'Hall A',           2, 2),
  (2, '2026-12-05', '08:00:00', '11:00:00', 'Repulse Bay',      5, NULL),
  (2, '2026-12-12', '08:00:00', '11:00:00', 'Repulse Bay',      3, NULL),
  (3, '2026-12-03', '14:00:00', '17:00:00', 'Community Centre', 3, 1),
  (3, '2026-10-20', '14:00:00', '17:00:00', 'Community Centre', 2, NULL);

INSERT INTO VolunteerTraining (volunteer_id, training_id, date_completed) VALUES
  (1, 2, '2026-07-10'),
  (2, 2, '2026-07-15'),
  (6, 2, '2026-07-20'),
  (3, 1, '2026-06-30'),
  (5, 2, '2026-07-25');

INSERT INTO Signup (volunteer_id, shift_id, signup_time, status, hours_worked) VALUES
  (1, 1, '2026-11-01 09:00:00', 'confirmed',  NULL),
  (2, 1, '2026-11-01 09:05:00', 'confirmed',  NULL),
  (5, 1, '2026-11-02 10:00:00', 'waitlisted', NULL),
  (3, 1, '2026-11-01 12:00:00', 'withdrawn',  NULL),

  (1, 2, '2026-11-03 09:00:00', 'confirmed',  NULL),
  (6, 2, '2026-11-03 09:30:00', 'confirmed',  NULL),
  (4, 2, '2026-11-04 10:00:00', 'waitlisted', NULL),
  (2, 2, '2026-11-04 10:30:00', 'waitlisted', NULL),
  (5, 2, '2026-11-04 10:30:00', 'waitlisted', NULL),

  (1, 3, '2026-11-02 08:00:00', 'confirmed',  NULL),
  (3, 3, '2026-11-02 08:10:00', 'confirmed',  NULL),
  (4, 3, '2026-11-02 08:20:00', 'confirmed',  NULL),
  (5, 3, '2026-11-02 08:30:00', 'confirmed',  NULL),

  (3, 5, '2026-11-05 08:00:00', 'confirmed',  NULL),
  (7, 5, '2026-11-05 09:00:00', 'waitlisted', NULL),
  (8, 5, '2026-11-05 09:00:00', 'waitlisted', NULL),

  (1, 6, '2026-10-10 08:00:00', 'attended',   3.00),
  (3, 6, '2026-10-10 08:30:00', 'attended',   3.00),
  (4, 6, '2026-10-11 09:00:00', 'no_show',    NULL),
  (8, 6, '2026-10-11 09:30:00', 'withdrawn',  NULL),
  (5, 6, '2026-10-12 10:00:00', 'withdrawn',  NULL);