# PostgreSQL tests

Run from the repository root against a disposable PostgreSQL database:

```sh
psql -X -v ON_ERROR_STOP=1 -d YOUR_DISPOSABLE_DATABASE -f questions/delayed-device-approval/tests/test.sql
```

The script loads the sample and reference solution into temporary objects, compares results using `EXCEPT ALL` (including duplicate detection), replaces the sample with independent edge-case data, and rolls back. It covers first approval on days 1–4, no events, no approval, multiple approvals, invalid pre-request approvals, midnight and year boundaries, multiple requests per user, rejection before approval, and approval exactly at the request timestamp.

GitHub Actions also runs the script against PostgreSQL 16 for pull requests and pushes to main. These fixtures are public, not hidden tests. This is a test of the reference solution, not a sandbox for learner SQL.
