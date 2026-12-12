# Asset rules (only with `--assets`)

Applies to SVG files, inline SVG, icon sets and the CSS that styles them. Raster images (PNG, JPG, WebP) are flagged, never edited.

- **A1** Default flair: purple/blue gradients, glass (`backdrop-blur` over translucent fills), glows, 3D blobs, mesh backgrounds. Flat color from the project's palette.
- **A2** Mixed icon families or stroke widths on one screen: use the project's icon set at one stroke width and size scale.
- **A3** Nested corners that don't fit: an inner radius equal to or larger than its container's. Inner radius = outer radius minus the padding between them.
- **A4** The same illustration, icon or card art repeated identically where each item means something different: use the icon that names each item, or none.
- **A5** SVG bloat: editor metadata (`sodipodi:`, `inkscape:`, `data-name`, comments), unused `defs`, empty groups, hard-coded colors where `currentColor` fits. Clean it; keep `viewBox`, `title`/`aria-label` and anything referenced.
- **A6** Raster tells, flag only: garbled or inconsistent text inside the image, melted details, a style that matches no other asset in the project. Task: replace with a chosen asset or remove.

Same guardrails: no new colors, no layout redesign, no new icon library without the user's OK.
