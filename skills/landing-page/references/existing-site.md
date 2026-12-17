# Existing site: audit, classify, redesign without breaking it

## Discovery
- Repo: routes, layouts, shared components, styling and tokens, animation and 3D code, assets,
  dependencies, forms, API calls, build and deploy config. Read the files; never judge by names.
- Site: every main route at 390, 768 and 1440 px: nav, hero, sections, forms, footer, loading,
  empty and error states. Judge the rendered page, not the source.
- What works: navigation, forms, integrations, auth, search, filters, catalogues, downloads,
  existing animation. It keeps working unless the user approves a change.

## Audit each section
- Composition: balance, obvious focal point, space, its own identity.
- Type: hierarchy, heading strength, line length, consistent sizes and weights.
- Colour: one palette, contrast, accents used on purpose.
- Images: relevant, sharp, cropped for the layout.
- Interaction: discoverable, working, polished transitions.
- Responsive: adapts, no overflow, no squeezed elements.
- Consistency: belongs to the same system as the rest of the site.

## Classify each section, with the evidence
- Preserve: good already; only consistency fixes.
- Refine: works, looks weak (type, spacing, colour, hover, balance); keep its structure.
- Redesign: weak presentation (generic hero, repeated cards, no story); new composition on the
  same data, API and state.
- Replace: a named defect (broken interaction, unmaintainable code, wrong responsibility).
  Never for preference. Keep its external contracts.

## Design debt and code debt
- Listed separately. A visual redesign does not justify refactoring code; clean code does not
  mean the design is fine.

## Redesign without destruction
- Keep routes, API contracts, business logic, data models, auth, integrations, useful shared
  components and every working feature.
- Change presentation apart from logic where possible. No framework or dependency change and no
  removed feature without the user's own "go".

## Order
1. P0 broken: nav, forms, overflow, unreadable text, missing essential sections, accessibility.
2. Foundation: type, colour tokens, containers, spacing, breakpoints.
3. First impression: navigation, hero, imagery, the main conversion action.
4. Content: section composition, hierarchy, story, less repetition.
5. Motion and 3D only once the composition holds.
- One section at a time: inspect, change, run, compare with the plan and the reference points,
  test it, check other widths. After a shared component changes, check every page that uses it.
- Before and after screenshots at the same widths; no claim of improvement without them.

## Missing-content register
- Placeholder images, dummy statistics, unfinished copy and sections: item, current state, what is
  needed, who supplies it, whether work can go on without it. Placeholders are visibly marked;
  nothing invented is published.

## Client feedback
Turn it into design questions before adding effects.
- "No wow factor": is the opening composition memorable, with one strong focal point and a clear idea?
- "Not premium": type refinement, image quality, spacing consistency, deliberate composition.
- "Looks like a template": repeated section patterns, generic layout, missing personality.
- "Doesn't represent us": the real business, its capabilities, history, true images, accurate content.
