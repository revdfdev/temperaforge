---
name: threejs-scenes
description: Load before building, changing, reviewing or fixing a Three.js, React Three Fiber or WebGL scene on a web page — heroes, product or scientific visualisation, globes, particle or shader backgrounds. Scene spec first, then performance, mobile, fallback and resource cleanup. Usually brought in by landing-page; works alone for an existing scene.
---

# Three.js scenes

3D is used only when it shows or explains something a static design cannot. A rotating object with no link to the brand is not a reason. Project rules in the repo's AGENTS.md win.

## Before code: scene spec (part of the direction the user approves)
- Purpose, what the visitor sees and should feel, link to the brand.
- Category: cinematic hero, scientific, product, architectural/industrial, geographic/network, abstract brand.
- Place in the page: composition beside the HTML, focal point, scroll behaviour.
- Mobile plan: lighter scene or art-directed static image.
- Fallback: what shows with no WebGL, a render error, or reduced motion.
- Real data only: scientific structures, product geometry, locations and network links come from real sources; illustrative models are labelled as such.

## Stack
- Inspect what the repo already uses. Keep native Three.js or React Three Fiber as found; don't migrate a working scene. New dependencies (R3F, drei, post-processing, loaders) need the user's OK.
- Prefer built-in materials; custom shaders only for an effect they can't give. No post-processing by default.
- Large scenes are split by responsibility (setup, camera, lights, objects, animation, interaction, resize, lifecycle). Small scenes stay in one file.

## Composition, light, materials
- Compose for the real viewport: field of view, distance, subject placement, negative space beside the copy. Not "centre it and spin it".
- Deliberate lighting with an environment map or a small set of lights; defined roughness and metalness. Little bloom and glow.
- Particles: fixed counts per device tier, buffer attributes, movement in the shader where possible, no random jitter.

## Performance and lifecycle — required
- `renderer.setPixelRatio(Math.min(devicePixelRatio, 2))`, lower on mobile. Canvas sized to its container with a ResizeObserver.
- Lazy-load the scene module and assets after first paint; the hero copy never waits for 3D.
- Render only when visible (IntersectionObserver) and only when something changes; stop the loop when the tab is hidden.
- Assets: GLB with Draco/Meshopt, KTX2 textures, instancing for repeats. Before importing a model, check polygons, texture sizes, materials, draw calls and file size.
- One WebGL context per page.
- On unmount: cancel the animation frame, remove listeners and observers, dispose geometries, materials, textures and render targets, then the renderer.
- Handle `webglcontextlost` / `webglcontextrestored`; show the fallback if restore fails.

## Fallback and access
- Detect WebGL before creating the renderer; on failure, error or `prefers-reduced-motion`, show the static fallback (image or CSS) at the same size, so there is no layout shift and no blank hero.
- Essential information is always in the HTML, never only in the canvas. Interactive scenes get keyboard or HTML controls; touch works.

## Motion ownership
- GSAP may drive camera moves, scroll-linked progress and reveals; the render loop owns per-frame rendering. A property has one owner. With GSAP, also load `gsap-motion`.

## Existing scene
Classify Preserve, Refine (composition, light, materials, motion), Redesign (doesn't fit the brand) or Replace (a named technical defect). Keep useful geometry, assets and logic. Fix missing items from the list above before visual work.

## Before calling it done
1. Spec approved and followed.
2. Fallback shows with WebGL disabled and with reduced motion; no blank area, no shift.
3. Pixel ratio capped; renders only when visible.
4. Unmount and remount 5 times: no growth in `renderer.info.memory` geometries/textures, no duplicate listeners.
5. Mobile at 390 px: lighter scene or fallback, steady frame rate on a real or throttled device.
6. Content readable without the canvas.

Report `threejs-scenes: clean` or `threejs-scenes: <item numbers> — <what's left>`. Checks you could not run are marked "not verified" (for example no real device).
