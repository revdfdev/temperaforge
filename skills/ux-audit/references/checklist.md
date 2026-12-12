# Screen checklist

Check each area on every screen. Cite the letter-number in findings.

## A. Task and flow
- **A1** The screen's main task is obvious within five seconds; the primary action is the most prominent control.
- **A2** Count steps and clicks for the main task; flag steps a default, prefill or bulk action would remove.
- **A3** No dead ends: every state has a next step (back, retry, create, contact).
- **A4** Multi-step work shows where the user is and keeps entered data on back or refresh.
- **A5** The user can undo, or is asked to confirm before anything destructive or irreversible; the confirm names what will change.

## B. Navigation and structure
- **B1** The page is where a user would look for it in the menu; its title matches the menu label.
- **B2** Breadcrumbs or back return to the same list position, page and filters.
- **B3** Related screens are linked; the user never retypes a code to get from one record to another.
- **B4** Page layout follows the project's page standard; similar pages look and behave alike.

## C. Forms and input
- **C1** Every field has a visible label; required fields are marked; hints say format and limits the user can't guess.
- **C2** Validation runs at the right moment, sits next to the field, says what to fix, and keeps the typed value.
- **C3** Sensible defaults and prefill; pickers for masters, never free-typed codes.
- **C4** Submit shows progress, blocks double submit, and ends in a clear success or error.
- **C5** Keyboard: tab order follows the layout, Enter submits where expected, Escape closes overlays.

## D. States and feedback
- **D1** Loading: skeleton or spinner where content will appear; no layout jump.
- **D2** Empty: says why it's empty and offers the next action (create, change filters).
- **D3** Error: says what happened and what to do; no raw codes or stack text; the user's input survives.
- **D4** Success: confirms what changed, briefly; the view shows the new data without a manual refresh.
- **D5** Disabled controls say why (tooltip or text) when the reason isn't obvious.
- **D6** Toasts don't cover the control the user needs next.

## E. Data display
- **E1** Numbers, money, dates and times follow the project's formats and the tenant's settings; units shown.
- **E2** Tables: the key column first, aligned numbers, sortable where users compare, filters for what users look for, sensible page size.
- **E3** Codes for logic, names for people: users see names, with codes only where they need them.
- **E4** Long text truncates with a way to see the whole value.
- **E5** Totals and counts match what the screen lists.

## F. Visual design and consistency
- **F1** One visual hierarchy: a clear heading, then content; no competing emphasis.
- **F2** Spacing, colors, type sizes and radii come from the design system; same component, same look everywhere.
- **F3** Icons used consistently, each with one meaning.
- **F4** Copy and decoration: `unslop-ui` rules (U-numbers).

## G. Accessibility
- **G1** Every control reachable and usable by keyboard, with a visible focus ring.
- **G2** Text and controls meet WCAG AA contrast; meaning never carried by color alone.
- **G3** Icon buttons have accessible names; images have alt text; dialogs trap and return focus.
- **G4** Hit targets at least 24×24 px (44 on touch).

## H. Responsive and performance
- **H1** At 390 px the main task still works: no horizontal page scroll, tables scroll inside their container, overlays fit.
- **H2** The screen responds within about a second; long work shows progress; nothing freezes while typing.
- **H3** No layout shift after load; scroll position kept after actions.
