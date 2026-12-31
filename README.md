# Volunteer Shift and Waiting-List Database

A MySQL database for a fictional charity that runs volunteer shifts. It limits how many people can join a shift, manages waiting lists, and checks that volunteers have the training a shift needs.

Built by a team of four for a database course at The Hong Kong Polytechnic University. Shared with the team's and lecturer's permission. All the people in the data are made up.

## What's inside

| Folder | Contents |
| --- | --- |
| `sql` | The 7 tables, sample data, 2 views and 1 index |
| `queries` | 8 business questions answered in SQL |
| `tests` | 10 positive tests, 19 negative tests and 2 transaction tests |
| `evidence` | Expected and actual results |

## Questions it answers

- Which programmes have the longest waiting lists?
- Which shifts have a waiting list where nobody has the right training?
- In what order should waiting volunteers be promoted?
- Which volunteers signed up but never attended?

## Try it

You need MySQL 8.0.16 or later (tested on 8.4).

1. Create an empty database and select it.
2. Run the files in `sql` in order, from `01` to `04`.
3. Run any file in `queries`.

Each test starts from a freshly built database, so rebuild it between tests. `tests/positive.sql` can be run in one go.

## How the rules are enforced

- **By the database:** no duplicate signups, valid statuses, capacity above zero, end time after start time, and valid links between tables.
- **By the SQL statements:** no overbooking, waiting-list order, and required training. A `CHECK` can only look at its own row, so these can't be simple constraints.
- **By transactions:** when someone withdraws, promoting the next person either succeeds with it or both are undone.

## My part

I worked on the sample data, queries `Q02` and `Q04`, and 8 of the 31 tests. I also fixed tests that failed when run one by one, and changed the sample data so that a key rule could really be tested.

## Use of AI

AI tools produced first drafts of the queries and tests and helped with errors. The team worked on them together, then corrected and tested them.

## Known limits

- Two people confirming the last place at the same moment is not handled. Locking the shift row with `SELECT ... FOR UPDATE` would fix it.
- Hours worked are not compared with the length of the shift.
