"""Gates locais: impedir commits com importação, cobertura, testes ou provas quebrados."""

from pathlib import Path
import os
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main():
    lake = shutil.which("lake")
    if lake is None:
        version = (ROOT / "lean-toolchain").read_text().strip().split(":")[-1].removeprefix("v")
        candidates = sorted(ROOT.glob(f".tools/lean-{version}-*/bin/lake"))
        if not candidates:
            raise SystemExit("Lean não encontrado: instale o toolchain de lean-toolchain.")
        lake = str(candidates[0])
    env = {**os.environ, "UV_CACHE_DIR": str(ROOT / ".cache/uv")}
    commands = [
        ["python3", "scripts/import_constitution.py", "--check"],
        ["python3", "scripts/progress.py", "--check"],
        ["uv", "run", "--locked", "--group", "dev", "python", "-m", "pytest", "-q"],
        [lake, "build"],
    ]
    for command in commands:
        subprocess.run(command, cwd=ROOT, env=env, check=True)


if __name__ == "__main__":
    main()
