# 2D Quon Dot Notation Notes

Source: arXiv:2505.06336, "2D Quon Language: Unifying Framework for Cliffords, Matchgates, and Beyond".

Use `assets/quon2d.typ` when a Typst report needs Table I Majorana dictionary glyphs or 2D Quon diagrams whose tensor-leg values are communicated by dots on Majorana strings rather than text-only indices.

Important visual conventions:

- Table I dictionary: sparse black worldlines, labels, dots, caps/cups, crossings, and scattering labels without a colored background frame.
- Background manifold: blue boundary, pale fill, optional dashed teal planar-region frame.
- Majorana worldlines: thin black strands.
- Boundary-tracking Majoranas: red strands, especially in matchgate and punctured matchgate sketches.
- Tensor legs and basis encoders: thick gray legs attached to semicircular gray/blue encoders.
- Dots: filled black dots represent Majorana operator actions. A value-1 leg can be drawn by paired dots; a value-0 leg is drawn without filled value dots or with open placeholders in comparison diagrams.
- Time direction: include a time arrow when comparing dotted diagrams, because rotating a dotted diagram can change the scalar convention.
- Label separation: scalar coefficients, occupancy labels, strand labels, dots, caps, cups, and table borders need visible whitespace between them.
- Rendering: the PDF is vector output; use 300 DPI or higher when rasterizing previews for visual QA.

Application tutorial conventions:

- Noisy circuit slice: vertical Majorana strands, a local gate/braid/scattering region, red fault marks, and blue syndrome markers.
- Syndrome extraction: data strands, a stabilizer check box, an ancilla cap/cup pair, a red fault, and a blue readout defect.
- Repetition-code spacetime: repeated measurement bands, a persistent red error history, and paired blue syndrome defects.
- Surface-code patch: data sites, alternating X/Z checks, red error chains, and blue syndrome endpoints.

When Typst output is cramped, move labels into reserved whitespace or enlarge `length`/page width. Do not let labels touch dots, caps, cups, crossings, or frame borders.

VGQEC tutorial conventions from arXiv:2410.02608v2 and `42005_2026_2681_MOESM1_ESM.pdf`:

- Quon basics: caps are one-qubit basis states; black dot charges switch basis value; variable crossings with `alpha` produce no-charge and two-charge terms.
- Three-qubit repetition graph: three blue discs represent physical qubits; no charges gives `sqrt(2)|+>_L`; charges give `sqrt(2)|->_L`; the cycle between discs 1 and 3 gives `Z_1 Z_3`.
- Three-qubit VGQEC: one red parameter crossing gives the `alpha`-dependent codewords.
- Five-qubit code: five blue discs represent the `[[5,1,3]]` graph; even cycles are stabilizers. Use orange to show `L_1: 2 -> 4 -> 3 -> 5 -> 2`.
- Five-qubit VGQEC: red parameter nodes `alpha_1,...,alpha_5` mark variable crossings; a compact circuit sketch may show fixed `E_c` followed by variational `U_E`.

The arXiv source ships Fig. 1 and the five-qubit encoding circuit as vector PDFs. Use the paper-exact image macros when exact reproduction is required. The CeTZ graph macros mirror the LaTeX/TikZ coordinates where practical, but formulas should stay in surrounding prose to avoid text overlap in small canvases.
