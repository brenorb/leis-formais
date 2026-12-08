import importlib.util
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("progress", ROOT / "scripts/progress.py")
progress = importlib.util.module_from_spec(spec)
spec.loader.exec_module(progress)


def test_progress_matches_sources_and_models():
    for path, content in progress.outputs().items():
        assert path.read_text() == content


def test_every_article_has_explicit_semantic_status():
    coverage = json.loads((ROOT / "sources/coverage.json").read_text())
    assert len(coverage["articles"]) == coverage["text_articles"] == 424
    assert coverage["fully_modeled_articles"] == 0
    assert all(row["semantic_status"] in {"text_only", "partial"} for row in coverage["articles"])
    assert all(row["semantic_status"] == "text_only" for row in coverage["articles"]
               if row["section"] == "adct")
