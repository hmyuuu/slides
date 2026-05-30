---
title: Quon Language Typst Diagram Taxonomy
---

# Quon Language Typst Diagram Taxonomy

This reference maps the Quon-language diagram families to Typst helpers in `../assets/quon.typ`. It was prepared from the arXiv TeX sources for the original Quon paper and related papers.

## Sources Consulted

- arXiv:1612.02630, "Quons: A 3D Language for Quantum Information", source package `Quons-Arxiv-v3.tex`.
- arXiv:1707.03995, "Quon language: surface algebras and Fourier duality", source package `Quon_SFT_17-07-10.tex`.
- arXiv:1703.01302, "Charged String Tensor Networks", source package with PDF figures.
- arXiv:1602.02671, "Qudit Isotopy", source package `QI-v2.tex`.
- arXiv:1611.06447, "Constructive Simulation and Topological Design of Protocols", source package `CS-TDP.tex`.
- arXiv:1910.12065, "Quantized Graphs and Quantum Error Correction", source package `QGEC20191026arXiv.tex`.
- arXiv:2505.07804, "Quon Classical Simulation", source package with `Quon.tex`, `Clifford_algorithm.tex`, `MG_algorithm.tex`, and related figures.

## Coverage Table

| tag | Paper examples | Typst helper | Notes |
| --- | --- | --- | --- |
| charged-string-grammar | parafermion charge lines, multiplication, para-isotopy, twisted product | `#charged-string` | Use labels for charges and white under-strokes for crossings. |
| one-quon-bases | X/Y/Z one-quon pairings and reflected measurement | `#quon-basis` | The pairings connect four boundary points as neutral charge pairs. |
| multi-quon-state | 3-quon state in hemispheres | `#multi-quon` | Supports arbitrary count and labels. |
| transformation-and-joint-relation | n-quon transformation, joint relation, matrix-unit basis | `#quon-transformation`, `#joint-relation` | Use this family when showing decomposition through ONBs. |
| pauli-and-clifford | Pauli X/Y/Z lines; 1-quon F and G generators | `#pauli-line`, `#clifford-f`, `#clifford-g` | Pauli pictures are charged straight-line schematics; F/G are crossing permutations. |
| cnot-3d | 2D projection and 3D CNOT view | `#cnot-quon` | This is a schematic 3D-style view rather than a full perspective rendering. |
| resource-states | Bell `B+`, Bell `B-`, GHZ, Max | `#resource-state` | Use `kind: "bell-plus"`, `"bell-minus"`, `"ghz"`, or `"max"`. |
| teleportation | 3D teleportation protocol sketch | `#teleportation-sketch` | Shows Bell resource, measurement, and correction flow. |
| frobenius-spiders | CNOT decomposition, COPY/SUM, black/white spiders, Fourier duality | `#spider` | Black and white spider colors correspond to the two Frobenius structures. |
| string-genus | neutral loop around genus and removal relation | `#string-genus` | Represents the string-genus joint relation. |
| hopf-relations | C*-Hopf algebra relations and Hopf isotopy | `#hopf-relation` | Use for the compact law-level schematic. |
| surface-tangle | genus-2 surface tangle and surface algebra examples | `#surface-tangle` | Drawn from the surface-algebra sequel rather than the PNAS Quon paper. |

## Style Rules

- Use blue for 3-manifold boundary hints and black or purple/red for charged strings.
- Use dashed strokes for hidden arcs.
- Use small filled nodes for black spiders and white-filled nodes for white spiders.
- Pair every charged string with an opposite charge unless intentionally showing a local charged generator.
- For 3D diagrams, prefer readable topology over literal perspective. The paper itself uses schematic projections for many examples.
- Reserve space for every text label. Labels should sit beside, above, or below strands with visible whitespace; they should not be used as part of the line geometry.
- Treat PDF as the primary output. When rasterizing for review, use 300 DPI or higher so vector diagrams are judged at a fair resolution.
