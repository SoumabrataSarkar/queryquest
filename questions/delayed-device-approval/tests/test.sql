\set ON_ERROR_STOP on
BEGIN;
-- All objects live in a private temporary schema; rollback leaves the database unchanged.
CREATE TEMP TABLE test_schema_initializer (id integer);
SET LOCAL search_path TO pg_temp;
\ir ../setup.sql
\set solution `cat questions/delayed-device-approval/solution.sql`
CREATE TEMP VIEW actual AS :solution
CREATE TEMP TABLE expected (user_id integer NOT NULL);
INSERT INTO expected VALUES (201), (204);
DO $$
BEGIN
  IF EXISTS ((TABLE actual EXCEPT ALL TABLE expected) UNION ALL (TABLE expected EXCEPT ALL TABLE actual)) THEN
    RAISE EXCEPTION 'Sample output differs from expected (201, 204)';
  END IF;
  RAISE NOTICE 'PASS: sample output';
END $$;

TRUNCATE authorization_events, device_requests, expected;
-- Each request has a distinct user unless noted otherwise.
INSERT INTO device_requests (request_id, user_id, email, requested_at) VALUES
 (1,1,'a@example.com','2026-06-10 09:00'), (2,2,'b@example.com','2026-06-10 09:00'),
 (3,3,'c@example.com','2026-06-10 09:00'), (4,4,'d@example.com','2026-06-10 09:00'),
 (5,5,'e@example.com','2026-06-10 09:00'), (6,6,'f@example.com','2026-06-10 09:00'),
 (7,7,'g@example.com','2026-06-10 09:00'), (8,8,'h@example.com','2026-06-10 09:00'),
 (9,9,'i@example.com','2026-06-10 09:00'), (10,10,'j@example.com','2026-12-31 23:59'),
 (11,11,'k@example.com','2026-06-10 09:00'), (12,11,'k@example.com','2026-06-10 09:00'),
 (13,12,'l@example.com','2026-06-10 09:00'), (14,12,'l@example.com','2026-06-10 09:00'),
 (15,13,'m@example.com','2026-06-10 09:00'), (16,14,'n@example.com','2026-06-10 09:00');
-- Cases: day 1, day 2, day 3, day 4, no events, no approval,
-- duplicate approvals, earlier valid approval, invalid pre-request approval,
-- midnight/year boundary, two qualifying requests, one qualifying request,
-- rejection before approval, and approval exactly at request time.
INSERT INTO authorization_events VALUES
 (1,1,'Approved','2026-06-10 09:00'), (2,2,'Approved','2026-06-11 09:00'),
 (3,3,'Approved','2026-06-12 09:00'), (4,4,'Approved','2026-06-13 09:00'),
 (5,6,'Reminder Sent','2026-06-12 09:00'),
 (6,7,'Approved','2026-06-12 09:00'), (7,7,'Approved','2026-06-12 10:00'),
 (8,8,'Approved','2026-06-11 09:00'), (9,8,'Approved','2026-06-12 09:00'),
 (10,9,'Approved','2026-06-10 08:59'), (11,9,'Approved','2026-06-12 09:00'),
 (12,10,'Approved','2027-01-02 00:00'),
 (13,11,'Approved','2026-06-12 09:00'), (14,12,'Approved','2026-06-12 09:00'),
 (15,13,'Approved','2026-06-10 10:00'), (16,14,'Approved','2026-06-12 09:00'),
 (17,15,'Rejected','2026-06-11 09:00'), (18,15,'Approved','2026-06-12 09:00'),
 (19,16,'Approved','2026-06-10 09:00'), (20,16,'Approved','2026-06-12 09:00');
INSERT INTO expected VALUES (3),(7),(9),(10),(11),(12),(13);
DO $$
DECLARE missing text; unexpected text;
BEGIN
 SELECT string_agg(user_id::text, ', ' ORDER BY user_id) INTO missing FROM (TABLE expected EXCEPT ALL TABLE actual) d;
 SELECT string_agg(user_id::text, ', ' ORDER BY user_id) INTO unexpected FROM (TABLE actual EXCEPT ALL TABLE expected) d;
 IF missing IS NOT NULL OR unexpected IS NOT NULL THEN
   RAISE EXCEPTION 'Edge cases failed. Missing: %, unexpected or duplicate: %', coalesce(missing,'none'), coalesce(unexpected,'none');
 END IF;
 RAISE NOTICE 'PASS: edge cases and unique output';
END $$;
ROLLBACK;
