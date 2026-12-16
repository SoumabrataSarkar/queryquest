# Architecture (proposed)

QueryQuest is a personal SQL practice app first, with a possible public version later. No application components have been deployed as part of this documentation.

1. Browser: question, sample data, SQL editor, results, hints and explanation.
2. Hosted backend/API: identifies a question, sends queries to the runner, checks results and saves progress.
3. Supabase: proposed managed PostgreSQL application database and authentication, including Google sign-in.
4. Separate PostgreSQL runner: executes practice SQL against isolated question datasets.
5. GitHub: versioned source code, question text, setup files, reference solutions, tests and documentation.

Run uses sample data; Submit uses additional test datasets and compares result rows against expected results. Output ordering and duplicates must follow each question's contract. Test correctness deterministically; AI explanations, if added, must not decide correctness.

The runner is an unresolved design decision. It must not have credentials or access to application data. For public use, isolation of untrusted SQL, timeouts, resource and result limits, restricted privileges, concurrency controls, reset/cleanup and abuse protection need design and testing. Read-only permissions alone are not a sandbox. Do not expose a runner publicly before validation.

Frontend/backend hosting, runner provider, query-isolation mechanism, deployment and cost controls remain to be selected. An AI service and Snowflake execution are optional future features. The question files in this public repository are inspectable, so tests committed here are not secret.
