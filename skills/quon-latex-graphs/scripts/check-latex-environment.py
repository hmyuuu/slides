#!/usr/bin/env python3
"""Check the local TeX setup needed for Quons LaTeX graph builds."""

from pathlib import Path
import os
import shutil
import subprocess
import sys
from typing import Optional


ROOT = Path(__file__).resolve().parents[3]
TEXBIN = Path("/Library/TeX/texbin")
SOURCE = Path("/private/tmp/quon-sources/1612.02630/Quons-Arxiv-v3.tex")
REQUIRED_TOOLS = ["pdflatex", "tlmgr", "kpsewhich"]
REQUIRED_STY = ["xy.sty", "braket.sty", "doi.sty", "breakurl.sty"]


def env() -> dict[str, str]:
    out = os.environ.copy()
    out["PATH"] = f"{TEXBIN}:{out.get('PATH', '')}"
    return out


def find_tool(name: str) -> Optional[str]:
    return shutil.which(name, path=env()["PATH"])


def kpsewhich(filename: str) -> bool:
    result = subprocess.run(
        ["kpsewhich", filename],
        env=env(),
        cwd=ROOT,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    if result.returncode != 0:
        print(f"missing TeX file: {filename}")
        return False
    return True


def main() -> int:
    ok = True

    for tool in REQUIRED_TOOLS:
        if not find_tool(tool):
            print(f"missing tool: {tool}")
            ok = False

    if not SOURCE.exists():
        print(f"missing source: {SOURCE}")
        ok = False

    if ok:
        for sty in REQUIRED_STY:
            ok &= kpsewhich(sty)

    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
