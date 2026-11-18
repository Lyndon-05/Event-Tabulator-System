---
name: plan-feature
description: Identify scope, dependencies, risks, and verification for an ADFC feature or fix.
---

# Feature Planning

1. Identify the requested behavior and whether it concerns live administrator functionality, a public role preview, or shared UI.
2. Inspect relevant routes, controllers, views, schema, styles, and existing data boundaries.
3. Identify affected files, validation and authorization needs, data risks, and compatibility concerns.
4. Choose the smallest coherent change. Ask for clarification only when a significant requirement or destructive action is ambiguous.
5. Implement when requested and permitted. Do not require an extra approval step for ordinary non-destructive changes.
6. Run relevant checks, exercise the changed flow where feasible, and report limitations. Do not modify real data for testing without authorization.
