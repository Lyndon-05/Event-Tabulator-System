# Architecture

## Stack

PHP 8.2 or later, Laravel 12, Blade, MySQL or MariaDB, and XAMPP for local development. The UI uses Tailwind CDN, Alpine.js, Lucide, Chart.js, Google Fonts, and project CSS. CDN assets require internet access. Composer dependencies are defined in `composer.json`; there is no configured npm build pipeline.

## Entry points and routes

- `routes/web.php`: `/` landing page, `/login` admin login, `/logout`, protected administrator pages, and public `/demo/{role}/{section?}` previews.
- `app/Http/Controllers/LoginController.php`: administrator login, session regeneration, and logout.
- `app/Http/Middleware/Administrator.php`: checks the session's administrator user against the database on protected requests.
- `app/Http/Controllers/AdminController.php`: database-backed administrator reads and existing create/update actions.
- `app/Http/Controllers/RoleDemoController.php`: restricts preview sections using the fictional navigation configuration.
- `routes/console.php`: interactive `admin:create` command; do not create default accounts automatically.

## Views and assets

- `resources/views/landing.blade.php` and `login.blade.php`: public entry pages.
- `resources/views/admin/`: database-backed administrator views.
- `resources/views/demo/`: role-preview pages; `resources/role-demo.php` contains fictional data and preview navigation.
- `resources/views/components/`: shared layouts, cards, badges, and modal components. Admin and demo layouts are distinct.
- `public/app.css`, `public/theme.css`, and `public/landing.css`: existing visual styles. Legacy `resources/views/pages/` and `resources/demo.php` are not used by current routes; verify usage before modifying or deleting them.

## Data boundaries

Administrator routes query MySQL using Laravel's query builder. Public previews must not read or mutate real competition data. A demo role switch changes navigation only and must never authorize database access. State-changing admin routes use server validation and are behind administrator middleware. Preserve and strengthen these boundaries when extending the application.

The interactive admin:password command changes an administrator password using a hidden prompt; it does not invalidate existing sessions.
