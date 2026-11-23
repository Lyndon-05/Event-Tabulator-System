# Event-Syst Data Dictionary

## Scope and interpretation

This subsystem dictionary accompanies the updated draw.io diagrams. Baseline column definitions are transcribed from the supplied SQL dump. Later features are listed separately from Laravel migrations; neither source verifies the installed database. Baseline lists all columns in each selected CREATE TABLE, but primary keys, foreign keys and indexes can be declared separately in the dump and are not inferred from column definitions. Consult the dump for complete constraints. Shared OneCampus tables include fields outside this subsystem.

Sources: `C:\Users\Bmax\Documents\Event-Syst\adfc_onecampus_updated.sql` and `C:\xampp\htdocs\Event-Syst\database\migrations`. Do not import the dump or run legacy migrations against a working shared database.

Common notation: `NOT NULL` means a value is required by the declaration; `DEFAULT NULL` allows null. SQL types and defaults below are as written in the reference. `record_uuid` is an application-generated record identifier.

## Key relationships and business meaning

- Shared users obtain module-specific roles through `user_access_roles`; students and enrollments are shared OneCampus data.
- New participants must link to a student with at least one confirmed enrollment; legacy participants can be unlinked.
- Competitions have entries; an entry represents either an individual participant or a team, subject to application validation.
- Judges, criteria, scores, results, rules, awards, staff assignments and sports matches support event workflows.
- Finalization and publication are separate. Configured sports results and pageant features depend on their installed schema and authorization.
- Reports and sync tables are schema provisions, not proof of operational workflows.

## Baseline SQL dump: full column declarations

### `users`

| Column | SQL declaration in reference dump |
|---|---|
| `user_id` | `int(10) UNSIGNED NOT NULL` |
| `user_uid` | `varchar(40) DEFAULT NULL` |
| `username` | `varchar(100) DEFAULT NULL` |
| `email` | `varchar(190) DEFAULT NULL` |
| `password_hash` | `varchar(255) NOT NULL` |
| `full_name` | `varchar(190) NOT NULL` |
| `status` | `enum('Active','Inactive','Pending','Disabled','Suspended') NOT NULL DEFAULT 'Active'` |
| `student_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `last_login` | `datetime DEFAULT NULL` |
| `email_verified_at` | `datetime DEFAULT NULL` |
| `must_change_password` | `tinyint(1) NOT NULL DEFAULT 0` |
| `session_version` | `int(10) UNSIGNED NOT NULL DEFAULT 1` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `updated_at` | `timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()` |
| `contact_phone` | `varchar(40) DEFAULT NULL` |
| `failed_login_attempts` | `int(11) NOT NULL DEFAULT 0` |
| `locked_until` | `datetime(6) DEFAULT NULL` |

### `access_roles`

| Column | SQL declaration in reference dump |
|---|---|
| `role_id` | `int(10) UNSIGNED NOT NULL` |
| `role_name` | `varchar(100) NOT NULL` |
| `description` | `text DEFAULT NULL` |
| `is_active` | `tinyint(1) NOT NULL DEFAULT 1` |

### `user_access_roles`

| Column | SQL declaration in reference dump |
|---|---|
| `user_id` | `int(10) UNSIGNED NOT NULL` |
| `role_id` | `int(10) UNSIGNED NOT NULL` |
| `module_code` | `varchar(40) NOT NULL` |

### `students`

| Column | SQL declaration in reference dump |
|---|---|
| `student_id` | `int(10) UNSIGNED NOT NULL` |
| `student_number` | `varchar(30) DEFAULT NULL` |
| `student_type` | `varchar(25) NOT NULL` |
| `first_name` | `varchar(50) NOT NULL` |
| `middle_name` | `varchar(50) DEFAULT NULL` |
| `last_name` | `varchar(50) NOT NULL` |
| `extension_name` | `varchar(20) DEFAULT NULL` |
| `email` | `varchar(100) DEFAULT NULL` |
| `gender` | `varchar(10) DEFAULT NULL` |
| `birthdate` | `date DEFAULT NULL` |
| `contact_number` | `varchar(20) DEFAULT NULL` |
| `home_address` | `varchar(255) DEFAULT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `updated_at` | `timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()` |
| `student_uid` | `varchar(40) DEFAULT NULL` |
| `lrn` | `varchar(40) DEFAULT NULL` |
| `birth_place` | `varchar(150) DEFAULT NULL` |
| `civil_status` | `varchar(40) DEFAULT NULL` |
| `nationality` | `varchar(50) DEFAULT NULL` |
| `education_level` | `enum('College','Senior High') DEFAULT NULL` |
| `grade_level` | `varchar(15) DEFAULT NULL` |
| `school_id` | `int(11) DEFAULT NULL` |
| `strand_id` | `int(11) DEFAULT NULL` |
| `specialization_id` | `int(11) DEFAULT NULL` |
| `previous_school` | `varchar(180) DEFAULT NULL` |
| `admission_date` | `date DEFAULT NULL` |
| `record_status` | `enum('Active','Inactive','Graduated','Transferred') NOT NULL DEFAULT 'Active'` |
| `religion` | `varchar(100) DEFAULT NULL COMMENT 'Optional; from the school registration form'` |
| `birth_city_municipality` | `varchar(120) DEFAULT NULL` |
| `birth_province` | `varchar(120) DEFAULT NULL` |
| `home_house_number` | `varchar(80) DEFAULT NULL` |
| `home_street_barangay` | `varchar(180) DEFAULT NULL` |
| `home_city_municipality` | `varchar(120) DEFAULT NULL` |
| `home_province` | `varchar(120) DEFAULT NULL` |

### `enrollments`

| Column | SQL declaration in reference dump |
|---|---|
| `enrollment_id` | `int(10) UNSIGNED NOT NULL` |
| `enrollment_number` | `varchar(35) DEFAULT NULL` |
| `pre_enrollment_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `enrollment_method` | `enum('Direct','Pre-Enrollment') NOT NULL DEFAULT 'Pre-Enrollment'` |
| `student_id` | `int(10) UNSIGNED NOT NULL` |
| `program_id` | `int(10) UNSIGNED NOT NULL` |
| `period_id` | `int(10) UNSIGNED NOT NULL` |
| `year_level` | `tinyint(3) UNSIGNED NOT NULL` |
| `block_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `enrollment_status` | `enum('Pending','Confirmed','Cancelled') NOT NULL DEFAULT 'Pending'` |
| `student_load` | `enum('Regular','Irregular') NOT NULL DEFAULT 'Regular'` |
| `irregular_details` | `varchar(255) DEFAULT NULL` |
| `remarks` | `varchar(255) DEFAULT NULL` |
| `verified_by` | `int(10) UNSIGNED DEFAULT NULL` |
| `confirmed_by` | `int(10) UNSIGNED DEFAULT NULL` |
| `confirmed_at` | `datetime DEFAULT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `updated_at` | `timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()` |
| `registration_student_type` | `enum('New','Old') DEFAULT NULL` |
| `major_field` | `varchar(120) DEFAULT NULL` |
| `minor_field` | `varchar(120) DEFAULT NULL` |
| `registration_received_at` | `datetime DEFAULT NULL` |
| `registration_received_by` | `int(10) UNSIGNED DEFAULT NULL` |

### `competitions`

| Column | SQL declaration in reference dump |
|---|---|
| `event_id` | `int(10) UNSIGNED NOT NULL` |
| `event_name` | `varchar(150) NOT NULL` |
| `event_category` | `varchar(100) NOT NULL` |
| `description` | `text DEFAULT NULL` |
| `event_date` | `date DEFAULT NULL` |
| `status` | `enum('Upcoming','Ongoing','Completed') NOT NULL DEFAULT 'Upcoming'` |
| `created_by` | `int(10) UNSIGNED NOT NULL` |
| `record_uuid` | `char(36) NOT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `updated_at` | `timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()` |
| `is_published` | `tinyint(1) NOT NULL DEFAULT 0` |
| `publication_version` | `bigint(20) UNSIGNED NOT NULL DEFAULT 0` |

### `competition_participants`

| Column | SQL declaration in reference dump |
|---|---|
| `participant_id` | `int(10) UNSIGNED NOT NULL` |
| `student_reference` | `varchar(100) DEFAULT NULL` |
| `first_name` | `varchar(100) NOT NULL` |
| `last_name` | `varchar(100) NOT NULL` |
| `program_section` | `varchar(150) DEFAULT NULL` |
| `participant_type` | `enum('Individual','Team Member') NOT NULL DEFAULT 'Individual'` |
| `status` | `enum('Active','Inactive') NOT NULL DEFAULT 'Active'` |
| `record_uuid` | `char(36) NOT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `updated_at` | `timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()` |
| `student_id` | `int(10) UNSIGNED DEFAULT NULL` |

### `competition_teams`

| Column | SQL declaration in reference dump |
|---|---|
| `team_id` | `int(10) UNSIGNED NOT NULL` |
| `team_name` | `varchar(150) NOT NULL` |
| `department` | `varchar(150) DEFAULT NULL` |
| `coach_name` | `varchar(150) DEFAULT NULL` |
| `status` | `enum('Active','Inactive') NOT NULL DEFAULT 'Active'` |
| `record_uuid` | `char(36) NOT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `updated_at` | `timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()` |

### `competition_team_members`

| Column | SQL declaration in reference dump |
|---|---|
| `team_member_id` | `int(10) UNSIGNED NOT NULL` |
| `team_id` | `int(10) UNSIGNED NOT NULL` |
| `participant_id` | `int(10) UNSIGNED NOT NULL` |
| `record_uuid` | `char(36) NOT NULL` |
| `joined_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

### `competition_entries`

| Column | SQL declaration in reference dump |
|---|---|
| `entry_id` | `int(10) UNSIGNED NOT NULL` |
| `event_id` | `int(10) UNSIGNED NOT NULL` |
| `participant_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `team_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `entry_code` | `varchar(30) NOT NULL` |
| `status` | `enum('Registered','Withdrawn','Disqualified') NOT NULL DEFAULT 'Registered'` |
| `record_uuid` | `char(36) NOT NULL` |
| `registered_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

### `competition_judges`

| Column | SQL declaration in reference dump |
|---|---|
| `assignment_id` | `int(10) UNSIGNED NOT NULL` |
| `event_id` | `int(10) UNSIGNED NOT NULL` |
| `judge_user_id` | `int(10) UNSIGNED NOT NULL` |
| `status` | `enum('Active','Inactive') NOT NULL DEFAULT 'Active'` |
| `record_uuid` | `char(36) NOT NULL` |
| `assigned_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

### `competition_criteria`

| Column | SQL declaration in reference dump |
|---|---|
| `criterion_id` | `int(10) UNSIGNED NOT NULL` |
| `event_id` | `int(10) UNSIGNED NOT NULL` |
| `criterion_name` | `varchar(150) NOT NULL` |
| `description` | `text DEFAULT NULL` |
| `weight_percentage` | `decimal(5,2) NOT NULL` |
| `maximum_score` | `decimal(7,2) NOT NULL` |
| `display_order` | `int(10) UNSIGNED NOT NULL DEFAULT 1` |
| `record_uuid` | `char(36) NOT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

### `competition_scores`

| Column | SQL declaration in reference dump |
|---|---|
| `score_id` | `int(10) UNSIGNED NOT NULL` |
| `entry_id` | `int(10) UNSIGNED NOT NULL` |
| `assignment_id` | `int(10) UNSIGNED NOT NULL` |
| `criterion_id` | `int(10) UNSIGNED NOT NULL` |
| `score_value` | `decimal(7,2) NOT NULL` |
| `status` | `enum('Draft','Submitted','Approved') NOT NULL DEFAULT 'Draft'` |
| `record_uuid` | `char(36) NOT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `updated_at` | `timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()` |

### `competition_results`

| Column | SQL declaration in reference dump |
|---|---|
| `result_id` | `int(10) UNSIGNED NOT NULL` |
| `entry_id` | `int(10) UNSIGNED NOT NULL` |
| `total_score` | `decimal(10,4) NOT NULL DEFAULT 0.0000` |
| `rank_position` | `int(10) UNSIGNED DEFAULT NULL` |
| `result_status` | `enum('Provisional','Finalized') NOT NULL DEFAULT 'Provisional'` |
| `calculated_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `finalized_at` | `timestamp NULL DEFAULT NULL` |
| `record_uuid` | `char(36) NOT NULL` |

### `competition_point_rules`

| Column | SQL declaration in reference dump |
|---|---|
| `point_rule_id` | `int(10) UNSIGNED NOT NULL` |
| `event_id` | `int(10) UNSIGNED NOT NULL` |
| `rank_position` | `int(10) UNSIGNED NOT NULL` |
| `points_value` | `decimal(8,2) NOT NULL DEFAULT 0.00` |
| `record_uuid` | `char(36) NOT NULL` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

### `competition_point_awards`

| Column | SQL declaration in reference dump |
|---|---|
| `point_award_id` | `int(10) UNSIGNED NOT NULL` |
| `result_id` | `int(10) UNSIGNED NOT NULL` |
| `participant_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `team_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `points_awarded` | `decimal(8,2) NOT NULL DEFAULT 0.00` |
| `approved_by` | `int(10) UNSIGNED NOT NULL` |
| `record_uuid` | `char(36) NOT NULL` |
| `awarded_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

### `competition_tabulator_assignments`

| Column | SQL declaration in reference dump |
|---|---|
| `event_id` | `int(10) UNSIGNED NOT NULL` |
| `user_id` | `int(10) UNSIGNED NOT NULL` |
| `record_uuid` | `char(36) NOT NULL` |
| `created_at` | `timestamp NULL DEFAULT NULL` |
| `updated_at` | `timestamp NULL DEFAULT NULL` |

### `competition_staff_requests`

| Column | SQL declaration in reference dump |
|---|---|
| `id` | `bigint(20) UNSIGNED NOT NULL` |
| `full_name` | `varchar(150) NOT NULL` |
| `username` | `varchar(50) NOT NULL` |
| `password_hash` | `varchar(255) NOT NULL` |
| `requested_role` | `varchar(30) NOT NULL` |
| `status` | `varchar(20) NOT NULL DEFAULT 'Pending'` |
| `reviewed_by` | `int(10) UNSIGNED DEFAULT NULL` |
| `reviewed_at` | `timestamp NULL DEFAULT NULL` |
| `created_at` | `timestamp NULL DEFAULT NULL` |
| `updated_at` | `timestamp NULL DEFAULT NULL` |
| `user_id` | `int(10) UNSIGNED DEFAULT NULL` |

### `competition_participant_photos`

| Column | SQL declaration in reference dump |
|---|---|
| `participant_id` | `int(10) UNSIGNED NOT NULL` |
| `filename` | `varchar(80) NOT NULL` |
| `created_at` | `timestamp NULL DEFAULT NULL` |
| `updated_at` | `timestamp NULL DEFAULT NULL` |
| `is_public` | `tinyint(1) NOT NULL DEFAULT 0` |

### `sports_matches`

| Column | SQL declaration in reference dump |
|---|---|
| `match_id` | `bigint(20) UNSIGNED NOT NULL` |
| `event_id` | `int(10) UNSIGNED NOT NULL` |
| `entry_a_id` | `int(10) UNSIGNED NOT NULL` |
| `entry_b_id` | `int(10) UNSIGNED NOT NULL` |
| `sport` | `enum('basketball','volleyball','other') NOT NULL` |
| `sport_label` | `varchar(100) DEFAULT NULL` |
| `score_a` | `int(10) UNSIGNED DEFAULT NULL` |
| `score_b` | `int(10) UNSIGNED DEFAULT NULL` |
| `period` | `varchar(100) DEFAULT NULL` |
| `status` | `enum('scheduled','ongoing','completed') NOT NULL DEFAULT 'scheduled'` |
| `version` | `int(10) UNSIGNED NOT NULL DEFAULT 0` |
| `created_at` | `timestamp NULL DEFAULT NULL` |
| `updated_at` | `timestamp NULL DEFAULT NULL` |

### `competition_reports`

| Column | SQL declaration in reference dump |
|---|---|
| `report_id` | `int(10) UNSIGNED NOT NULL` |
| `event_id` | `int(10) UNSIGNED DEFAULT NULL` |
| `report_type` | `varchar(100) NOT NULL` |
| `file_path` | `varchar(255) DEFAULT NULL` |
| `generated_by` | `int(10) UNSIGNED NOT NULL` |
| `generated_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

### `competition_sync_queue`

| Column | SQL declaration in reference dump |
|---|---|
| `sync_id` | `bigint(20) UNSIGNED NOT NULL` |
| `record_uuid` | `char(36) NOT NULL` |
| `table_name` | `varchar(100) NOT NULL` |
| `operation` | `enum('Create','Update','Delete') NOT NULL` |
| `payload` | `longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`payload`))` |
| `record_version` | `int(10) UNSIGNED NOT NULL DEFAULT 1` |
| `sync_status` | `enum('Pending','Processing','Synchronized','Failed','Conflict') NOT NULL DEFAULT 'Pending'` |
| `attempts` | `int(10) UNSIGNED NOT NULL DEFAULT 0` |
| `created_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |
| `synced_at` | `timestamp NULL DEFAULT NULL` |

### `competition_sync_logs`

| Column | SQL declaration in reference dump |
|---|---|
| `integration_log_id` | `bigint(20) UNSIGNED NOT NULL` |
| `service_name` | `varchar(150) NOT NULL` |
| `request_type` | `varchar(50) NOT NULL` |
| `reference_id` | `varchar(100) DEFAULT NULL` |
| `response_status` | `varchar(50) NOT NULL` |
| `error_message` | `text DEFAULT NULL` |
| `requested_at` | `timestamp NOT NULL DEFAULT current_timestamp()` |

## Later migration-defined tables

The following are extracted from later migration definitions, not verified installed tables. Column declarations preserve Laravel types and modifiers. Relationship, index and uniqueness declarations are included as written; `timestamps()` adds created_at and updated_at. Check each migration for full context.

### `competition_pageant_judge_tabulator_pairs`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_17_000001_create_pageant_judge_tabulator_pairs.php`

```php
$table->bigIncrements('id');
$table->unsignedInteger('assignment_id');
$table->unsignedInteger('primary_user_id');
$table->unsignedInteger('backup_user_id')->nullable();
$table->unsignedInteger('active_user_id');
$table->unsignedInteger('activated_by')->nullable();
$table->text('activation_reason')->nullable();
$table->timestamp('activated_at')->nullable();
$table->timestamps();
$table->unique('assignment_id', 'comp_pageant_pair_assignment_unique');
$table->foreign('assignment_id', 'comp_pageant_pair_judge_fk')->references('assignment_id')->on('competition_judges');
$table->foreign('primary_user_id', 'comp_pageant_pair_primary_fk')->references('user_id')->on('users');
$table->foreign('backup_user_id', 'comp_pageant_pair_backup_fk')->references('user_id')->on('users');
$table->foreign('active_user_id', 'comp_pageant_pair_active_fk')->references('user_id')->on('users');
$table->foreign('activated_by', 'comp_pageant_pair_activator_fk')->references('user_id')->on('users');
```

### `competition_pageant_rounds`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_17_000002_create_pageant_rounds.php`

```php
$table->bigIncrements('id');
$table->unsignedInteger('event_id');
$table->string('name', 150);
$table->unsignedInteger('round_order');
$table->decimal('weight', 5, 2);
$table->unsignedInteger('advance_count')->nullable();
$table->timestamps();
$table->unique(['event_id', 'round_order'], 'comp_pageant_round_order_unique');
$table->foreign('event_id', 'comp_pageant_round_event_fk')->references('event_id')->on('competitions');
```

### `competition_pageant_round_criteria`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_17_000002_create_pageant_rounds.php`

```php
$table->bigIncrements('id');
$table->unsignedBigInteger('round_id');
$table->string('name', 150);
$table->decimal('weight', 5, 2);
$table->decimal('maximum_score', 7, 2);
$table->foreign('round_id', 'comp_pageant_criterion_round_fk')->references('id')->on('competition_pageant_rounds');
```

### `competition_pageant_round_scores`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_17_000002_create_pageant_rounds.php`

```php
$table->bigIncrements('id');
$table->unsignedBigInteger('criterion_id');
$table->unsignedInteger('assignment_id');
$table->unsignedInteger('entry_id');
$table->unsignedInteger('recorded_by');
$table->decimal('score', 7, 2);
$table->timestamps();
$table->unique(['criterion_id', 'assignment_id', 'entry_id'], 'pageant_score_unique');
$table->foreign('criterion_id', 'comp_pageant_score_criterion_fk')->references('id')->on('competition_pageant_round_criteria');
$table->foreign('assignment_id', 'comp_pageant_score_judge_fk')->references('assignment_id')->on('competition_judges');
$table->foreign('entry_id', 'comp_pageant_score_entry_fk')->references('entry_id')->on('competition_entries');
$table->foreign('recorded_by', 'comp_pageant_score_recorder_fk')->references('user_id')->on('users');
```

### `competition_pageant_panel_judges`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_18_000001_create_competition_pageant_panel_judges.php`

```php
$table->bigIncrements('id');
$table->unsignedInteger('event_id');
$table->string('label', 100);
$table->unsignedInteger('primary_user_id');
$table->unsignedInteger('backup_user_id');
$table->unsignedInteger('active_user_id');
$table->timestamp('deleted_at')->nullable();
$table->timestamps();
$table->unique(['event_id', 'label'], 'comp_pageant_panel_label_unique');
$table->foreign('event_id', 'comp_panel_event_fk')->references('event_id')->on('competitions');
$table->foreign('primary_user_id', 'comp_panel_primary_fk')->references('user_id')->on('users');
$table->foreign('backup_user_id', 'comp_panel_backup_fk')->references('user_id')->on('users');
$table->foreign('active_user_id', 'comp_panel_active_fk')->references('user_id')->on('users');
```

### `competition_pageant_categories`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_18_000002_create_competition_pageant_category_workflow.php`

```php
$t->bigIncrements('id');
$t->unsignedInteger('event_id');
$t->unsignedTinyInteger('category_order');
$t->string('name', 100);
$t->decimal('maximum_score', 7, 2);
$t->timestamp('closed_at')->nullable();
$t->unsignedInteger('closed_by')->nullable();
$t->timestamps();
$t->unique(['event_id', 'category_order'], 'comp_pg_category_order_uq');
$t->foreign('event_id', 'comp_pg_category_event_fk')->references('event_id')->on('competitions');
$t->foreign('closed_by', 'comp_pg_category_closer_fk')->references('user_id')->on('users');
```

### `competition_pageant_category_scores`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_18_000002_create_competition_pageant_category_workflow.php`

```php
$t->bigIncrements('id');
$t->unsignedBigInteger('category_id');
$t->unsignedBigInteger('judge_id');
$t->unsignedInteger('entry_id');
$t->unsignedInteger('recorded_by');
$t->decimal('score', 7, 2);
$t->timestamps();
$t->unique(['category_id', 'judge_id', 'entry_id'], 'comp_pg_category_score_uq');
$t->foreign('category_id', 'comp_pg_score_category_fk')->references('id')->on('competition_pageant_categories');
$t->foreign('judge_id', 'comp_pg_score_judge_fk')->references('id')->on('competition_pageant_panel_judges');
$t->foreign('entry_id', 'comp_pg_score_entry_fk')->references('entry_id')->on('competition_entries');
$t->foreign('recorded_by', 'comp_pg_score_recorder_fk')->references('user_id')->on('users');
```

### `competition_pageant_takeovers`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_18_000002_create_competition_pageant_category_workflow.php`

```php
$t->bigIncrements('id');
$t->unsignedBigInteger('judge_id')->unique('comp_pg_takeover_judge_uq');
$t->unsignedInteger('activated_by');
$t->text('reason');
$t->timestamp('activated_at');
$t->foreign('judge_id', 'comp_pg_takeover_judge_fk')->references('id')->on('competition_pageant_panel_judges');
$t->foreign('activated_by', 'comp_pg_takeover_admin_fk')->references('user_id')->on('users');
```

### `competition_event_schedules`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_18_000003_create_competition_event_schedules.php`

```php
$table->unsignedInteger('event_id')->primary();
$table->string('venue', 255)->nullable();
$table->time('start_time')->nullable();
$table->time('end_time')->nullable();
$table->foreign('event_id', 'comp_event_schedule_event_fk')->references('event_id')->on('competitions')->cascadeOnDelete();
```

### `competition_volleyball_sets`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_18_000004_create_competition_volleyball_sets.php`

```php
$table->unsignedBigInteger('match_id');
$table->unsignedTinyInteger('set_number');
$table->unsignedInteger('score_a');
$table->unsignedInteger('score_b');
$table->primary(['match_id', 'set_number'], 'comp_volleyball_sets_pk');
$table->foreign('match_id', 'comp_volleyball_sets_match_fk')->references('match_id')->on('sports_matches')->cascadeOnDelete();
```

### `competition_pageant_segments`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000001_create_competition_pageant_segments.php`

```php
$table->bigIncrements('id');
$table->unsignedInteger('event_id');
$table->unsignedBigInteger('source_category_id')->nullable()->unique('comp_pg_segment_source_uq');
$table->string('name', 100);
$table->unsignedInteger('segment_order');
$table->timestamp('locked_at')->nullable();
$table->unsignedInteger('locked_by')->nullable();
$table->timestamps();
$table->unique(['event_id','segment_order'], 'comp_pg_segment_order_uq');
$table->foreign('event_id', 'comp_pg_segment_event_fk')->references('event_id')->on('competitions');
$table->foreign('source_category_id', 'comp_pg_segment_source_fk')->references('id')->on('competition_pageant_categories');
$table->foreign('locked_by', 'comp_pg_segment_locker_fk')->references('user_id')->on('users');
```

### `competition_pageant_segment_criteria`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000001_create_competition_pageant_segments.php`

```php
$table->bigIncrements('id');
$table->unsignedBigInteger('segment_id');
$table->string('name', 100);
$table->decimal('weight', 5, 2);
$table->decimal('minimum_score', 7, 2)->default(0);
$table->decimal('maximum_score', 7, 2);
$table->foreign('segment_id', 'comp_pg_seg_criterion_fk')->references('id')->on('competition_pageant_segments');
```

### `competition_pageant_segment_scores`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000001_create_competition_pageant_segments.php`

```php
$table->bigIncrements('id');
$table->unsignedBigInteger('criterion_id');
$table->unsignedBigInteger('judge_id');
$table->unsignedInteger('entry_id');
$table->unsignedInteger('recorded_by');
$table->unsignedBigInteger('source_score_id')->nullable()->unique('comp_pg_seg_score_source_uq');
$table->decimal('score', 7, 2);
$table->timestamps();
$table->unique(['criterion_id','judge_id','entry_id'], 'comp_pg_seg_score_uq');
$table->foreign('criterion_id', 'comp_pg_seg_score_criterion_fk')->references('id')->on('competition_pageant_segment_criteria');
$table->foreign('judge_id', 'comp_pg_seg_score_judge_fk')->references('id')->on('competition_pageant_panel_judges');
$table->foreign('entry_id', 'comp_pg_seg_score_entry_fk')->references('entry_id')->on('competition_entries');
$table->foreign('recorded_by', 'comp_pg_seg_score_recorder_fk')->references('user_id')->on('users');
$table->foreign('source_score_id', 'comp_pg_seg_score_source_fk')->references('id')->on('competition_pageant_category_scores');
```

### `competition_pageant_score_audit`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000002_create_competition_pageant_score_audit.php`

```php
$table->bigIncrements('id');
$table->unsignedBigInteger('score_id');
$table->decimal('previous_score', 7, 2)->nullable();
$table->decimal('new_score', 7, 2);
$table->unsignedInteger('changed_by');
$table->timestamp('changed_at');
$table->foreign('score_id', 'comp_pg_audit_score_fk')->references('id')->on('competition_pageant_category_scores');
$table->foreign('changed_by', 'comp_pg_audit_user_fk')->references('user_id')->on('users');
```

### `competition_pageant_category_rosters`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000003_create_competition_pageant_category_rosters.php`

```php
$table->unsignedBigInteger('category_id')->primary();
$table->timestamp('captured_at');
$table->foreign('category_id', 'comp_pg_roster_category_fk')->references('id')->on('competition_pageant_categories');
```

### `competition_pageant_category_roster_judges`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000003_create_competition_pageant_category_rosters.php`

```php
$table->unsignedBigInteger('category_id');
$table->unsignedBigInteger('judge_id');
$table->string('label', 100);
$table->primary(['category_id', 'judge_id'], 'comp_pg_roster_judges_pk');
$table->foreign('category_id', 'comp_pg_roster_j_cat_fk')->references('category_id')->on('competition_pageant_category_rosters');
$table->foreign('judge_id', 'comp_pg_roster_j_judge_fk')->references('id')->on('competition_pageant_panel_judges');
```

### `competition_pageant_category_roster_entries`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000003_create_competition_pageant_category_rosters.php`

```php
$table->unsignedBigInteger('category_id');
$table->unsignedInteger('entry_id');
$table->string('entry_code', 30);
$table->string('first_name', 100);
$table->string('last_name', 100);
$table->primary(['category_id', 'entry_id'], 'comp_pg_roster_entries_pk');
$table->foreign('category_id', 'comp_pg_roster_e_cat_fk')->references('category_id')->on('competition_pageant_category_rosters');
$table->foreign('entry_id', 'comp_pg_roster_e_entry_fk')->references('entry_id')->on('competition_entries');
```

### `competition_pageant_sheet_locks`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000004_create_competition_pageant_sheet_locks.php`

```php
$table->unsignedBigInteger('category_id');
$table->unsignedBigInteger('judge_id');
$table->unsignedInteger('locked_by');
$table->timestamp('locked_at');
$table->primary(['category_id', 'judge_id'], 'comp_pg_sheet_lock_pk');
$table->foreign('category_id', 'comp_pg_sheet_category_fk')->references('id')->on('competition_pageant_categories');
$table->foreign('judge_id', 'comp_pg_sheet_judge_fk')->references('id')->on('competition_pageant_panel_judges');
$table->foreign('locked_by', 'comp_pg_sheet_user_fk')->references('user_id')->on('users');
```

### `competition_pageant_sheet_unlocks`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000005_create_competition_pageant_sheet_unlocks.php`

```php
$table->bigIncrements('id');
$table->unsignedBigInteger('category_id');
$table->unsignedBigInteger('judge_id');
$table->unsignedInteger('previously_locked_by');
$table->timestamp('previously_locked_at');
$table->unsignedInteger('unlocked_by');
$table->timestamp('unlocked_at');
$table->text('reason');
$table->foreign('category_id', 'comp_pg_unlock_category_fk')->references('id')->on('competition_pageant_categories');
$table->foreign('judge_id', 'comp_pg_unlock_judge_fk')->references('id')->on('competition_pageant_panel_judges');
$table->foreign('previously_locked_by', 'comp_pg_unlock_locker_fk')->references('user_id')->on('users');
$table->foreign('unlocked_by', 'comp_pg_unlock_admin_fk')->references('user_id')->on('users');
```

### `competition_pageant_category_weights`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000006_create_competition_pageant_category_weights.php`

```php
$table->unsignedBigInteger('category_id')->primary();
$table->unsignedInteger('criterion_id');
$table->decimal('weight_percentage', 5, 2);
$table->foreign('category_id', 'comp_pg_weight_cat_fk')->references('id')->on('competition_pageant_categories');
$table->foreign('criterion_id', 'comp_pg_weight_criterion_fk')->references('criterion_id')->on('competition_criteria');
```

### `competition_pageant_divisions`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000007_create_competition_pageant_divisions.php`

```php
$table->unsignedInteger('entry_id')->primary();
$table->string('division', 2);
$table->unsignedInteger('assigned_by');
$table->dateTime('assigned_at');
$table->foreign('entry_id', 'comp_pg_div_entry_fk')->references('entry_id')->on('competition_entries');
$table->foreign('assigned_by', 'comp_pg_div_admin_fk')->references('user_id')->on('users');
```

### `competition_pageant_division_sheet_locks`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000008_create_competition_pageant_division_sheet_locks.php`

```php
$table->unsignedBigInteger('category_id');
$table->unsignedBigInteger('judge_id');
$table->string('division', 2);
$table->unsignedInteger('locked_by');
$table->dateTime('locked_at');
$table->primary(['category_id','judge_id','division'], 'comp_pg_div_sheet_pk');
$table->foreign('category_id','comp_pg_div_sheet_cat_fk')->references('id')->on('competition_pageant_categories');
$table->foreign('judge_id','comp_pg_div_sheet_judge_fk')->references('id')->on('competition_pageant_panel_judges');
$table->foreign('locked_by','comp_pg_div_sheet_user_fk')->references('user_id')->on('users');
```

### `competition_pageant_division_unlocks`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000008_create_competition_pageant_division_sheet_locks.php`

```php
$table->bigIncrements('id');
$table->unsignedBigInteger('category_id');
$table->unsignedBigInteger('judge_id');
$table->string('division', 2);
$table->unsignedInteger('previously_locked_by');
$table->dateTime('previously_locked_at');
$table->unsignedInteger('unlocked_by');
$table->dateTime('unlocked_at');
$table->text('reason');
$table->foreign('category_id','comp_pg_div_unlock_cat_fk')->references('id')->on('competition_pageant_categories');
$table->foreign('judge_id','comp_pg_div_unlock_judge_fk')->references('id')->on('competition_pageant_panel_judges');
$table->foreign('previously_locked_by','comp_pg_div_unlock_locker_fk')->references('user_id')->on('users');
$table->foreign('unlocked_by','comp_pg_div_unlock_admin_fk')->references('user_id')->on('users');
```

### `competition_pageant_candidate_profiles`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000009_create_competition_pageant_candidate_profiles.php`

```php
$table->unsignedInteger('entry_id')->primary();
$table->unsignedInteger('event_id');
$table->string('division', 2);
$table->unsignedInteger('production_number');
$table->string('display_name', 150);
$table->unsignedInteger('updated_by');
$table->dateTime('updated_at');
$table->unique(['event_id','division','production_number'], 'comp_pg_prod_number_uq');
$table->foreign('entry_id','comp_pg_profile_entry_fk')->references('entry_id')->on('competition_entries');
$table->foreign('event_id','comp_pg_profile_event_fk')->references('event_id')->on('competitions');
$table->foreign('updated_by','comp_pg_profile_user_fk')->references('user_id')->on('users');
```

### `competition_pageant_advancements`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000010_create_competition_pageant_top_six.php`

```php
$table->unsignedInteger('event_id')->primary();
$table->unsignedBigInteger('final_category_id')->unique('comp_pg_adv_final_uq');
$table->unsignedInteger('confirmed_by');
$table->dateTime('confirmed_at');
$table->foreign('event_id','comp_pg_adv_event_fk')->references('event_id')->on('competitions');
$table->foreign('final_category_id','comp_pg_adv_category_fk')->references('id')->on('competition_pageant_categories');
$table->foreign('confirmed_by','comp_pg_adv_admin_fk')->references('user_id')->on('users');
```

### `competition_pageant_advancement_entries`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000010_create_competition_pageant_top_six.php`

```php
$table->unsignedInteger('event_id');
$table->unsignedInteger('entry_id');
$table->string('division',2);
$table->string('selection_type',20);
$table->decimal('preliminary_score',10,4);
$table->primary(['event_id','entry_id'],'comp_pg_adv_entry_pk');
$table->foreign('event_id','comp_pg_adv_entry_event_fk')->references('event_id')->on('competition_pageant_advancements');
$table->foreign('entry_id','comp_pg_adv_entry_entry_fk')->references('entry_id')->on('competition_entries');
```

### `competition_event_archives`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_19_000011_create_competition_event_archives.php`

```php
$table->unsignedInteger('event_id')->primary();
$table->unsignedInteger('archived_by');
$table->dateTime('archived_at');
$table->foreign('event_id', 'comp_archive_event_fk')->references('event_id')->on('competitions');
$table->foreign('archived_by', 'comp_archive_user_fk')->references('user_id')->on('users');
```

### `sports_result_configs`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_22_000001_create_sports_result_configuration.php`

```php
$table->unsignedInteger('event_id')->primary();
$table->string('format', 20);
$table->string('tiebreakers', 50)->default('none');
$table->string('tie_policy', 20)->default('shared');
$table->unsignedInteger('confirmed_by')->nullable();
$table->dateTime('confirmed_at')->nullable();
$table->foreign('event_id', 'sports_config_event_fk')->references('event_id')->on('competitions');
$table->foreign('confirmed_by', 'sports_config_user_fk')->references('user_id')->on('users');
```

### `sports_placement_matches`

Source: `C:\xampp\htdocs\Event-Syst\database\migrations\2026_11_22_000001_create_sports_result_configuration.php`

```php
$table->unsignedBigInteger('match_id')->primary();
$table->unsignedInteger('event_id');
$table->unsignedInteger('winner_rank');
$table->unsignedInteger('loser_rank');
$table->foreign('event_id', 'sports_place_event_fk')->references('event_id')->on('sports_result_configs');
$table->foreign('match_id', 'sports_place_match_fk')->references('match_id')->on('sports_matches');
```

## Deployment verification

Compare these definitions with the target database using read-only schema inspection before relying on column availability, keys, defaults or feature readiness. This document does not verify migrations, data, permissions or production behavior.
