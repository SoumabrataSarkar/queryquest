-- PostgreSQL sample dataset. Use only in a disposable practice database.
CREATE TABLE device_requests (
  request_id integer PRIMARY KEY,
  user_id integer NOT NULL,
  email text NOT NULL,
  requested_at timestamp NOT NULL
);
CREATE TABLE authorization_events (
  event_id integer PRIMARY KEY,
  request_id integer NOT NULL REFERENCES device_requests(request_id),
  event_type text NOT NULL CHECK (event_type IN ('Reminder Sent', 'Rejected', 'Approved')),
  event_at timestamp NOT NULL
);
INSERT INTO device_requests VALUES
  (101,201,'alex@example.com','2026-06-10 23:45'),
  (102,202,'bella@example.com','2026-06-10 09:00'),
  (103,203,'chris@example.com','2026-06-10 10:00'),
  (104,204,'dev@example.com','2026-06-10 11:00'),
  (105,205,'ellis@example.com','2026-06-10 12:00'),
  (106,206,'frankie@example.com','2026-06-10 08:00');
INSERT INTO authorization_events VALUES
  (1,101,'Reminder Sent','2026-06-11 09:00'),
  (2,101,'Approved','2026-06-12 00:05'),
  (3,102,'Approved','2026-06-10 09:05'),
  (4,102,'Approved','2026-06-12 10:00'),
  (5,103,'Approved','2026-06-11 10:00'),
  (6,103,'Approved','2026-06-12 10:00'),
  (7,104,'Rejected','2026-06-11 11:00'),
  (8,104,'Approved','2026-06-12 11:00'),
  (9,105,'Reminder Sent','2026-06-12 12:00');
