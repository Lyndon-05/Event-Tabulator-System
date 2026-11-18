# ADFC Event Tabulation: Agent Rules

## Start here

This repository is the Asian Development Foundation College (ADFC) Event Tabulation System. Read the relevant files in `.agents/context/` before changing code:

- `RULES.md`: safety, security, and working conventions.
- `PRD.md`: current product scope and limitations.
- `ARCHITECTURE.md`: Laravel structure, routes, and data boundaries.
- `SCHEMA.md`: imported MySQL schema and data integrity.
- `DESIGN.md`: visual system and responsive patterns.

Inspect the actual source before making assumptions. These documents describe the current implementation, not a promise that unimplemented functionality exists. Update them when behavior changes.

## Essential boundaries

- Preserve the real administrator workspace and existing user data. Never reset, reimport, seed, delete, or alter a database without explicit authorization and an appropriate backup.
- Keep fictional role previews isolated from database-backed administrator pages. Preview role switching is not authentication or authorization.
- Do not expose `.env`, credentials, password hashes, application keys, or personal data. Do not introduce default credentials.
- Preserve existing authentication and authorization checks. New real-data endpoints require server-side role authorization, validation, and CSRF protection where applicable.
- Do not invent official scoring, ranking, tie-breaking, or point allocation rules. Confirm requirements before implementing them.
- Use the existing PHP, Laravel, Blade, Alpine, CSS, and MySQL patterns unless a change is justified. Avoid unnecessary dependencies.
- Verify changes with the available commands below and targeted runtime checks. Report anything not tested. Do not claim a test suite exists if none is configured.

## Skills

Use `.agents/skills/adfc-domain/SKILL.md`, `clean-architecture/SKILL.md`, `frontend-development/SKILL.md`, and `plan-feature/SKILL.md` as relevant.

## Verification

From the project root:

```powershell
php artisan route:list
php artisan view:clear
php artisan view:cache
php -l path\to\changed-file.php
composer validate --no-check-publish
```

Use `php artisan serve` and targeted HTTP or browser checks for changed flows. Database-backed checks require XAMPP MySQL and configured `.env` credentials. Avoid tests against real data that write or destroy records. There is currently no configured automated test suite, npm build, or TypeScript setup.
