---
name: gsap-motion
description: Load before adding, changing, reviewing or fixing GSAP animation on a web page — timelines, ScrollTrigger, pinned or scrubbed sections, text reveals, SplitText, Flip, or GSAP driving a Three.js camera. Cleanup, reduced motion, breakpoints and scroll rules. Usually brought in by landing-page; works alone for existing GSAP code.
---

# GSAP motion

Motion guides attention or explains a change; it never decorates for its own sake and never stands between the visitor and the content. Project rules in the repo's AGENTS.md win.

Pricing, `gsap.context`, `gsap.matchMedia`, `useGSAP` and the pinning rules were checked against gsap.com on 2026-12-15. Refreshing after images and fonts, and one trigger per timeline, are common practice that the docs don't state outright.

## Use GSAP or not
- Hover, focus, button feedback, simple fades: CSS transitions. Not GSAP.
- GSAP for timelines that coordinate several elements, scroll-linked or pinned sections, staggered text, Flip layout changes, camera moves in a 3D scene.
- Adding GSAP to a repo that doesn't have it needs the user's OK. GSAP and all its plugins (ScrollTrigger, SplitText, ScrollSmoother, Flip, MorphSVG…) are free; install `gsap`, plus `@gsap/react` for React.
- Register every plugin once: `gsap.registerPlugin(ScrollTrigger, …)`. Missing registration is the usual cause of "works in dev, broken in the production build".

## Cleanup — required
- React: `useGSAP` from `@gsap/react` (register it too), with `{ scope: containerRef }` so selectors stay inside the component. Animations created in it revert on unmount.
- Animations started later (click handlers, timeouts) go through `contextSafe(...)`; listeners added by hand are removed in the cleanup function.
- `dependencies` with the default `revertOnUpdate: false` doesn't revert on change; set `revertOnUpdate: true` when the animation must rebuild.
- Without React: wrap setup in `gsap.context(() => {...}, scopeEl)` and call `ctx.revert()` on teardown. Revert is permanent; build a new context to restart.
- Strict mode runs effects twice in development; code must survive that without duplicate tweens.
- Next.js App Router: GSAP code lives in `'use client'` components.

## Breakpoints and reduced motion
- Use `gsap.matchMedia()` instead of hand-written resize logic. Animations and ScrollTriggers made in a matching handler revert when it stops matching.
- Reduced motion every time:
  ```js
  const mm = gsap.matchMedia();
  mm.add({ isDesktop: "(min-width: 800px)", reduceMotion: "(prefers-reduced-motion: reduce)" }, (ctx) => {
    const { isDesktop, reduceMotion } = ctx.conditions;
    // reduceMotion: final state with duration 0, no pinning, no scrub
  });
  ```
- With reduced motion, content is shown in its final state. Pinned and horizontal-scroll sections become normal flow.

## ScrollTrigger
- Create triggers in page order (top to bottom), or set `refreshPriority`.
- Never animate the pinned element itself; animate its children. No nested pins. Avoid `pinReparent` unless nothing else works.
- Ancestors of a pinned element with `transform` or `will-change` break pinning. Flex containers default to `pinSpacing: false`; check the space after the pin.
- One ScrollTrigger per timeline, on the timeline, not on tweens inside it.
- Call `ScrollTrigger.refresh()` after layout changes the docs don't catch: content added after load, and images or web fonts that change heights (on their load events or `document.fonts.ready`). Set image sizes so this is rarely needed.
- `scrub: true` or a small number (`scrub: 1`) for scroll-linked progress. `markers: true` only while developing; never committed.
- No scroll hijacking: native scroll speed, no snapping that traps the user, pinned sections short enough to scroll past, all content reachable by keyboard and in-page links. ScrollSmoother only with the user's OK.

## Motion rules
- Animate `transform` (x, y, scale, rotation) and `opacity`; not width, height, top or left.
- Durations as a start: hover 150–300 ms, button 120–220 ms, text entrance 400–800 ms, image reveal 500–1000 ms, section transition 600–1200 ms. One easing family across the site.
- Not every element animates on scroll; reveal what deserves attention.
- Content never starts invisible in HTML or CSS without a no-JS path: set hidden states from JS (`gsap.set` / `from`) so a script failure leaves the page readable.
- SplitText: keep the original text accessible (screen readers read the whole line) and revert the split on teardown.
- With Three.js, GSAP owns the tweened values (camera position, progress) and the render loop only reads them. One owner per property; also load `threejs-scenes`.

## Before calling it done
1. Each animation has a stated purpose; CSS used where it was enough.
2. Plugins registered; production build checked.
3. Unmount/route change leaves no running tweens or triggers (`ScrollTrigger.getAll().length` back to the expected count).
4. Reduced motion: final states, no pins, nothing essential lost.
5. Resize across breakpoints and back: positions correct, no duplicate triggers.
6. Scroll and keyboard reach every section; no trapped scroll.
7. No `markers: true` left; no layout properties animated.
8. JS disabled or failing: content visible.

Report `gsap-motion: clean` or `gsap-motion: <item numbers> — <what's left>`. Checks not run are marked "not verified".
