# ADFC Event Tabulation — Phase 1 11111jkhjhj

Laravel workspace targeting the competition tables and shared users described by the November 15, 2026 `adfc_onecampus_updated.sql` dump. The dump explicitly selects multiple databases; do not import it over a working server. Verify the schema on the intended server before use. PHP 8.2+, Composer, PDO MySQL and MariaDB are required.

## Event-scoped administrators

An active `access_roles` entry named `Event Tabulation Administrator` assigned in `user_access_roles` with `module_code = event` grants event administration. Organizer, judge and tabulator access similarly requires `Event Tabulation Organizer`, `Event Tabulation Judge` or `Event Tabulation Tabulator` for the same module. These role names are application conventions and require OneCampus approval. When staff accounts are approved or created, missing role definitions are created automatically; inactive existing roles are not reactivated. A general `Administrator` role in another module does not grant event access. Staff may request an account; an event administrator can approve or reject requests or create event-scoped staff accounts. These operations create shared OneCampus users and require institutional authorization and suitable database privileges. Existing shared accounts cannot be attached automatically. The interactive `event-admin:create` command requires a pre-provisioned active role and authorization to create shared users.

### First administrator setup

With OneCampus authorization and the required tables already present, run `php artisan event-admin:setup-code` on the application host. The command displays a private code valid for 30 minutes. On that same host, start the application and open `http://localhost:8000/first-admin-setup`; enter the code and account details. Setup creates the event administrator role if absent, the shared user, the event assignment and a permanent initialization marker in `system_settings` in one transaction. It refuses setup if the role is inactive, the marker exists, or any event-admin assignment exists, including assignments belonging to inactive users. The database account requires appropriate access to `users`, `access_roles`, `user_access_roles`, and `system_settings`. Do not share the code or expose `.env` or private storage. If a code expires, remove `storage/app/private/event-admin-setup.token` locally and generate another; this does not reset the database marker.

## Copying to another Windows device

Run `powershell -ExecutionPolicy Bypass -File .\scripts\build-deployment.ps1` from the project directory. Copy the newly generated timestamped folder under `published` and follow its `SETUP.txt`. Double-click `Setup Server.bat` on the destination device to enter its database server address and credentials locally. The setup window creates an application key if needed and does not test the database connection. The package excludes credentials, database dumps, and private participant photos. It uses the already-installed Composer dependencies and does not include PHP. Do not expose the project root or run legacy migrations on OneCampus.

## Run locally (XAMPP / Windows)

From this directory, run:

```powershell
composer install
Copy-Item .env.example .env
php artisan key:generate
php artisan serve
```

Use only an isolated test database successfully imported and verified by the database administrator; configure its connection in `.env`. Do not import this dump over an existing shared database. Internet access is required for CDN-hosted resources.

Account provisioning and password resets must follow OneCampus policies. Existing sessions are not automatically revoked by this application when a password is changed elsewhere.

Organizer accounts can view published competitions and open their public details from the workspace; unpublished competitions and management actions remain restricted. Pageant score entry by tabulators is not implemented: the current schema does not link a tabulator to an individual judge, so the application cannot enforce the requested one-tabulator-per-judge boundary without a separately approved database change.

New participants must be selected from shared students who have at least one confirmed enrollment in any academic period. Names, student numbers and the latest confirmed enrollment's program/section are copied when the participant is added; later student-record changes do not automatically update those snapshots. Existing participants without a student link remain unchanged for manual review. This application does not migrate or delete existing records.

The administrator screens use database records. Judge scores, results and point allocations are currently read-only; judge score entry, calculation, result finalization and point allocation management are not implemented. Team standings sum only awards associated with finalized results. Event deletion and judge login are not implemented. This is a local development application and requires further security review and backend work before production use.

## Public event information

Open the landing page at `/` to browse published events or access staff login. Publishing an event makes its details, current and future finalized results, its sports matches and live scores, and eligible recorded direct-team point awards public; subsequent edits also appear publicly. Withdrawing the event hides them. Provisional event results and unpublished events remain private. Sports scoreboards show manually entered scores and periods; they do not calculate winners, rankings or points. Refresh the page for updates.

Public team points are partial totals of recorded awards matching the result's team entry, from published events and finalized results only. Individual and mismatched awards are excluded; these totals are not official overall standings and do not calculate positions or ties. Administrator totals may differ, including because they include unpublished events and do not apply the same recipient-consistency filter.

The public rankings section displays up to 100 stored finalized results from published events, grouped by event; it does not calculate overall standings or ties. Event detail pages provide category-specific guidance where the category is exactly Sports, Pageant, or Academic. Candidate photos and academic rounds are not yet supported. Finalized results are displayed irrespective of entry withdrawal or disqualification status; an official treatment for those cases still needs to be defined.

The proposed OneCampus schema contains publication, sports, account and photo tables. **Do not run this project's legacy migrations against the shared database**; they target the old standalone schema and may alter shared tables. A OneCampus administrator must provision event roles before staff can sign in; an event administrator must assign events before a tabulator can manage their matches. Administrators can register teams for events from Participants. Matches with withdrawn or disqualified entries cannot be updated until their entry status is resolved.

## Landing-page photos

Add publicly approved JPG, JPEG, PNG, WebP, or AVIF photos to `public/images/landing`. They appear as the hero background in filename order; use names such as `01-opening.jpg` and `02-competition.jpg`. Landscape images work best. Two temporary backgrounds are displayed only while the folder has no photos. Add at least two photos for automatic rotation every five seconds without controls; visitors who prefer reduced motion see a still image. Photos are decorative, so do not rely on them to communicate essential information.