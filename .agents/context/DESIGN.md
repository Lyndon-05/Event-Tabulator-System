# Design System

Use the ADFC royal-blue and white visual language for navigation, actions, light surfaces, and cards. Preserve semantic status colors, readable contrast, rounded corners, subtle shadows, and clear typography. Shared palette tokens are defined in `public/theme.css`:

| Token | Value |
| --- | --- |
| vivid-royal | `#2521a9` |
| white | `#fefefe` |
| white-2 | `#fbfbfe` |
| persian-blue | `#332eb1` |
| persian-blue-2 | `#433fb1` |

`public/app.css` supplies existing layout and component styles, `public/theme.css` overrides the palette, and `public/landing.css` styles the landing page. Reuse Blade layout, card, badge, and modal components where appropriate. DM Sans, Manrope and Lucide are hosted locally under `public/vendor/offline`.

Maintain responsive navigation, sidebar collapse, horizontally scrollable tables, readable contrast, keyboard access, visible focus, semantic controls, meaningful labels, and clear empty/error states. Do not rely on color alone to communicate status. Keep real administrator data visually and functionally distinct from fictional role previews.

## Current redesign

`public/redesign.css` applies the royal-blue and white identity to administrator and role-preview layouts. The landing and sign-in styles use the same palette. Some legacy variable names remain for compatibility. Mobile layouts include bottom navigation and full-screen modal forms. Existing tables may still require horizontal scrolling; further mobile card layouts remain work in progress.

Real organizer and judge accounts use a shared staff shell. Organizers can create and edit events, including unpublished events; publication remains administrator-only. Judges have no real scoring tools yet. Real tabulators use that shell for assigned sports matches; summaries count only assigned data. Do not represent unfinished management or judging workflows as functional.

Participant management, rankings, and point rules and awards have dedicated mobile cards. The judge preview uses a single-column criteria form and a sticky mobile review button; its scores are practice only.

Event lists, team standings, and preview leaderboards also provide mobile cards. Sport practice examples show local period history; they do not calculate winners or apply official rules.

Role dashboards and the organizer participant preview also include mobile cards. The tabulator competition preview has distinct fictional pageant and academic layouts.

Organizer team, judge and criteria lists, judge score history, and tabulator score summaries include dedicated mobile cards. Preview content remains fictional and non-persistent.

Sports practice asks before switching away from entered scores, and labels quarters, games, and sets according to the chosen example. Pageant illustration links to a separate talent-scoring example; neither is a configured or persistent event.

Administrator score and judge lists provide mobile cards. Administrator forms expose dialog labels, required-field cues, focus handling, and Escape dismissal. Test with real data only when the database is available and without modifying production records.

Administrator criteria have mobile cards. Shared role-preview forms support keyboard focus, Escape dismissal, and focus return; preview changes remain unsaved.

Mobile sidebars provide a close button, Escape dismissal and an expanded state. Preview event detail dialogs provide focus and Escape handling; preview information remains fictional.

Preview event and organizer participant searches show a no-results message when no entries match; searches ignore surrounding spaces.

Administrator event and participant searches show a separate no-results state for nonempty lists and ignore surrounding search spaces.

Mobile sidebar keyboard navigation moves focus into the menu, keeps Tab within the open menu, and returns focus to its trigger on close.

Preview placement allocation uses a compact list, and the team-points chart includes visible text totals as an accessible alternative. The monitoring list wraps status badges on narrow screens.

Administrator success notices and validation errors are visually distinct. Administrator and login error summaries receive focus and use alert semantics.

The administrator dashboard provides quick links to events, participants, and judges; the participant page displays team records as cards on small screens.

Event and participant forms restore submitted values after validation errors when reopened; the error summary offers a return-to-form control for these forms. Admin form actions stack on small screens.

Shared administrator dialogs restore non-sensitive submitted scalar values for the matching form after validation errors; passwords must be re-entered. The error summary provides a return control when the form remains available.

Administrator dialogs use a consistent header and form spacing. Participant management separates its primary action from a responsive quick-actions panel for teams and registrations.

Judge management separates account creation from assignment actions; judge and criteria lists include explanatory empty states, and criteria guidance is visually grouped.

Administrator result pages use consistent read-only guidance and explanatory empty states; points and standings retain their existing calculation and data boundaries.

Administrator cards wrap long names and references, tables scroll within their containers, and long topbar names are visually truncated to protect narrow layouts.

Event, participant, and team empty states share the administrator workspace style. A keyboard skip link and current-page navigation semantics support navigation.

The landing page provides a keyboard skip link, and administrator sign-in links back to the public home. Role previews remain explicitly fictional.

Role previews use the same keyboard skip link and current-page navigation semantics as the administrator workspace, with a prominent fictional-data notice.

The tabulator competition preview includes an illustrative sports match overview and team-specific practice controls. Overview cards are not connected to the scoreboard or real matches; sport examples do not enforce official rules or save scores.

Sports practice history distinguishes cumulative basketball quarter scores from individual set or game scores. Ending practice shows the last displayed score without calculating a winner; no result is saved or published.

The sports preview also displays a separate fictional basketball match-record example with mobile cards and a desktop table. Its positions are illustrative, independent of the scoreboard, and do not calculate competition or overall points.

Practice scoreboards emphasize the current quarter, set, game, or period and explicitly show unavailable clock or set/game-winner information as not tracked. Explanatory format notes describe only the controls actually implemented.

The tabulator's pageant example offers candidate selection, one fictional talent-round judging form and a separate illustrative finalists list. Scores are local practice only, do not update the example results, and are never saved or published.

The academic quiz practice has team selection, simple point correction, recorded rounds and fixed-order totals. It does not enforce quiz rules, rank teams, save scores or update standings; criteria-based talent practice remains a separate judge preview.

Preview results explain the difference between match scores, placement points and overall team awards. The fictional Talent Showcase groups sample individual placement points by college; this is not the administrator's direct-team-award calculation.

Role-preview dashboards begin with role-specific, clearly fictional quick links to relevant preview tasks. The viewer's links lead only to read-only event and result views; no preview grants access or saves data.

Viewer navigation includes a read-only fictional basketball scoreboard with a quarter breakdown. It is explicitly not live or connected to administrator data and exposes no score-editing controls.

The viewer event schedule links to that separate fictional scoreboard without suggesting that its example match is part of the schedule.

Shared Blade button component `x-button` supports primary, secondary and danger variants and defaults to a non-submitting button. Preview modal completion is labeled as practice and never claims a save.

The shared button component is used by administrator and preview modal actions and the preview point-allocation trigger; existing button classes remain available for gradual adoption without changing action behavior.

Administrator logout uses a shared confirmation dialog with keyboard focus handling and a mobile bottom-sheet layout. Shared transient notices can be dismissed and replace their previous expiry timer; server validation errors remain visible.

Administrator modal validation associates server errors with fields only for the submitted form, retaining the error summary and restored non-sensitive values. Field messages are rendered as text and linked with aria-describedby.

Administrator form dialogs compare their current controls to their initial restored values and ask before discarding changed input. Browser refresh or tab close uses the browser's native unsaved-changes warning.

Administrator form submission temporarily disables its submit control and displays saving feedback; the server remains authoritative. Organizer preview management buttons explicitly say they are practice and do not save records.

Judge talent practice identifies incomplete or out-of-range criteria beside each field and returns focus after the review dialog. Practice scores remain unsaved and are not actual judge submissions.

Pageant practice uses matching per-criterion feedback and focus behavior; changing candidates clears practice scores only after confirmation.

Role dashboards now show role-specific sample summaries and link to their relevant preview pages. The tabulator dashboard's active competition matches its active-competitions list.

Administrator and role-preview layouts display a browser-reported offline notice. It warns that saving may fail and does not assert that the server is reachable when the device is online.

Landing page sections and feature cards reveal once as they scroll into view using IntersectionObserver. Content stays visible without JavaScript or observer support, and reduced-motion settings disable the effect.

The landing page shows a responsive skeleton during same-site page navigation, not while viewing server-rendered content or scrolling to anchors. It clears on page lifecycle restoration or timeout and uses static placeholders for reduced motion.

The landing page includes a non-blocking cookie notice without a visible preference-reopening control. Essential Laravel session and security cookies remain active; optional-cookie choices are stored in browser localStorage. No optional cookies are currently configured. Before introducing optional integrations, provide an accessible way to change choices and ensure the integrations honor them.

Administrator participant creation supports an optional private photo with a local preview. A separate photo section supports replacement, removal, and public approval, with a link near the top of the participant page. Upload, replacement, removal, and retrieval are administrator-only; organizer access and judge/tabulator viewing await real scoped workflows. The photo table migration must be applied separately after a database backup.

Participant photo file inputs retain the native, keyboard-accessible picker with a styled selector button. Photo actions use compact sizing on desktop and full-width touch targets on narrow screens.

The landing page includes sport filtering for the latest 100 published matches and an event filter for up to 200 registered participant entries in published events. Participant names and entry codes are public in this gallery; photos require explicit administrator approval and a currently registered individual or team entry. Replacement resets photo approval. Public photo access checks publication and entry status on every request; the separate approval migration must be applied before the gallery and approval controls are available.

The public landing page also offers a server-backed event chooser linking to the complete registered participant list on each published event detail page. Pageants label the list as candidates. Approved photos are shown; missing or private photos use placeholders. Event detail participant lists do not inherit the landing page's 200-entry cap.

Use everyday language for public, staff and practice messages. Explain when information is not final, when practice changes are not saved, and what becomes public without exposing internal implementation terms. Keep existing stored status values and competition rules unchanged.

The administrator's new-event form defaults to today's date in Philippine time each time the page is loaded. Event dates may be empty or fall between today and December 31 of the following calendar year. Existing dates outside that range may remain unchanged when editing an event, but a changed date must follow the current rule. The server enforces the rule as well as the date input.

Judge practice navigation is grouped in a closed-by-default sidebar dropdown, with keyboard-accessible controls; the mobile quick navigation and other role previews remain unchanged. This is a fictional preview, not the real judge workspace.
