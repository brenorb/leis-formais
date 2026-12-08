"""Todo arquivo de prova deve ser alcançável pela auditoria do build padrão."""

from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def test_audit_reaches_every_project_lean_module():
    seen = set()

    def visit(module):
        if module in seen:
            return
        path = ROOT / (module.replace(".", "/") + ".lean")
        if not path.exists():
            return  # Lean/Std vêm do toolchain fixado.
        seen.add(module)
        for imported in re.findall(r"^import\s+(\S+)", path.read_text(), re.M):
            visit(imported)

    visit("Audit")
    required = {
        str(p.relative_to(ROOT).with_suffix("")).replace("/", ".")
        for folder in (ROOT / "Leis", ROOT / "TestCases")
        for p in folder.rglob("*.lean")
    }
    assert required <= seen, f"Módulos fora da auditoria: {sorted(required - seen)}"
