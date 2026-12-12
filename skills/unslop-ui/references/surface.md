# Surface rules (only with `--surface`)

- **U17** Gradients and glows on text, buttons or backgrounds added for flair: flat color from the existing palette.
- **U18** Off-scale spacing (`mt-[13px]`, odd paddings): nearest value on the project's spacing scale.
- **U19** Heavy weights everywhere (`font-black`, bold body text): bold only where emphasis means something.
- **U20** Motion for show (hover lifts, entrance animations, pulsing): keep motion that shows state or feedback; respect `prefers-reduced-motion`.
- **U25** Edges that should line up don't: fix on the container's padding or a shared variable, never one item.

Same guardrails: no layout redesign, no new colors.
