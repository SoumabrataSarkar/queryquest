# Setup and Supabase

## Current status

The website, backend, database tables, authentication, and SQL runner have not been implemented in this repository. No claim is made about the configuration of the user's existing Supabase project.

## Proposed role of Supabase

Supabase provides PostgreSQL for application data such as profiles, submissions and progress, plus authentication. The website will use authentication to identify the user and enforce access to their records. Google OAuth requires configuration in both Google Cloud and Supabase; it is not enabled by this document.

Practice tables and arbitrary submitted SQL belong in a separate, isolated PostgreSQL execution environment. Supabase is not itself the website or an answer checker.

## Next steps

1. Confirm access to the intended Supabase project; do not paste credentials into chat or GitHub.
2. Agree on a minimal application schema and per-user access policies before creating tables.
3. Select and test a separate practice runner, then build one question end to end.
4. Document local startup, cloud deployment, migrations, environment variables, backups and verification as they are implemented.

Keep secrets in local environment files excluded from Git and in hosting-provider secret settings. Never commit service-role keys, database passwords, private connection strings, or OAuth client secrets. Free-tier quotas and availability can change; check the providers before deployment.
