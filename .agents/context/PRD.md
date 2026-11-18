# Product Context

## Purpose

ADFC Event Tabulation supports organizing college competitions and displaying competition-related information. The application combines a database-backed administrator workspace with separate, fictional role interface previews.

## Current administrator capabilities

- Administrator sign-in and sign-out; dashboard counts and event listings from MySQL.
- Create and edit events and participants; create teams, assign team members, and register individual event entries.
- Create judge accounts and assign judges; create and edit event criteria. Criteria with existing scores cannot be edited.
- Read-only views of recorded scores, result summaries, point rules, point awards, and team standings. Standings sum direct team awards associated with finalized results.

## Public role previews

Organizer, judge, tabulator, and viewer interfaces use fictional data in `resources/role-demo.php`. Browser interactions do not persist data. Public preview role selection is not a security system. Viewer preview is read-only; judge preview is limited to fictional assigned work. Existing administrator login remains separate.

Viewers are intended to browse public information without an account or profile. A real public viewer must expose only information approved for publication; the existing viewer is still a fictional preview.

## Not yet implemented

Judge login, real score entry and submission, scoring calculations, ranking generation, result finalization, point allocation and award management, team event registration, and deletion. Reports, synchronization, external integrations, and audit workflows are not implemented merely because tables exist.

Do not characterize illustrative placement points as official rules. Confirm requirements before expanding these capabilities. The schema includes Administrator, Judge, and Tabulator user roles; Organizer and Viewer currently exist only as previews.

The tabulator role preview includes fictional competition examples with local-only sport score controls and pageant and academic illustrations. These do not represent configured real events, implement official scoring rules, or save results. Real sport scoreboards and judge scoring remain unimplemented.
