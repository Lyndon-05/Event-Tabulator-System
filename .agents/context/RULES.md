# Project Rules

## Working practices

- Inspect the relevant routes, controllers, views, styles, schema, and existing behavior before implementation.
- Follow the user's current scope. Preserve unrelated changes and keep the admin system functional.
- Prefer reusable Blade components and existing CSS patterns. Validate input on the server for real writes.
- Explain assumptions and distinguish implemented features from previews and future work.
- Do not add packages or change the architecture without a clear need.

## Data and security

- Treat the imported MySQL database as real user data. Never run destructive SQL, migrations, imports, resets, or seeders without explicit permission and a backup plan.
- Do not commit or disclose `.env`, passwords, keys, session tokens, password hashes, or sensitive personal information.
- Existing admin authentication uses username, hashed password, session state, and the `Administrator` middleware. Do not confuse demo role switching with access control.
- Enforce authorization on the server and CSRF protection on state-changing requests. Validate foreign keys, ownership, duplicate records, and input bounds.
- Do not fabricate live results or mix mock data into administrator views. Do not infer official scoring policies from sample point values.
- The current system is a local development application, not a production security guarantee. Verify any security-sensitive change independently.

## Verification and documentation

- Run the checks in `.agents/rules.md` relevant to the change. Exercise routes and forms when feasible, using isolated test data and cleanup only with appropriate authorization.
- Never use real credentials in test scripts or documentation. State database or browser testing limitations.
- Maintain `.agents/context/` when routes, architecture, design, schema, or implemented behavior changes.
