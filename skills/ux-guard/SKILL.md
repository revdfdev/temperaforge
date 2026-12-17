---
name: ux-guard
description: Load before building or changing any web screen, page, form, dialog, table or other UI. Keeps UX and design in view during development: copy the closest existing pattern, handle every state, keep forms and feedback clear, and self-check before calling the screen done. For a whole-app audit use ux-audit instead. Not for landing, marketing or brand pages (landing-page).
---

# UX guard

Build the screen the user will use, not the one the code makes easy. Project page standards in the repo's AGENTS.md win.
Landing, marketing and brand pages use `landing-page` instead; this skill covers app screens, forms, tables and dashboards.

## Before
- Name the screen's main task and its users in one line.
- Find the closest existing screen that does the same job well and copy its layout, components and behaviour. A new pattern needs the user's OK.

## While building
- **States:** loading, empty (why + next action), error (what happened + what to do, input kept), success (what changed, data refreshed), disabled (why).
- **Forms:** visible labels, required marks, validation next to the field, sensible defaults, pickers for masters, no double submit.
- **Actions:** the primary action stands out; destructive ones confirm and name what changes; every action gives feedback.
- **Data:** project formats for numbers and dates; names for people, codes only where needed.
- **Keyboard and access:** tab order, Escape closes, focus visible, icon buttons named.
- **Copy:** `unslop-ui` rules: plain words, no filler, no decoration.

## Before calling it done
If the screen can render, look at it (desktop and 390 px) and run its main task once. A mockup on a page you cannot open yourself (an artifact canvas): build a local HTML copy and render it headless first. Then check:
1. Main task obvious; primary action clear.
2. Matches the closest existing screen.
3. All five states handled.
4. Errors say what to do; input survives.
5. Confirms before destructive actions.
6. No dead ends.
7. Formats follow the project.
8. Works by keyboard.
9. Fits at 390 px.
10. Toasts don't cover the next control.
11. Copy passes `unslop-ui`.
12. Nothing on screen the user can't use or doesn't need.

Report one line: `ux-guard: clean` or `ux-guard: <item numbers> — <what's left>`. A gap you didn't fix is reported, never hidden.
