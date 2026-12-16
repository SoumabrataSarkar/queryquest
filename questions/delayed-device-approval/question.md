# A delayed device approval

**Dialect:** PostgreSQL. **Topics:** joins, aggregation, dates, deduplication.

A company asks users to approve new devices. A request can have several activity events, including reminders, rejections and approvals.

Return the unique user IDs of users with at least one request whose **first valid approval** happened on day 3.

- The request's calendar date is day 1; the next date is day 2; the following date is day 3.
- Only events with event_type = 'Approved' are approvals. Ignore approvals before the request creation timestamp.
- Compare calendar dates, ignoring time when deciding the day number. All timestamps are in the same timezone.
- Evaluate each request separately. Return each qualifying user once; output order does not matter.

Tables: device_requests(request_id, user_id, email, requested_at) and authorization_events(event_id, request_id, event_type, event_at). See setup.sql for types and sample data.

Sample output:

| user_id |
|---:|
| 201 |
| 204 |

201 has a reminder on day 2 and first approval on day 3. 204 has a rejection on day 2 and first approval on day 3. 202 and 203 have earlier approvals; 205 and 206 have no approval.
