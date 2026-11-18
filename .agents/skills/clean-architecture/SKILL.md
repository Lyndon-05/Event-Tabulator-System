---
name: clean-architecture
description: Keep Laravel request handling, data access, presentation, and business rules understandable and separated.
---

# Architecture Guidance

Inspect `.agents/context/ARCHITECTURE.md` and the existing code before choosing an approach. The current project uses Laravel controllers, middleware, query builder, and Blade; do not impose an unrelated framework or add abstraction layers without a concrete need.

- Keep routes explicit and role checks on the server. Validate incoming data before persistence.
- Separate presentation from complex business logic. Extract services or queries when complexity justifies them.
- Preserve database transactions and consistency where multiple related writes are required.
- Keep mock preview data independent of real administrator records.
- Test business rules and failure cases in isolation where possible, and use a separate test database for integration tests.
