"""Testa a auditoria com provas válidas e dependências deliberadamente inválidas."""

from __future__ import annotations

import argparse
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lake", default="lake", help="Executável lake do toolchain")
    args = parser.parse_args()
    template = (ROOT / "Audit.lean").read_text()
    insertion_point = "open Lean Elab Command in"
    cases = [
        ("valid", "theorem Leis.AuditFixture.ok : True := True.intro", None),
        ("local_axiom", "axiom Leis.AuditFixture.invented : False", "Axioma local proibido"),
        ("unfinished", "theorem Leis.AuditFixture.unfinished : False := by sorry", "sorryAx"),
        ("external_axiom", "axiom AuditExternal.falsehood : False\n"
         "theorem Leis.AuditFixture.external : False := AuditExternal.falsehood", "AuditExternal.falsehood"),
        ("native_evaluation", "theorem Leis.AuditFixture.native : True := by native_decide", "proibido"),
    ]
    for name, fixture, expected in cases:
        with tempfile.TemporaryDirectory(prefix="leis-proof-audit-") as directory:
            path = Path(directory) / "AuditFixture.lean"
            path.write_text(template.replace(insertion_point, fixture + "\n\n" + insertion_point, 1))
            result = subprocess.run([args.lake, "env", "lean", str(path)], cwd=ROOT,
                                    text=True, capture_output=True, timeout=60)
        if expected is None:
            assert result.returncode == 0, result.stdout + result.stderr
        else:
            assert result.returncode != 0, f"A auditoria aceitou {name}"
            assert expected in result.stdout + result.stderr, result.stdout + result.stderr
        print(f"Auditoria: {name} conferido.")


if __name__ == "__main__":
    main()
