"""Reconferir cada módulo em um processo separado de leanchecker."""

import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lake", default="lake")
    parser.add_argument("--jobs", type=int, default=1, choices=(1, 2),
                        help="Máximo de processos leanchecker simultâneos")
    args = parser.parse_args(argv)
    paths = sorted((ROOT / "Leis").rglob("*.lean"))
    paths += sorted((ROOT / "TestCases").rglob("*.lean"))
    paths += [ROOT / "Verification.lean", ROOT / "Audit.lean"]

    def recheck(path):
        module = str(path.relative_to(ROOT).with_suffix("")).replace("/", ".")
        print(f"leanchecker: {module}", flush=True)
        subprocess.run([args.lake, "env", "leanchecker", module],
                       cwd=ROOT, check=True, timeout=120)

    # Cada módulo continua em um processo próprio. Consumir os resultados
    # propaga também as falhas dos processos executados em paralelo.
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        list(pool.map(recheck, paths))


if __name__ == "__main__":
    main()
