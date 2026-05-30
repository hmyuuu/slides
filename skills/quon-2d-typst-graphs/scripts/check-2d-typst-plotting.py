#!/usr/bin/env python3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
ASSET = ROOT / "skills/quon-2d-typst-graphs/assets/quon2d.typ"
SKILL = ROOT / "skills/quon-2d-typst-graphs/SKILL.md"
REFERENCE = ROOT / "skills/quon-2d-typst-graphs/references/2d-dot-notation.md"
DEMO = ROOT / "reports/quon-2d-typst-demo.typ"
TUTORIAL = ROOT / "reports/quon-2d-noisy-qec-typst-tutorial.typ"

REQUIRED_FUNCTIONS = [
    "qtd-table-identity",
    "qtd-table-majorana",
    "qtd-table-parity",
    "qtd-table-global-parity",
    "qtd-table-ket-vac",
    "qtd-table-ket-state",
    "qtd-table-bra-vac",
    "qtd-table-bra-state",
    "qtd-table-pair-creation",
    "qtd-table-pair-annihilation",
    "qtd-table-positive-braid",
    "qtd-table-negative-braid",
    "qtd-table-scattering",
    "qtd-basis-encoder",
    "qtd-basis-dictionary",
    "qtd-majorana-dot-dictionary",
    "qtd-pair-dots-to-braid",
    "qtd-one-leg-zero",
    "qtd-two-leg-identity",
    "qtd-two-leg-x",
    "qtd-two-leg-z-rotation",
    "qtd-parity-tensor",
    "qtd-planar-tensor",
    "qtd-leg-bending",
    "qtd-tensor-contraction",
    "qtd-punctured-matchgate",
    "qtd-time-direction-dots",
    "qtd-noisy-circuit-slice",
    "qtd-syndrome-extraction",
    "qtd-repetition-code-timeline",
    "qtd-surface-code-patch",
    "qtd-paper-vgqec-overview",
    "qtd-paper-five-qubit-encoding-circuit",
    "qtd-quon-basis-primer",
    "qtd-quon-crossing-primer",
    "qtd-three-qubit-repetition-graph",
    "qtd-three-qubit-charged-graph",
    "qtd-three-qubit-cycle-stabilizer",
    "qtd-three-qubit-vgqec-graph",
    "qtd-five-qubit-code-graph",
    "qtd-five-qubit-cycle-l-one",
    "qtd-five-qubit-vgqec-graph",
    "qtd-five-qubit-encoding-circuit",
]

REQUIRED_DEMO_FUNCTIONS = [
    "qtd-table-identity",
    "qtd-table-majorana",
    "qtd-table-parity",
    "qtd-table-global-parity",
    "qtd-table-ket-vac",
    "qtd-table-ket-state",
    "qtd-table-bra-vac",
    "qtd-table-bra-state",
    "qtd-table-pair-creation",
    "qtd-table-pair-annihilation",
    "qtd-table-positive-braid",
    "qtd-table-negative-braid",
    "qtd-table-scattering",
]

REQUIRED_TUTORIAL_FUNCTIONS = [
    "qtd-paper-vgqec-overview",
    "qtd-quon-basis-primer",
    "qtd-quon-crossing-primer",
    "qtd-three-qubit-repetition-graph",
    "qtd-three-qubit-cycle-stabilizer",
    "qtd-three-qubit-vgqec-graph",
    "qtd-five-qubit-code-graph",
    "qtd-five-qubit-cycle-l-one",
    "qtd-five-qubit-vgqec-graph",
    "qtd-five-qubit-encoding-circuit",
]


def main() -> int:
    missing = []
    asset = ASSET.read_text()
    skill = SKILL.read_text() if SKILL.exists() else ""
    reference = REFERENCE.read_text() if REFERENCE.exists() else ""
    demo = DEMO.read_text() if DEMO.exists() else ""
    tutorial = TUTORIAL.read_text() if TUTORIAL.exists() else ""
    combined = asset + skill + reference + demo + tutorial

    for name in REQUIRED_FUNCTIONS:
        if f"#let {name}" not in asset:
            missing.append(f"asset missing {name}")
    for name in REQUIRED_DEMO_FUNCTIONS:
        if name not in demo:
            missing.append(f"demo missing {name}")
    for name in REQUIRED_TUTORIAL_FUNCTIONS:
        if name not in tutorial:
            missing.append(f"tutorial missing {name}")

    for cue in ["qtd-table-identity", "Table-I-faithful", "Majorana Diagram Dictionary", "qtd-red", "Quon Graphs for VGQEC Codes", "qtd-five-qubit-vgqec-graph", "qtd-orange", "513code.pdf", "513encode_circuit.pdf", "_paper-five-vertices"]:
        if cue not in combined:
            missing.append(f"missing cue {cue}")
    for cue in ["300 DPI", "reserved label zones", "visible whitespace", "length: 9mm", "width: 12.2in", "reserved whitespace"]:
        if cue not in combined:
            missing.append(f"missing visual QA cue {cue}")

    if missing:
        print("\n".join(missing))
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
