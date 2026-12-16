WITH first_approvals AS (
    SELECT r.request_id, r.user_id, r.requested_at,
           MIN(e.event_at) AS first_approved_at
    FROM device_requests AS r
    JOIN authorization_events AS e ON e.request_id = r.request_id
    WHERE e.event_type = 'Approved'
      AND e.event_at >= r.requested_at
    GROUP BY r.request_id, r.user_id, r.requested_at
)
SELECT DISTINCT user_id
FROM first_approvals
WHERE first_approved_at::date = requested_at::date + 2;
