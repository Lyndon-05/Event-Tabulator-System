---
name: adfc-domain
description: Apply ADFC competition, role, and data-boundary context when working on the event tabulation system.
---

# ADFC Domain

Read `.agents/context/PRD.md` and `SCHEMA.md`, then inspect the relevant implementation and imported schema.

- Distinguish real administrator data from fictional organizer, judge, tabulator, and viewer previews.
- An event entry represents either an individual or a team. Judges are assigned to events and criteria are event-specific.
- Preserve existing statuses and distinguish provisional results from finalized results. Team standings currently sum only direct team awards associated with finalized results.
- Sample scores and point allocations are illustrations, not official ADFC policy. Ask for confirmed rules before implementing calculations, tie handling, approval, or publication.
- Never assume a schema table means its workflow is implemented. Avoid inserting fabricated data into the user's database.
- For real features, ensure server-side authorization, validation, and consistency across event, judge, entry, and criteria relationships.
