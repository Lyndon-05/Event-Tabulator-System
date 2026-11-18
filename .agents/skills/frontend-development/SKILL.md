---
name: frontend-development
description: Build responsive, accessible Blade and Alpine interfaces consistent with the ADFC design system.
---

# Frontend Development

Read `.agents/context/DESIGN.md` and inspect existing Blade components and CSS. Reuse layouts and styles rather than introducing a new UI framework.

- Support desktop and mobile, keyboard navigation, semantic forms, accessible names, visible focus, contrast, and non-color status cues.
- Account for empty, loading, validation, and error states when relevant. Keep tables usable on small screens.
- Use Alpine for small local interactions; clearly label non-persistent preview actions.
- Keep administrator data and fictional previews separate. Viewer previews must not offer edit or submit controls.
- Check rendered pages, navigation, interactive behavior, and responsive layout when browser testing is available; state any limitations.
