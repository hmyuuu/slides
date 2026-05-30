#!/usr/bin/env python3
from pathlib import Path
import shutil
import subprocess
import sys


def typst_bin() -> str:
    bundled = Path("/private/tmp/typst-0.14.2/typst-aarch64-apple-darwin/typst")
    if bundled.exists():
        return str(bundled)
    found = shutil.which("typst")
    if found:
        return found
    raise SystemExit("typst not found; install Typst or keep /private/tmp/typst-0.14.2 available")


def main() -> int:
    script = Path(__file__).resolve()
    skill_dir = script.parents[1]
    root = script.parents[3]
    source = skill_dir / "scripts" / "harness.typ"
    output = Path(sys.argv[1]) if len(sys.argv) > 1 else root / "reports" / f"{skill_dir.name}-harness.pdf"
    output.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([typst_bin(), "compile", "--root", str(root), str(source), str(output)], check=True)
    print(output)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
