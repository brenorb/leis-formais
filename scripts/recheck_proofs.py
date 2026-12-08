"""Reconferir cada módulo em um processo separado de leanchecker."""

import argparse
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lake", default="lake")
    args = parser.parse_args()
    paths = sorted((ROOT / "Leis").rglob("*.lean"))
    paths += sorted((ROOT / "TestCases").rglob("*.lean"))
    paths += [ROOT / "Verification.lean", ROOT / "Audit.lean"]
    for path in paths:
        module = str(path.relative_to(ROOT).with_suffix("")).replace("/", ".")
        print(f"leanchecker: {module}", flush=True)
        subprocess.run([args.lake, "env", "leanchecker", module],
                       cwd=ROOT, check=True, timeout=120)


if __name__ == "__main__":
    main()
