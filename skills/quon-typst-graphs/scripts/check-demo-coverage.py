#!/usr/bin/env python3
"""Check that the Quon Typst demo covers the intended diagram families."""

from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[3]
SKILL = ROOT / "skills" / "quon-typst-graphs" / "SKILL.md"
TAXONOMY = ROOT / "skills" / "quon-typst-graphs" / "references" / "quon-language-taxonomy.md"
MODULE = ROOT / "skills" / "quon-typst-graphs" / "assets" / "quon.typ"
DEMO = ROOT / "reports" / "quon-typst-demo.typ"
GENERAL_DEMO = ROOT / "reports" / "quon-typst-general-demo.typ"

REQUIRED_TAGS = [
    "charged-string-grammar",
    "one-quon-bases",
    "multi-quon-state",
    "transformation-and-joint-relation",
    "pauli-and-clifford",
    "cnot-3d",
    "resource-states",
    "teleportation",
    "frobenius-spiders",
    "string-genus",
    "hopf-relations",
    "surface-tangle",
]

REQUIRED_MODULE_EXPORTS = [
    "charged-string",
    "quon-basis",
    "multi-quon",
    "quon-transformation",
    "joint-relation",
    "pauli-line",
    "clifford-f",
    "clifford-g",
    "cnot-quon",
    "resource-state",
    "teleportation-sketch",
    "spider",
    "string-genus",
    "hopf-relation",
    "surface-tangle",
]

REQUIRED_GENERAL_CALLS = [
    "charged-string",
    "latex-quon-basis",
    "latex-quon-state",
    "latex-quon-transformation",
    "latex-joint-relation",
    "latex-cnot",
    "latex-teleportation",
    "latex-resource-bells",
    "surface-tangle",
]


def read(path: Path) -> str:
    if not path.exists():
        print(f"missing: {path.relative_to(ROOT)}")
        return ""
    return path.read_text(encoding="utf-8")


def main() -> int:
    ok = True
    skill = read(SKILL)
    taxonomy = read(TAXONOMY)
    module = read(MODULE)
    demo = read(DEMO)
    general_demo = read(GENERAL_DEMO)

    if "Describe what this skill does" in skill:
        print("placeholder remains in SKILL.md")
        ok = False

    for cue in ["300 DPI", "overlap", "widen the grid/table cell"]:
        if cue not in skill:
            print(f"skill missing visual QA cue: {cue}")
            ok = False

    for cue in ["300 DPI", "visible whitespace"]:
        if cue not in taxonomy:
            print(f"taxonomy missing visual QA cue: {cue}")
            ok = False

    for cue in ["width: 9.8in", "columns: (1fr, 1fr)"]:
        if cue not in demo + general_demo:
            print(f"demo missing layout cue: {cue}")
            ok = False

    for tag in REQUIRED_TAGS:
        if f"tag: {tag}" not in demo:
            print(f"demo missing tag: {tag}")
            ok = False
        if tag not in taxonomy:
            print(f"taxonomy missing tag: {tag}")
            ok = False

    for export in REQUIRED_MODULE_EXPORTS:
        if f"#let {export}" not in module:
            print(f"module missing export: {export}")
            ok = False

    for call in REQUIRED_GENERAL_CALLS:
        if f"#{call}" not in general_demo:
            print(f"general demo missing call: {call}")
            ok = False

    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
