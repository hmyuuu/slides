#!/usr/bin/env python3
"""Guard that the Typst implementation encodes LaTeX-derived Quon idioms."""

from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[3]
SKILL_DIR = ROOT / "skills" / "quon-typst-graphs"
LATEX_SKILL_DIR = ROOT / "skills" / "quon-latex-graphs"
MODULE = SKILL_DIR / "assets" / "quon.typ"
SKILL = SKILL_DIR / "SKILL.md"
DEMO = ROOT / "reports" / "quon-typst-demo.typ"
REFERENCE = LATEX_SKILL_DIR / "references" / "latex-plotting-patterns.md"

REQUIRED_REFERENCE_MARKERS = [
    "line width=3pt",
    "xscale=.5, yscale=.25",
    "dashed back arcs",
    "four boundary ticks",
    "white under-stroke",
    "CNOT red-blue split",
    "Bell nested arcs",
    "teleportation 3D strand",
]

REQUIRED_MODULE_SYMBOLS = [
    "_latex-wl",
    "_latex-half-ellipse",
    "_latex-quon-shell",
    "_latex-four-ticks",
    "_latex-basis-pairing",
    "_latex-cylinder-wall",
    "_latex-bell-shell",
    "latex-quon-state",
    "latex-quon-transformation",
    "latex-joint-relation",
    "latex-quon-basis",
    "latex-pauli-line",
    "latex-clifford-f",
    "latex-clifford-g",
    "latex-cnot",
    "latex-resource-bells",
    "latex-teleportation",
]

REQUIRED_DEMO_CALLS = [
    "latex-quon-state",
    "latex-quon-transformation",
    "latex-joint-relation",
    "latex-quon-basis",
    "latex-clifford-f",
    "latex-cnot",
    "latex-resource-bells",
    "latex-teleportation",
]


def read(path: Path) -> str:
    if not path.exists():
        print(f"missing: {path.relative_to(ROOT)}")
        return ""
    return path.read_text(encoding="utf-8")


def contains_all(label: str, text: str, needles: list[str]) -> bool:
    ok = True
    for needle in needles:
        if needle not in text:
            print(f"{label} missing: {needle}")
            ok = False
    return ok


def main() -> int:
    reference = read(REFERENCE)
    module = read(MODULE)
    skill = read(SKILL)
    demo = read(DEMO)

    ok = True
    ok &= contains_all("latex reference", reference, REQUIRED_REFERENCE_MARKERS)
    ok &= contains_all("module", module, [f"#let {name}" for name in REQUIRED_MODULE_SYMBOLS])
    ok &= contains_all("demo", demo, [f"#{name}" for name in REQUIRED_DEMO_CALLS])

    if "latex-plotting-patterns.md" not in skill:
        print("SKILL.md does not point agents to latex-plotting-patterns.md")
        ok = False

    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
