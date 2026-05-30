#!/usr/bin/env python3
"""Check that the LaTeX skill exposes reusable Quon plotting macros and demo."""

from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[3]
SKILL = ROOT / "skills" / "quon-latex-graphs" / "SKILL.md"
STYLE = ROOT / "skills" / "quon-latex-graphs" / "assets" / "quon.sty"
DEMO = ROOT / "reports" / "quon-latex-demo.tex"

REQUIRED_STYLE_MACROS = [
    "quonChargedPair",
    "quonCrossing",
    "quonShellAt",
    "quonStateThree",
    "quonTransformation",
    "quonJointRelation",
    "quonBasisZ",
    "quonBasisX",
    "quonBasisY",
    "quonPauliLine",
    "quonCliffordF",
    "quonCliffordG",
    "quonCNOT",
    "quonBells",
    "quonTeleportation",
    "quonSpider",
    "quonSurfaceTangle",
]

REQUIRED_DEMO_CALLS = [
    "quonChargedPair",
    "quonCrossing",
    "quonStateThree",
    "quonTransformation",
    "quonJointRelation",
    "quonBasisZ",
    "quonBasisX",
    "quonBasisY",
    "quonPauliLine",
    "quonCliffordF",
    "quonCliffordG",
    "quonCNOT",
    "quonBells",
    "quonTeleportation",
    "quonSpider",
    "quonSurfaceTangle",
]


def read(path: Path) -> str:
    if not path.exists():
        print(f"missing: {path.relative_to(ROOT)}")
        return ""
    return path.read_text(encoding="utf-8")


def main() -> int:
    skill = read(SKILL)
    style = read(STYLE)
    demo = read(DEMO)
    ok = True

    for macro in REQUIRED_STYLE_MACROS:
        if f"\\newcommand{{\\{macro}}}" not in style:
            print(f"style missing macro: {macro}")
            ok = False

    for macro in REQUIRED_DEMO_CALLS:
        if f"\\{macro}" not in demo:
            print(f"demo missing macro call: {macro}")
            ok = False

    for marker in ("assets/quon.sty", "quon-latex-demo.tex", "general Quon"):
        if marker not in skill:
            print(f"skill missing marker: {marker}")
            ok = False

    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
