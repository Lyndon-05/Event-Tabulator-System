# Pageant workflow transition

The existing category workflow and the proposed round/segment workflow are separate. The new segment tables and `LegacyPageantImport` are a foundation only; no route or interface invokes the import, and the new tables do not drive scoring or results. The import does not lock out legacy writes and must not be used as a cutover.

New legacy-style pageants can now create categories from existing event criteria, snapshotting name, maximum, order and weight. The resulting weighted totals page is review-only, requires every category locked with a roster snapshot, and refuses older categories without weight links or mismatched candidate rosters. This is not the planned configurable rounds/advancement workflow and does not convert historical categories.

## Reviewed mapping

- Each existing category becomes one segment, preserving order and lock information.
- Each segment receives one criterion, `Overall score`, with a weight of 100% and the existing category maximum.
- Each raw judge/candidate score is copied with its original recorder, timestamps and a unique source-score reference. Existing rows remain unchanged.
- An import is rejected if target segments already exist or source relationships and score ranges are invalid.

## Deployment safety

Do not import live pageants while the old category workflow can still change scores or candidate and judge eligibility. A future cutover must disable old writes transactionally, resolve in-flight submissions, verify counts and values, and provide a rollback and reconciliation plan. The current helper does not perform that cutover and must not be invoked for production use.

The database administrator must review the new migration against the real schema and test it on a backup copy. Do not run legacy migrations against the shared database. No migration or import was run against the configured database.

## Still required

Round configuration and eligibility snapshots; weighted criteria and ranges; judge assignment per round; controlled unlock and score-sheet locking; score corrections and audit history; aggregation, configured tie-breaks and manual resolution; advancement, carry-over and reset; approved result and title finalization; printable judge sign-off and emcee sheets. These do not exist merely because a table or calculation helper exists.

The existing category workflow now records new and changed score values in `competition_pageant_score_audit`. It refuses score submissions if that table is missing. Existing changes from before the audit table was deployed cannot be reconstructed. This audit is not a complete sign-off or reporting workflow.

An administrator-only printable review report lists existing category scores and available audit entries, with signature lines. Browser print can produce a PDF; it is not a generated official document, does not calculate results, and shows current judge labels. No automated emcee or finalized winner report exists.

`PageantRanking` is an isolated calculation helper for descending score and ordered higher-is-better tie-break values. It flags remaining ties and rejects a tied advancement cutoff. It does not define or persist the school's tie-break rules, determine eligibility, resolve ties manually, advance candidates, or publish results; it is not connected to the live workflow.

The weighted totals review can display provisional Mr. and Ms. division rankings after an administrator explicitly assigns every candidate to a division. It compares totals to four decimal places, flags ties, and does not assign titles or publish results. The division table must be provisioned; assignments are blocked if existing result records are present. Configurable tie-breaks and final title handling are not implemented.

The Top 6 checkpoint is implemented for Mr. & Ms. ADFC: five score-based candidates plus one administrator-selected People's Choice outside the top five, per division, before the last category named `Final Q&A`. Preliminary weights are normalized, scores and rosters must be complete, and tied fifth-place cutoffs are blocked. Confirmed finalists are stored; Final Q&A scoring and closure are restricted to them and its scores start from zero. Selection is irreversible through the interface; configured automatic tie-breaks, manual tie resolution, winner titles, and final publication remain unimplemented. Historical Final Q&A scores are not automatically converted or discarded. Provision the advancement tables before using the checkpoint.

After Final Q&A is saved, an administrator-only review compares finalists' average Final Q&A scores separately for Mr. and Ms., at four decimal places. Ties remain visible and no titles or official results are created. The review requires the saved finalist roster to match the confirmed advancement.

Administrators can review arithmetic judge averages for a saved category. This view is not a ranking or an advancement decision. Newly saved categories capture candidate and judge rosters and candidate names in the same transaction as category locking. Categories saved before roster tracking have no historical snapshot; their review uses the current roster and warns the administrator. A historical roster must not be inferred or backfilled without review.

The roster migration must be provisioned before saving a category; no production migration or backfill has been run. The event lock coordinates current application score and panel operations, but external systems or older application versions that do not use that lock may still change shared records concurrently. Score values are not copied into the roster snapshot; direct database changes bypassing application controls can still affect review.

Administrator and organizer registration paths now acquire the event lock and reject new pageant entries after a category has scores or has been closed. This is not a complete roster-management workflow: it does not prevent changes made through other subsystems or direct database access, and it does not provide an authorized withdrawal or correction process.

The current category workflow supports an optional tabulator lock of a fully saved judge sheet. It checks the active tabulator, current category, candidate roster, and sheet fingerprint; locked sheets cannot be edited through the category score endpoint. An administrator can unlock a sheet in the current category with an audited reason. The administrator can still close a category without every judge sheet being locked, for compatibility with earlier categories. Closed categories cannot be unlocked by this feature. Both lock and unlock tables must be provisioned to use it.

Mr. & Ms. ADFC now uses separate Mr. and Ms. score submissions and division-specific locks; the administrator advances the category for both together after all represented division sheets are locked and scores are complete. An existing legacy whole-sheet lock is honored until an administrator unlocks it. Divisions must be explicitly assigned; previously assigned divisions cannot change once scoring starts, while missing legacy assignments can be completed. The division lock and unlock tables must be provisioned. This does not implement division-specific rounds or final results.