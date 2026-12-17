---
name: landing-page
description: Load before creating, redesigning, auditing or improving a landing page, marketing site, corporate or brand site, product page, agency or portfolio site, or an editorial web experience — new builds and existing, inherited, unfinished or template-looking sites alike. Studies only the reference sites the user gives, on the points the user names, and checks every section against them. Art direction first, real content only, working features preserved. Brings threejs-scenes or gsap-motion only when a section needs them. Not for app screens, forms, tables or dashboards (ux-guard).
---

# Landing page

Make a site that looks designed for this organisation, says who it is and what to do next, and stays fast, usable and true. Project rules in the repo's AGENTS.md win.

References, read the ones the task needs:
- `references/direction.md`: business facts, studying the user's reference sites, concept, patterns to avoid.
- `references/build.md`: design system, sections, images, interaction, responsive, motion, SEO and performance.
- `references/existing-site.md`: an existing site: audit, classification, redesign without breaking it, order, feedback.

## Which skill
- Landing, marketing and brand pages: this skill. App screens, forms, tables, dashboards: `ux-guard`. A page with both: this skill for the brand sections, `ux-guard` for the app parts.
- A 3D scene is built or changed: load `threejs-scenes`. GSAP is used or added: load `gsap-motion`. Neither is a default; each needs a reason stated in the direction.
- Final copy pass: `unslop-ui`.

## 1. Inspect (no edits)
- Code: framework, build, components, styling and tokens, fonts, images, routes, forms, APIs, installed animation and 3D libraries, breakpoints.
- Live site, if it exists: screenshots of every main route at 390, 768 and 1440 px.
- Business: name, audience, offer, positioning, proof, conversion goal. Missing facts are listed, never invented.
- Reference sites: only the ones the user gave, only the points the user named (direction.md). Open each, screenshot those parts at 390 and 1440 px, and note per point what it does in measurable terms, what to take and what not to copy. A site with no named point: ask what to look at. No browser: say so and stop; never describe a site you have not opened.

## 2. Existing site: audit (existing-site.md)
- Each major section: Preserve, Refine, Redesign or Replace, with the evidence. Replace only for a named defect, never for preference.
- Two lists: design debt (type, layout, imagery, consistency) and code debt (leaks, heavy JS, broken responsive, missing cleanup, accessibility).
- Missing-content register: item, current state, what is needed, who supplies it, can work proceed without it.
- Rank: P0 broken (nav, forms, overflow, unreadable, a11y) → P1 first impression (hero, type, colour, images) → P2 experience (story, motion, 3D) → P3 polish.

## 3. Direction: show, then wait for "go"
One recommendation, not a menu; options only if the brief is genuinely ambiguous or asked for.
- The reference notes from step 1.
- Personality, visual idea tied to the real business, palette, type, imagery, motion, 3D only if it explains or expresses something CSS cannot. Each decision names the reference point it comes from, or says it is the brand's own and why.
- Page plan: section order, each section's purpose, focal point, conversion path, and the reference points it must meet.
- Existing site: the ranked plan from step 2.
Approval covers what was shown. A new dependency, framework change or removed feature is its own question.

## 4. Build
- Order: hierarchy and layout → typography → images → colour → interactions → motion → 3D → responsive refinement. Not all at once.
- One section at a time. Run it, then screenshot it at the same widths as its reference points and compare side by side: type, spacing, composition, image treatment, motion. Fix the gaps and compare again; move on when the section meets its points or a gap is named with its reason. After touching a shared component, check every page using it.
- Extend existing tokens and components; keep routes, APIs, data, auth and working features.
- Content truth: no invented statistics, testimonials, clients, certifications, locations, staff or facilities. Placeholders are visibly marked and listed. Generated images are never shown as the client's real people or places.
- The patterns in direction.md are never the starting point; each needs a stated purpose.
- Hero image is not lazy-loaded; images below the fold are, with sizes and aspect ratios set.
- Motion respects `prefers-reduced-motion`; content never depends on an animation to appear.

## 5. Before calling it done
Run what the repo has: build, type check, lint, tests. Then look at the rendered page at 390, 768 and 1440 px and check:
1. Hero says who, what and next action in one look; one clear focal point.
2. Not a template: sections don't all share one structure, no unrelated stock images, no gradients or rounded cards without a purpose, mobile is not a squeezed desktop; the page reads as one visual system.
3. Every reference point in the plan is met, shown by side-by-side screenshots, or its gap is named.
4. Type hierarchy is clear; line length readable; contrast passes.
5. No invented facts; every placeholder is in the missing-content register.
6. Works by keyboard; focus visible; headings in order; images have alt text.
7. Fits at 390 px with no overflow; touch targets usable.
8. Reduced motion: nothing essential lost, nothing moving that shouldn't.
9. 3D (if any): fallback shown with WebGL off; never a blank hero.
10. Lighthouse mobile recorded (LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1 targets); no regression on an existing site.
11. Existing site: every preserved route, form and feature still works.

Report: what changed, what was preserved, the reference comparison per section, the check results as `landing-page: clean` or `landing-page: <item numbers> — <what's left>`, the missing-content register, and any check not run marked "not verified".
