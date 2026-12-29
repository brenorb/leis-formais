"""O replay paralelo deve conferir cada módulo e propagar falhas."""

from collections import Counter
import subprocess

import pytest

from scripts import recheck_proofs


def test_isolated_replays(monkeypatch, tmp_path):
    modules = ["Leis.CF.Text", "TestCases.Exemplo", "Verification", "Audit"]
    for module in modules:
        path = tmp_path / (module.replace(".", "/") + ".lean")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.touch()
    calls = []

    def record(command, *, cwd, check, timeout):
        assert cwd == tmp_path and check and timeout == 120
        assert command[:-1] == ["custom-lake", "env", "leanchecker"]
        calls.append(command[-1])

    monkeypatch.setattr(recheck_proofs, "ROOT", tmp_path)
    monkeypatch.setattr(subprocess, "run", record)
    recheck_proofs.main(["--lake", "custom-lake", "--jobs", "2"])
    assert Counter(calls) == Counter(modules)


def test_worker_failure_reaches_caller(monkeypatch, tmp_path):
    def reject(command, **kwargs):
        if command[-1] == "Audit":
            raise subprocess.CalledProcessError(1, command)

    monkeypatch.setattr(recheck_proofs, "ROOT", tmp_path)
    monkeypatch.setattr(subprocess, "run", reject)
    with pytest.raises(subprocess.CalledProcessError):
        recheck_proofs.main(["--jobs", "2"])
