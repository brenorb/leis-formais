import importlib.util
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("import_constitution", ROOT / "scripts/import_constitution.py")
importer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(importer)


def test_snapshot_lossless_and_unambiguous():
    raw = (ROOT / "sources/constituicao.md").read_bytes()
    blocks = importer.parse(raw.decode())
    assert "".join(b["text"] for b in blocks).encode() == raw
    articles = [b for b in blocks if b["kind"] == "article"]
    assert len(articles) == 424
    assert len({(b["section"], b["number"]) for b in articles}) == 424
    assert sum(b["section"] == "permanent" for b in articles) == 276
    assert sum(b["section"] == "adct" for b in articles) == 148
    assert {str(n) for n in range(1, 251)} <= {
        b["number"] for b in articles if b["section"] == "permanent"
    }
    assert {str(n) for n in range(1, 139)} <= {
        b["number"] for b in articles if b["section"] == "adct"
    }
    assert any(b["number"] == "149-C" for b in articles)
    assert all("\n# " not in b["text"] for b in articles)


def test_duplicate_number_in_section_is_rejected():
    with pytest.raises(ValueError, match="duplicada"):
        importer.parse("**Art. 1º** A\n**Art. 1º** B\n" + importer.ADCT)


def test_adct_boundary_is_required():
    with pytest.raises(ValueError, match="ADCT"):
        importer.parse("**Art. 1º** A\n")


def test_ordinal_suffixes_and_source_lines():
    text = "Introdução\n**Art. 1º** A\n" + importer.ADCT + "**Art. 1º.** B\n"
    blocks = importer.parse(text)
    articles = [b for b in blocks if b["kind"] == "article"]
    assert [(b["section"], b["start_line"], b["end_line"]) for b in articles] == [
        ("permanent", 2, 2), ("adct", 4, 4)
    ]


def test_article_without_period_is_recognized():
    blocks = importer.parse("**Art. 42** A\n" + importer.ADCT)
    assert blocks[0]["number"] == "42"
    assert blocks[0]["kind"] == "article"


def test_unknown_article_marker_is_rejected():
    with pytest.raises(ValueError, match="não reconhecido"):
        importer.parse("**Art. quarenta** A\n" + importer.ADCT)


def test_generated_files_match():
    for path, content in importer.outputs().items():
        assert path.read_text() == content
