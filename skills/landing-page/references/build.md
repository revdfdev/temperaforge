# Build: system, sections, images, responsive, motion, SEO

## Design system
- Extend the repo's tokens and components; create a small set only where none exist.
- Colour roles: primary, secondary, accent, background, surface, text, muted text, border, status.
  Values come from the brand; no colours outside the set.
- Type: at most two families; display, heading, body and label styles on one `clamp()` scale;
  set line height, letter spacing and a readable line length (about 60–75 characters for body).
- One spacing scale and container widths; no one-off values. Sections may break the grid when
  the composition needs it.

## Sections
- Navigation: the main routes and the conversion action; works by keyboard and on touch.
- Hero: who, what and the next action; one focal point; the hero image is not lazy-loaded.
- Story: the organisation's real journey; not every fact as a card.
- Offering: what is sold or done, laid out for scanning and comparison before effects.
- Trust: only real evidence (history, certifications, facilities, named clients the user
  confirmed, leadership). No counters or quotes without a source.
- Conversion: one clear goal (enquiry, consultation, catalogue, distributor), visible without
  turning every section into a banner.
- Footer: identity, navigation, contact, legal, a second route to the conversion goal.
- Consecutive sections do not share one structure.

## Images
- Source order: the client's own photos, commissioned, licensed, then generated. Generated images
  are never presented as the client's real people, products or places.
- Each image is chosen for the composition (focal point, crop, space for text), not the topic alone.
- One treatment across the page: lighting, grading, aspect ratios, illustration style.
- Modern formats, `srcset`/`sizes`, width and height or `aspect-ratio`, lazy below the fold.

## Interaction
- Visible hover and focus states, real buttons and links, touch and keyboard for every control.
- Never: fake controls, replaced cursors without a reason, hidden navigation, scroll hijacking,
  long horizontal scrolling, gestures that need precise mouse movement.

## Responsive
- Check 390, 768 and 1440 px. Each section may change composition by breakpoint (a 3D hero on
  desktop can become an art-directed image on mobile) while keeping the direction.
- At 390 px: type scale, crops, content order, touch targets of at least 44 px, no overflow.

## Motion
- Every animation has a purpose and a clear end state. Starting durations: hover 150–300 ms,
  button feedback 120–220 ms, text entrance 400–800 ms, image reveal 500–1000 ms,
  section transition 600–1200 ms.
- Animate transform and opacity, not width, height, top or left.
- `prefers-reduced-motion`: CSS and JS animations reduced; content never waits on an animation.
- GSAP: `gsap-motion`. Three.js or WebGL: `threejs-scenes`.

## SEO and performance
- Title, meta description, canonical, Open Graph, headings in order, crawlable text, alt text;
  structured data only when it fits the business.
- Targets on mobile: LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1. Code-split heavy parts, preload the
  hero image and main font, no dependency without a reason.
