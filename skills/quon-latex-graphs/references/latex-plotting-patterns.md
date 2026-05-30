# LaTeX Plotting Patterns

These notes record the drawing idioms extracted from the arXiv LaTeX sources used by the Quons skills. They are implementation cues for renderers, not a replacement for the original papers.

## Main Quons Source

Primary source: `arXiv:1612.02630`, local source file `Quons-Arxiv-v3.tex`.

- The paper defines world-line styles around a TikZ idiom equivalent to `line width=3pt`, with a thicker white pre-stroke for foreground crossings.
- Quon shells are compressed by the drawing scope `xscale=.5, yscale=.25`; reproduce this visually by wide, shallow ellipses.
- The n-quon state uses blue solid front arcs, solid upper dome arcs, and dashed back arcs.
- Each shell has a dashed operator box and four boundary ticks for the four parafermion endpoints.
- Crossings use a white under-stroke before the colored/black stroke so the over-strand remains legible.
- Transformations are dashed rectangular regions labelled by the operator, with blue cylinder walls connecting top and bottom shells.
- The one-quon bases are pure pairings: Z pairs adjacent endpoints, X pairs outer/inner endpoints, and Y uses one white under-stroke crossing.
- Clifford F and G are four-line crossing diagrams built with the same white under-stroke convention.
- The CNOT red-blue split appears first as a 2D projection and then as a 3D colored-strand picture using red, blue, purple, black, solid, and dashed strands.
- Bell nested arcs use two shell diagrams plus four nested connection arcs, with endpoint order determining the plus/minus state.
- The teleportation 3D strand combines the Bell-pair shell, a dashed measurement box, correction boxes, and colored/dashed 3D strands.

## Related Sources

- `arXiv:1707.03995` extends the same visual language to surface tangles: blue boundaries, handle arcs, dashed hidden boundaries, and operator rectangles.
- `arXiv:1703.01302`, `arXiv:1602.02671`, `arXiv:1611.06447`, `arXiv:1910.12065`, and `arXiv:2505.07804` reuse the same quon/qutrit diagram vocabulary for computational gates, resource states, and surface-algebra identities.

## Renderer Translation Rules

- Use a reusable world-line primitive for original TikZ `WL` paths.
- Use a quon-shell primitive for state diagrams that require dashed back arcs and four boundary ticks.
- Use a cylinder-wall primitive for transformation tubes and joint-relation cylinders.
- Use basis-pairing primitives for X/Y/Z basis diagrams rather than drawing hemispheres.
- Use bell-shell primitives before drawing resource-state connection arcs.
