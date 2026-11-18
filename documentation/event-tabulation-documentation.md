# Event Tabulation System Documentation

This document describes the Event Tabulation subsystem using the application routes and the supplied `adfc_onecampus_updated.sql` schema as references. It does not describe every OneCampus module. Diagrams use Mermaid syntax and can be rendered with a Mermaid-compatible Markdown viewer.

**Implementation status:** Judge score entry and pageant tabulator score entry remain unfinished. Administrators manually enter and finalize results and manually award points. Point rules do not automatically calculate awards. Database tables alone do not establish that a workflow is implemented.

## 2. Use Case Diagram

```mermaid
flowchart LR
    Admin[Event Administrator]
    Organizer[Event Organizer]
    Tabulator[Tabulator]
    Judge[Judge]
    Viewer[Public Viewer]
    subgraph System[Event Tabulation System]
        Login([Sign in])
        Apply([Submit staff application])
        Accounts([Create accounts and review applications])
        Events([Create and edit events])
        Publish([Publish or withdraw events])
        Participants([Manage participants, teams and entries])
        Criteria([Manage criteria and judge assignments])
        Assign([Assign tabulators to events])
        Sports([Create and update sports matches])
        Rules([Record point rules])
        Results([Enter and finalize results])
        Awards([Record point awards])
        Browse([Browse published event information])
        Workspace([Access role workspace])
    end
    Admin --> Login & Accounts & Events & Publish & Participants & Criteria & Assign & Sports & Rules & Results & Awards
    Organizer --> Login & Apply & Events & Workspace
    Tabulator --> Login & Apply & Workspace & Sports
    Judge --> Login & Apply & Workspace
    Viewer --> Browse
```

| Actor | Responsibilities |
|---|---|
| Event Administrator | Manages event data, staff accounts, assignments, publication, manually recorded results, and point awards. |
| Event Organizer | Uses the organizer workspace and authorized event-management functions. |
| Tabulator | Uses the tabulator workspace and authorized sports-match functions. Pageant score entry is unfinished. |
| Judge | Signs in and accesses the judge workspace. Direct score submission is unfinished. |
| Public Viewer | Browses information made available through public event pages. |

## 3. Data Dictionary

This subsystem-focused dictionary summarizes important fields; the SQL dump is authoritative for all columns, defaults, indexes, and constraints. PK means primary key and FK means foreign key.

| Table | Important fields | Purpose |
|---|---|---|
| `users` | `user_id` PK, `username`, `password_hash`, `full_name`, `status`, nullable `student_id` FK | Shared OneCampus accounts. |
| `access_roles` | `role_id` PK, `role_name`, `is_active` | Role definitions. |
| `user_access_roles` | `user_id` FK, `role_id` FK, `module_code` | Module-specific role assignments. |
| `students` | `student_id` PK, `student_number`, names | Shared student records. |
| `enrollments` | `enrollment_id` PK, `student_id` FK, `period_id`, `enrollment_status` | Enrollment records used for participant eligibility. |
| `competitions` | `event_id` PK, `event_name`, `event_category`, `event_date`, `status`, `created_by` FK, `is_published`, `publication_version` | Events and publication status. |
| `competition_participants` | `participant_id` PK, nullable `student_id` FK, `student_reference`, `first_name`, `last_name`, `program_section`, `participant_type`, `status`, `record_uuid` | Participant snapshots and student links. |
| `competition_teams` | `team_id` PK, `team_name`, `department`, `coach_name`, `status`, `record_uuid` | Teams. |
| `competition_team_members` | `team_member_id` PK, `team_id` FK, `participant_id` FK, `record_uuid`, `joined_at` | Team membership. |
| `competition_entries` | `entry_id` PK, `event_id` FK, nullable `participant_id` FK and `team_id` FK, `entry_code`, `status`, `record_uuid` | Individual or team event entries. |
| `competition_criteria` | `criterion_id` PK, `event_id` FK, `criterion_name`, `weight_percentage` decimal(5,2), `maximum_score` decimal(7,2), `display_order`, `record_uuid` | Event-specific criteria. |
| `competition_judges` | `assignment_id` PK, `event_id` FK, `judge_user_id` FK, `status`, `record_uuid` | Judge assignments. |
| `competition_tabulator_assignments` | `event_id` FK, `user_id` FK, `record_uuid` | Tabulator-to-event assignments. |
| `competition_scores` | `score_id` PK, `entry_id` FK, `assignment_id` FK, `criterion_id` FK, `score_value` decimal(7,2), `status`, `record_uuid` | Criterion score records; score entry is unfinished. |
| `competition_results` | `result_id` PK, `entry_id` FK, `total_score` decimal(10,4), `rank_position`, `result_status`, `finalized_at`, `record_uuid` | Manually entered provisional and finalized results. |
| `competition_point_rules` | `point_rule_id` PK, `event_id` FK, `rank_position`, `points_value`, `record_uuid` | Reference points by placement. |
| `competition_point_awards` | `point_award_id` PK, `result_id` FK, nullable `participant_id` and `team_id` FKs, `points_awarded` decimal(8,2), `approved_by` FK, `record_uuid` | Manually entered awards. |
| `sports_matches` | `match_id` PK, `event_id` FK, `entry_a_id` FK, `entry_b_id` FK, scores, period, status, version | Sports match and scoreboard data. |
| `competition_staff_requests` | `id` PK, `full_name`, `username`, `password_hash`, `requested_role`, `status`, `reviewed_by`, `user_id` | Staff application and review data. |
| `competition_participant_photos` | `participant_id` PK/FK, `filename`, `is_public` | Participant photo reference and visibility. |
| `competition_reports`, `competition_sync_queue`, `competition_sync_logs` | See SQL dump | Schema provisions; not evidence of complete reporting or synchronization workflows. |

New participants must be linked to a student with at least one confirmed enrollment in any academic period. Existing unlinked participants may remain. This does not currently require enrollment in the current period.

## 4. Entity Relationship Diagram

This is a subsystem-focused diagram, not the complete OneCampus schema. An entry represents either an individual participant or a team; application validation must enforce that rule.

```mermaid
erDiagram
    USERS ||--o{ USER_ACCESS_ROLES : receives
    ACCESS_ROLES ||--o{ USER_ACCESS_ROLES : defines
    STUDENTS ||--o{ ENROLLMENTS : has
    STUDENTS o|--o| COMPETITION_PARTICIPANTS : linked_to
    USERS ||--o{ COMPETITIONS : creates
    COMPETITIONS ||--o{ COMPETITION_CRITERIA : defines
    COMPETITIONS ||--o{ COMPETITION_ENTRIES : contains
    COMPETITIONS ||--o{ COMPETITION_JUDGES : assigns
    USERS ||--o{ COMPETITION_JUDGES : serves_as
    COMPETITIONS ||--o{ COMPETITION_TABULATOR_ASSIGNMENTS : has
    USERS ||--o{ COMPETITION_TABULATOR_ASSIGNMENTS : receives
    COMPETITION_TEAMS ||--o{ COMPETITION_TEAM_MEMBERS : has
    COMPETITION_PARTICIPANTS ||--o{ COMPETITION_TEAM_MEMBERS : joins
    COMPETITION_PARTICIPANTS o|--o{ COMPETITION_ENTRIES : enters
    COMPETITION_TEAMS o|--o{ COMPETITION_ENTRIES : enters
    COMPETITION_ENTRIES ||--o{ COMPETITION_SCORES : receives
    COMPETITION_JUDGES ||--o{ COMPETITION_SCORES : attributed_to
    COMPETITION_CRITERIA ||--o{ COMPETITION_SCORES : assesses
    COMPETITION_ENTRIES ||--o| COMPETITION_RESULTS : has
    COMPETITIONS ||--o{ COMPETITION_POINT_RULES : defines
    COMPETITION_RESULTS ||--o| COMPETITION_POINT_AWARDS : receives
    COMPETITIONS ||--o{ SPORTS_MATCHES : contains
    COMPETITION_ENTRIES ||--o{ SPORTS_MATCHES : entry_A
    COMPETITION_ENTRIES ||--o{ SPORTS_MATCHES : entry_B
```

## 5. System Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Open Event Tabulation System]
    B --> C{Public viewer or staff?}
    C -->|Public viewer| D[Browse published events and available details]
    D --> Z([End])
    C -->|Staff| E[Sign in]
    E --> F{Credentials and role valid?}
    F -->|No| G[Display error and retry]
    G --> E
    F -->|Yes| H{Role}
    H -->|Administrator| I[Manage accounts, events, entries, criteria and assignments]
    I --> J[Enter provisional result]
    J --> K{Finalize?}
    K -->|No| J
    K -->|Yes| L[Confirm and finalize result]
    L --> M[Optionally enter approved point award]
    M --> N[Publish event when appropriate]
    H -->|Organizer| O[Access authorized organizer functions]
    H -->|Tabulator| P[Access workspace and authorized sports matches]
    H -->|Judge| Q[Access judge workspace]
    N --> R[Sign out]
    O --> R
    P --> R
    Q --> R
    R --> Z
```

Staff registration and one-time administrator setup are alternative paths before sign-in when configured and permitted.

## 6. Program Flowchart: Manual Results and Awards

```mermaid
flowchart TD
    A([Start]) --> B[Administrator opens Rankings]
    B --> C[Select registered event entry]
    C --> D[Enter official score and placement]
    D --> E{Valid and no existing result?}
    E -->|No| F[Show validation error]
    F --> C
    E -->|Yes| G[Save result as Provisional]
    G --> H[Administrator reviews result]
    H --> I{Confirm finalization?}
    I -->|No| J[Keep result provisional]
    I -->|Yes| K[Mark result Finalized]
    K --> L{Award approved points?}
    L -->|No| Z([End])
    L -->|Yes| M[Enter approved point amount]
    M --> N{Valid finalized result and no existing award?}
    N -->|No| O[Show validation error]
    O --> M
    N -->|Yes| P[Save point award]
    P --> Z
    J --> Z
```

Finalized results and recorded awards cannot currently be edited through the system; verify values before confirmation. The application does not automatically calculate rankings or apply point rules.

## 7. Wireframes

These are conceptual text wireframes, not exact screenshots.

### Public landing page

```text
+------------------------------------------------------------+
| ADFC LOGO    EVENT TABULATION SYSTEM         [ Staff Login ] |
+------------------------------------------------------------+
|                   FEATURED EVENT SLIDER                     |
|               [ Previous ]        [ Next ]                  |
+------------------------------------------------------------+
| Published Events                                            |
| +----------------------+  +----------------------+          |
| | Event name           |  | Event name           |          |
| | Date and category    |  | Date and category    |          |
| | [ View details ]     |  | [ View details ]     |          |
| +----------------------+  +----------------------+          |
+------------------------------------------------------------+
```

### Administrator dashboard

```text
+-------------------+----------------------------------------+
| ADFC EVENT SYSTEM | Dashboard                    [ Sign out ]|
| Dashboard         +----------------------------------------+
| Events            | Events   Participants   Teams          |
| Participants      | [count]  [count]        [count]         |
| Teams             |                                        |
| Judges            | Recent / upcoming events               |
| Criteria          | +------------------------------------+ |
| Scores            | | Event | Date | Status | [ View ]   | |
| Rankings          | +------------------------------------+ |
| Points            |                                        |
| Sports matches    |                                        |
| Staff accounts    |                                        |
+-------------------+----------------------------------------+
```

### Staff account creation

```text
+--------------------------------------------------+
| Create Staff Account                             |
| Role:       [ Event Organizer                v ] |
| Employee:   [ Type to search employees         ] |
| Username:   [                                 ] |
| Password:   [                           eye   ] |
|             [ Cancel ]   [ Create account ]      |
+--------------------------------------------------+
```

For tabulators, the picker may include eligible students and employees. For event organizers, it is limited to employees.

### Sports scoreboard

```text
+----------------------------------------------------------+
|                       MATCH # 001                        |
|     TEAM A                 TIME                 TEAM B   |
|       00                   10:00                  00     |
|                   SHOT CLOCK: 24                          |
| Period: [ 1st v ]                  Status: [ Ongoing v ] |
| Team A [ - ] [ score ] [ + ]  Team B [ - ] [ score ] [ + ]|
|                      [ Save match ]                      |
+----------------------------------------------------------+
```

The clock shown is illustrative and does not establish a persistent or automatically running game clock.

### Rankings and awards

```text
+----------------------------------------------------------+
| Rankings                   [ Record provisional result ] |
| Event | Entry | Score | Rank | Status | Actions           |
| ...   | ...   | ...   | ...  | ...    | [ Finalize ]     |
| Approved points: [              ]      [ Award points ]  |
+----------------------------------------------------------+
```

## 8. Database

| Item | Description |
|---|---|
| Database name in supplied dump | `adfc_onecampus` |
| Database engine | MariaDB/MySQL-compatible; tables shown use InnoDB. |
| Schema reference | `C:\Users\Bmax\Documents\Event-Syst\adfc_onecampus_updated.sql` |
| Subsystem tables | Primarily `competitions`, `competition_*`, and `sports_matches`. |
| Shared tables | Include `users`, `students`, `enrollments`, `access_roles`, and `user_access_roles`. |
| Connection | Local or reachable remote database, subject to settings, network access and database permissions. |

The dump is a reference, not proof of the remote server's actual schema or a successful import. Do not import it over a working shared database. Verify schema compatibility and permissions on a separate test database first.