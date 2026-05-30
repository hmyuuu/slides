#!/usr/bin/env python3
"""Validate that Quons work is split into distinct LaTeX and Typst skills."""

from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[1]
ION = ROOT / "Ion.toml"
LATEX = ROOT / "skills" / "quon-latex-graphs"
TYPST = ROOT / "skills" / "quon-typst-graphs"
LATEX_2D = ROOT / "skills" / "quon-2d-latex-graphs"
TYPST_2D = ROOT / "skills" / "quon-2d-typst-graphs"
GOAL = ROOT / "reports" / "quon-goal-design.md"

QUON_SKILLS = (
    "quon-latex-graphs",
    "quon-typst-graphs",
    "quon-2d-latex-graphs",
    "quon-2d-typst-graphs",
)

TYPST_REPORT_IMPORTS = {
    "reports/quon-typst-demo.typ": "../skills/quon-typst-graphs/lib.typ",
    "reports/quon-typst-general-demo.typ": "../skills/quon-typst-graphs/lib.typ",
    "reports/quon-2d-typst-demo.typ": "../skills/quon-2d-typst-graphs/lib.typ",
    "reports/quon-2d-noisy-qec-typst-tutorial.typ": "../skills/quon-2d-typst-graphs/lib.typ",
    "reports/quon-2d-plot-comparison-typst.typ": "../skills/quon-2d-typst-graphs/lib.typ",
}


def read(path: Path) -> str:
    if not path.exists():
        print(f"missing: {path.relative_to(ROOT)}")
        return ""
    return path.read_text(encoding="utf-8")


def require(label: str, text: str, needles: list[str]) -> bool:
    ok = True
    for needle in needles:
        if needle not in text:
            print(f"{label} missing: {needle}")
            ok = False
    return ok


def main() -> int:
    ok = True
    if ION.exists():
        ion = ION.read_text(encoding="utf-8")
        for name in ("quon-latex-graphs", "quon-typst-graphs", "quon-2d-latex-graphs", "quon-2d-typst-graphs"):
            if f"{name} =" not in ion:
                print(f"Ion.toml missing skill: {name}")
                ok = False
    else:
        print("missing: Ion.toml")
        ok = False

    latex_skill = read(LATEX / "SKILL.md")
    typst_skill = read(TYPST / "SKILL.md")
    latex_asset = read(LATEX / "assets" / "quon.sty")
    latex_ref = read(LATEX / "references" / "latex-plotting-patterns.md")
    fidelity = read(TYPST / "scripts" / "check-latex-fidelity.py")
    goal = read(GOAL)
    latex_demo = read(ROOT / "reports" / "quon-latex-demo.tex")
    typst_demo = read(ROOT / "reports" / "quon-typst-general-demo.typ")
    latex_2d_skill = read(LATEX_2D / "SKILL.md")
    typst_2d_skill = read(TYPST_2D / "SKILL.md")
    latex_2d_asset = read(LATEX_2D / "assets" / "quon2d.sty")
    typst_2d_asset = read(TYPST_2D / "assets" / "quon2d.typ")
    latex_2d_demo = read(ROOT / "reports" / "quon-2d-latex-demo.tex")
    typst_2d_demo = read(ROOT / "reports" / "quon-2d-typst-demo.typ")
    tutorial_draft = read(ROOT / "reports" / "quon-2d-noisy-qec-tutorial-draft.md")
    latex_2d_tutorial = read(ROOT / "reports" / "quon-2d-noisy-qec-latex-tutorial.tex")
    typst_2d_tutorial = read(ROOT / "reports" / "quon-2d-noisy-qec-typst-tutorial.typ")

    for name in QUON_SKILLS:
        skill_dir = ROOT / "skills" / name
        lib = read(skill_dir / "lib.typ")
        harness = read(skill_dir / "scripts" / "harness.typ")
        builder = read(skill_dir / "scripts" / "build-harness.py")
        skill_doc = read(skill_dir / "SKILL.md")
        ok &= require(f"{name} typst lib", lib, ["#import", "#let"])
        ok &= require(f"{name} typst harness", harness, ['#import "../lib.typ": *'])
        ok &= require(f"{name} python harness", builder, ["typst", "harness.typ", "compile"])
        ok &= require(f"{name} skill doc", skill_doc, [f'#import "skills/{name}/lib.typ": *'])

    for rel, import_path in TYPST_REPORT_IMPORTS.items():
        ok &= require(rel, read(ROOT / rel), [import_path])

    ok &= require("latex skill", latex_skill, [
        "name: quon-latex-graphs",
        "Use when",
        "pdflatex",
        "tlmgr",
        "Quons-Arxiv-v3.tex",
        "latex-plotting-patterns.md",
        "PATH=/Library/TeX/texbin",
        "assets/quon.sty",
        "quon-latex-demo.tex",
    ])
    ok &= require("typst skill", typst_skill, [
        "name: quon-typst-graphs",
        "Typst",
        "CeTZ",
        "quon-latex-graphs",
        "latex-*",
        "quon-typst-general-demo.typ",
    ])
    ok &= require("latex asset", latex_asset, [
        "\\quonChargedPair",
        "\\quonStateThree",
        "\\quonCNOT",
        "\\quonTeleportation",
        "\\quonSurfaceTangle",
    ])
    ok &= require("latex reference", latex_ref, [
        "line width=3pt",
        "xscale=.5, yscale=.25",
        "CNOT red-blue split",
        "teleportation 3D strand",
    ])
    ok &= require("fidelity check", fidelity, [
        'LATEX_SKILL_DIR = ROOT / "skills" / "quon-latex-graphs"',
    ])
    ok &= require("goal design", goal, [
        "quon-latex-graphs",
        "quon-typst-graphs",
        "two skills",
    ])
    ok &= require("latex demo", latex_demo, [
        "\\quonChargedPair",
        "\\quonStateThree",
        "\\quonCNOT",
        "\\quonTeleportation",
    ])
    ok &= require("typst demo", typst_demo, [
        "#charged-string",
        "#latex-quon-state",
        "#latex-cnot",
        "#latex-teleportation",
    ])
    ok &= require("2d latex skill", latex_2d_skill, [
        "name: quon-2d-latex-graphs",
        "arXiv:2505.06336",
        "arXiv:2410.02608v2",
        "Table I",
        "dots instead of index",
        "assets/quon2d.sty",
        "VGQEC code tutorials",
        "paper-exact",
    ])
    ok &= require("2d typst skill", typst_2d_skill, [
        "name: quon-2d-typst-graphs",
        "Typst",
        "CeTZ",
        "Table I",
        "assets/quon2d.typ",
        "VGQEC code tutorials",
        "paper-exact",
    ])
    ok &= require("2d latex asset", latex_2d_asset, [
        "\\qtdTableIdentity",
        "\\qtdTableMajorana",
        "\\qtdTableKetState",
        "\\qtdTablePositiveBraid",
        "\\qtdTableScattering",
        "\\qtdNoisyCircuitSlice",
        "\\qtdSurfaceCodePatch",
        "\\qtdThreeQubitVGQECGraph",
        "\\qtdFiveQubitVGQECGraph",
        "\\qtdPaperVGQECOverview",
    ])
    ok &= require("2d typst asset", typst_2d_asset, [
        "qtd-table-identity",
        "qtd-table-majorana",
        "qtd-table-ket-state",
        "qtd-table-positive-braid",
        "qtd-table-scattering",
        "qtd-noisy-circuit-slice",
        "qtd-surface-code-patch",
        "qtd-three-qubit-vgqec-graph",
        "qtd-five-qubit-vgqec-graph",
        "qtd-paper-vgqec-overview",
    ])
    ok &= require("2d latex demo", latex_2d_demo, [
        "\\qtdTableIdentity",
        "\\qtdTableMajorana",
        "\\qtdTableKetState",
        "\\qtdTablePositiveBraid",
        "\\qtdTableScattering",
    ])
    ok &= require("2d typst demo", typst_2d_demo, [
        "qtd-table-identity",
        "qtd-table-majorana",
        "qtd-table-ket-state",
        "qtd-table-positive-braid",
        "qtd-table-scattering",
    ])
    ok &= require("2d tutorial draft", tutorial_draft, [
        "Quon Graphs for VGQEC Codes",
        "Three-qubit VGQEC code",
        "Five-qubit `[[5,1,3]]` code",
        "Five-qubit VGQEC code",
    ])
    ok &= require("2d latex tutorial", latex_2d_tutorial, [
        "\\qtdQuonBasisPrimer",
        "\\qtdPaperVGQECOverview",
        "\\qtdThreeQubitVGQECGraph",
        "\\qtdFiveQubitCycleLone",
        "\\qtdFiveQubitEncodingCircuit",
    ])
    ok &= require("2d typst tutorial", typst_2d_tutorial, [
        "qtd-quon-basis-primer",
        "qtd-paper-vgqec-overview",
        "qtd-three-qubit-vgqec-graph",
        "qtd-five-qubit-cycle-l-one",
        "qtd-five-qubit-encoding-circuit",
    ])

    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
