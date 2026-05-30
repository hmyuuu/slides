# 2D Quon Dot Notation Notes

Source: arXiv:2505.06336, "2D Quon Language: Unifying Framework for Cliffords, Matchgates, and Beyond".

## Core Objects

Table I's dictionary diagrams are the clean base layer:

- identity: parallel Majorana worldlines labeled `1`, `2`, `...`, `2n`;
- Majorana and parity operators: filled dot(s) on the affected worldline(s);
- global parity: filled dots on every shown worldline;
- ket/bra states: caps/cups with scalar `2^{-n/4}`, with optional `p_i` dots for basis states;
- pair creation/annihilation: local cap/cup between `j` and `j+1`;
- braid/scattering elements: a local crossing, with scattering carrying a small angle label.

A 2D Quon diagram has two layers:

- the background manifold, drawn as a blue or blue-filled 2D region with open and closed boundary intervals;
- the Majorana diagram, drawn as thin worldlines, dots, braids, and scattering elements embedded in that manifold.

Closed boundary intervals are emphasized in blue. Boundary-tracking Majoranas are often red in matchgate examples.

## Dots

A dot on a Majorana worldline represents a Majorana operator action. Multiple dots on one time slice are interpreted with the paper's left-to-right pairing convention. Dots are not just decoration: with dots present, the time direction changes the scalar convention, so rotated diagrams are not automatically equivalent.

Use dot encoders when an external tensor leg should show its bit value visually. For a 1-qubit basis encoder, four Majoranas meet the encoder; the value-1 case is represented by adding paired dots, while the value-0 case is the undotted or open-placeholder case.

## Reusable Families

- Basis encoder: thick gray tensor leg attached to a gray/blue semicircular encoder with four Majorana endpoints.
- Generator table: 1-leg zero, 2-leg identity, X, Z-rotation/scattering, X-rotation, and 3-leg parity tensor P.
- Planar operations: rotate a tensor with its planar region/time arrow, bend legs, merge diagrams, and contract neighboring or non-neighboring tensor legs.
- Punctured matchgate: a 2D Quon diagram with boundary-tracking red Majoranas and a puncture/hole in the background manifold.

## Noisy Circuits and QEC Codes

Use the same dot notation for application tutorials:

- Noisy circuit slice: vertical Majorana worldlines, a local braid/scattering/gate region, red fault insertions, and blue syndrome markers on measurement bands.
- Syndrome extraction: data Majoranas through a stabilizer box, an ancilla cap/cup pair, a red data fault, and a blue readout defect.
- Repetition-code spacetime: data worldlines across repeated rounds, dashed measurement bands, a red error history segment, and paired blue syndrome defects.
- Surface-code patch: a small data lattice, alternating X/Z check boxes, red error chains, and blue syndrome endpoints.

These diagrams should be readable before they are compact. Leave reserved whitespace for labels such as `2n-1`, `s_2`, `data Majoranas`, and `syndrome`.

## VGQEC Code Graphs

For tutorials based on arXiv:2410.02608v2 and `42005_2026_2681_MOESM1_ESM.pdf`, use the paper source's code-graph vocabulary:

- Quon basics: caps represent qubit basis states; black dot charges change the basis value; a variable crossing with parameter `alpha` expands into no-charge and two-charge terms.
- Three-qubit repetition code: three blue physical-qubit discs encode `E(a|0> + b|1>) = a|000> + b|111>`. The uncharged graph is `sqrt(2)|+>_L`; the charged graph is `sqrt(2)|->_L`.
- Three-qubit cycle: the boundary cycle between discs 1 and 3 gives `O_L = Z_1 Z_3`.
- Three-qubit VGQEC: one red variable crossing `alpha` gives codewords with coefficients `(1 + exp(i alpha))/2` and `(1 - exp(i alpha))/2`.
- Five-qubit code: the `[[5,1,3]]` graph has five discs. Even cycles represent stabilizers, e.g. `L_1: 2 -> 4 -> 3 -> 5 -> 2` gives `X_2 Z_3 Z_4 X_5`.
- Five-qubit VGQEC: five red variable crossings `alpha_1,...,alpha_5` can be read as a fixed encoder `E_c` followed by a variational unitary `U_E`.

The arXiv source ships Fig. 1 and the five-qubit encoding circuit as vector PDFs, not as editable TikZ. Use the `qtdPaper...` macros when exact reproduction is needed. Use the redrawn TikZ macros when the report needs smaller source-derived graph components.

These assets are schematic plotters, not a proof engine. Cite the paper when using the diagrams as mathematical identities.
