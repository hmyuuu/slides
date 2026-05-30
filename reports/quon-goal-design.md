# Goal Design: Quon LaTeX and Typst Graph Skills

This design intentionally uses two skills for general plotting: `quon-latex-graphs` for LaTeX/TikZ Quon diagrams, and `quon-typst-graphs` for Typst/CeTZ Quon diagrams. Both skills support reusable Quon-language plotting beyond any single paper, while still using the Quons literature as visual reference material.

The 2D-dot notation from `arXiv:2505.06336` is handled by two additional Ion-managed skills: `quon-2d-latex-graphs` and `quon-2d-typst-graphs`. They specialize in basis encoders where tensor-leg values are plotted as Majorana dots instead of index labels.

## Goal 1: Build the LaTeX Reference Skill

**Objective:** Provide a reusable LaTeX/TikZ plotting skill for general Quon-language diagrams, extract and maintain the visual grammar used by Quons LaTeX/TikZ papers, compile source papers locally, and provide renderer-neutral plotting-pattern notes for downstream skills.

**Inputs:**
- Primary paper: `arXiv:1612.02630`
- Primary LaTeX source: `Quons-Arxiv-v3.tex`
- Rendered reference PDF built locally from the LaTeX source
- Dedicated LaTeX skill files in `skills/quon-latex-graphs`
- Reusable plotting asset: `skills/quon-latex-graphs/assets/quon.sty`
- General LaTeX demo: `reports/quon-latex-demo.tex`

**Research Tasks:**
- Extract TikZ styles, especially thick world-line strokes, dashed hidden arcs, white under-strokes for crossings, compressed ellipse scales, four endpoint ticks, and color conventions.
- Map each important source diagram to a semantic Typst macro rather than copying coordinates blindly.
- Record the extracted grammar in `skills/quon-latex-graphs/references/latex-plotting-patterns.md`.

**Implementation Tasks:**
- Create `skills/quon-latex-graphs/SKILL.md` for TeX setup, `pdflatex` builds, `tlmgr` package checks, and source extraction.
- Create `skills/quon-latex-graphs/assets/quon.sty` with semantic TikZ macros for charged strings, quon states, bases, transformations, gates, resources, teleportation, spiders, and surface tangles.
- Add `skills/quon-latex-graphs/scripts/check-latex-environment.py` to verify local TeX tools and packages.
- Add `skills/quon-latex-graphs/scripts/check-latex-plotting.py` to verify the reusable plotting asset and demo.
- Keep Typst implementation details out of this skill; document renderer-neutral source patterns separately from the LaTeX plotting macros.

**Acceptance Criteria:**
- The original LaTeX source compiles locally with TeX Live/BasicTeX.
- `quon-latex-graphs` is registered in `Ion.toml`.
- The LaTeX environment check passes.
- `reports/quon-latex-demo.tex` compiles to `reports/quon-latex-demo.pdf`.
- `assets/quon.sty` exposes reusable general plotting macros, not only paper-specific figure recreations.
- `latex-plotting-patterns.md` includes the key source idioms: `line width=3pt`, `xscale=.5, yscale=.25`, dashed back arcs, white under-strokes, CNOT red-blue split, Bell nested arcs, and teleportation 3D strands.

## Goal 2: Build the Typst Plotting Skill

**Objective:** Build an Ion-managed Codex skill that plots general Quons-language graph examples in Typst, covering reusable diagram families from `arXiv:1612.02630` and related Quons-language papers with available LaTeX sources.

**Inputs:**
- `arXiv:1612.02630`
- Related source set to inspect: `1602.02671`, `1611.06447`, `1703.01302`, `1707.03995`, `1910.12065`, and `2505.07804`
- Companion LaTeX skill: `quon-latex-graphs`
- Ion skill manager: `Roger-luo/Ion`
- Typst drawing backend: CeTZ

**Skill Deliverables:**
- `Ion.toml` registering both local skills.
- `skills/quon-latex-graphs/SKILL.md` and references for LaTeX source extraction.
- `skills/quon-typst-graphs/SKILL.md` with trigger guidance and workflow.
- `skills/quon-typst-graphs/assets/quon.typ` with reusable Typst macros.
- `skills/quon-typst-graphs/references/quon-language-taxonomy.md` covering diagram families and paper coverage.
- `skills/quon-typst-graphs/scripts/check-demo-coverage.py` for taxonomy coverage.
- `skills/quon-typst-graphs/scripts/check-latex-fidelity.py` for LaTeX-style macro coverage.
- `reports/quon-typst-general-demo.typ` and compiled `reports/quon-typst-general-demo.pdf`.
- `reports/quon-typst-demo.typ` and compiled `reports/quon-typst-demo.pdf` for paper-family coverage.

**Diagram Coverage:**
- Charged string grammar and parafermion crossings
- One-quon X/Y/Z bases and reflected measurements
- Multi-quon states and transformations
- Joint relation and transformation-basis diagrams
- Pauli lines and Clifford `F`/`G`
- 2D and 3D CNOT views
- Bell, GHZ, and Max resource states
- Teleportation
- Frobenius spiders, string-genus relation, Hopf relations
- Surface tangles from related Quon-language work

**Workflow:**
- Use Superpowers-style TDD: write coverage/fidelity checks before declaring the skill complete.
- Use Ion validation to ensure the skill is discoverable and valid.
- Compile both LaTeX and Typst artifacts as proof.
- Use rendered previews to catch layout problems that static checks cannot see.
- Keep ownership clear: `quon-latex-graphs` builds and extracts references; `quon-typst-graphs` renders Typst outputs from those references.

**Acceptance Criteria:**
- `ion validate skills/quon-latex-graphs` and `ion validate skills/quon-typst-graphs` report zero errors.
- Coverage and fidelity scripts exit successfully.
- Typst demo report compiles.
- LaTeX demo report compiles.
- The demo report contains examples for every required diagram family.
- The skill explains when to use generic schematic macros versus paper-faithful `latex-*` macros.

## Verification Commands

```bash
PATH=/Library/TeX/texbin:$PATH pdflatex -interaction=nonstopmode -halt-on-error -output-directory /private/tmp/quon-latex-build /private/tmp/quon-sources/1612.02630/Quons-Arxiv-v3.tex
python3 skills/quon-latex-graphs/scripts/check-latex-environment.py
python3 skills/quon-latex-graphs/scripts/check-latex-plotting.py
python3 scripts/check-quon-skill-split.py
python3 skills/quon-typst-graphs/scripts/check-demo-coverage.py
python3 skills/quon-typst-graphs/scripts/check-latex-fidelity.py
ion --json --pretty validate skills/quon-latex-graphs
ion --json --pretty validate skills/quon-typst-graphs
PATH=/Library/TeX/texbin:$PATH pdflatex -interaction=nonstopmode -halt-on-error -output-directory reports reports/quon-latex-demo.tex
/private/tmp/typst-0.14.2/typst-aarch64-apple-darwin/typst compile --root . reports/quon-typst-general-demo.typ reports/quon-typst-general-demo.pdf
/private/tmp/typst-0.14.2/typst-aarch64-apple-darwin/typst compile --root . reports/quon-typst-demo.typ reports/quon-typst-demo.pdf
python3 skills/quon-2d-latex-graphs/scripts/check-2d-latex-plotting.py
python3 skills/quon-2d-typst-graphs/scripts/check-2d-typst-plotting.py
ion --json --pretty validate skills/quon-2d-latex-graphs
ion --json --pretty validate skills/quon-2d-typst-graphs
PATH=/Library/TeX/texbin:$PATH pdflatex -interaction=nonstopmode -halt-on-error -output-directory reports reports/quon-2d-latex-demo.tex
/private/tmp/typst-0.14.2/typst-aarch64-apple-darwin/typst compile --root . reports/quon-2d-typst-demo.typ reports/quon-2d-typst-demo.pdf
```
