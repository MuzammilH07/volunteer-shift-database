-- 04_indexes.sql
-- One extra index, aimed at Q02 and Q04 (and the promotion statements in the tests).
--
-- Q02 and Q04 both look only at waitlisted signups, shift by shift. This index starts with the
-- two things they match exactly (shift_id, then status) and ends with signup_time, so the waiting
-- list of one shift can be read straight off the index already in queue order (R3), without
-- going through every Signup row.
--
-- The price: one more index entry for every Signup row, and a little extra work whenever
-- shift_id, status or signup_time changes. Status changes are the most frequent writes here.

CREATE INDEX idx_signup_shift_status_time ON Signup (shift_id, status, signup_time);
