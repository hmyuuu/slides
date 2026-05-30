#!/usr/bin/env python3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
ASSET = ROOT / "skills/quon-2d-latex-graphs/assets/quon2d.sty"
DEMO = ROOT / "reports/quon-2d-latex-demo.tex"
TUTORIAL = ROOT / "reports/quon-2d-noisy-qec-latex-tutorial.tex"

REQUIRED_MACROS = [
    "\\qtdTableIdentity",
    "\\qtdTableMajorana",
    "\\qtdTableParity",
    "\\qtdTableGlobalParity",
    "\\qtdTableKetVac",
    "\\qtdTableKetState",
    "\\qtdTableBraVac",
    "\\qtdTableBraState",
    "\\qtdTablePairCreation",
    "\\qtdTablePairAnnihilation",
    "\\qtdTablePositiveBraid",
    "\\qtdTableNegativeBraid",
    "\\qtdTableScattering",
    "\\qtdBasisEncoder",
    "\\qtdBasisDictionary",
    "\\qtdMajoranaDotDictionary",
    "\\qtdPairDotsToBraid",
    "\\qtdOneLegZero",
    "\\qtdTwoLegIdentity",
    "\\qtdTwoLegX",
    "\\qtdTwoLegZRotation",
    "\\qtdParityTensor",
    "\\qtdPlanarTensor",
    "\\qtdLegBending",
    "\\qtdTensorContraction",
    "\\qtdPuncturedMatchgate",
    "\\qtdTimeDirectionDots",
    "\\qtdNoisyCircuitSlice",
    "\\qtdSyndromeExtraction",
    "\\qtdRepetitionCodeTimeline",
    "\\qtdSurfaceCodePatch",
    "\\qtdPaperVGQECOverview",
    "\\qtdPaperFiveQubitEncodingCircuit",
    "\\qtdQuonBasisPrimer",
    "\\qtdQuonCrossingPrimer",
    "\\qtdThreeQubitRepetitionGraph",
    "\\qtdThreeQubitChargedGraph",
    "\\qtdThreeQubitCycleStabilizer",
    "\\qtdThreeQubitVGQECGraph",
    "\\qtdFiveQubitCodeGraph",
    "\\qtdFiveQubitCycleLone",
    "\\qtdFiveQubitVGQECGraph",
    "\\qtdFiveQubitEncodingCircuit",
]

REQUIRED_DEMO_CALLS = [
    "\\qtdTableIdentity",
    "\\qtdTableMajorana",
    "\\qtdTableParity",
    "\\qtdTableGlobalParity",
    "\\qtdTableKetVac",
    "\\qtdTableKetState",
    "\\qtdTableBraVac",
    "\\qtdTableBraState",
    "\\qtdTablePairCreation",
    "\\qtdTablePairAnnihilation",
    "\\qtdTablePositiveBraid",
    "\\qtdTableNegativeBraid",
    "\\qtdTableScattering",
]

REQUIRED_TUTORIAL_CALLS = [
    "\\qtdPaperVGQECOverview",
    "\\qtdQuonBasisPrimer",
    "\\qtdQuonCrossingPrimer",
    "\\qtdThreeQubitRepetitionGraph",
    "\\qtdThreeQubitCycleStabilizer",
    "\\qtdThreeQubitVGQECGraph",
    "\\qtdFiveQubitCodeGraph",
    "\\qtdFiveQubitCycleLone",
    "\\qtdFiveQubitVGQECGraph",
    "\\qtdFiveQubitEncodingCircuit",
]


def main() -> int:
    missing = []
    asset = ASSET.read_text()
    demo = DEMO.read_text() if DEMO.exists() else ""
    tutorial = TUTORIAL.read_text() if TUTORIAL.exists() else ""

    for macro in REQUIRED_MACROS:
        if macro not in asset:
            missing.append(f"asset missing {macro}")
    for call in REQUIRED_DEMO_CALLS:
        if call not in demo:
            missing.append(f"demo missing {call}")
    for call in REQUIRED_TUTORIAL_CALLS:
        if call not in tutorial:
            missing.append(f"tutorial missing {call}")
    for keyword in ["qtd/tableline", "Table-I-faithful", "Majorana Diagram Dictionary", "qtd/value1", "qtd/error", "qtd/syndrome", "Quon Graphs for VGQEC Codes", "qtd/codecycle", "qtd/param", "513code.pdf", "513encode_circuit.pdf", "qtdPaperFiveVertices"]:
        if keyword not in asset + demo + tutorial:
            missing.append(f"missing cue {keyword}")

    if missing:
        print("\n".join(missing))
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
