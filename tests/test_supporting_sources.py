import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def test_supporting_sources_match_pinned_git_blobs():
    manifest = json.loads((ROOT / "sources/support/manifest.json").read_text())
    main_manifest = json.loads((ROOT / "sources/manifest.json").read_text())
    assert manifest["repository"] == main_manifest["repository"]
    assert manifest["commit"] == main_manifest["commit"]
    paths = set()
    for entry in manifest["files"]:
        path = ROOT / "sources/support" / entry["local_path"]
        raw = path.read_bytes()
        assert len(raw) == entry["bytes"]
        assert hashlib.sha256(raw).hexdigest() == entry["sha256"]
        assert hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest() == entry["git_blob_sha1"]
        paths.add(path)
    assert paths == {path for path in (ROOT / "sources/support").iterdir()
                     if path.is_file() and path.name != "manifest.json"}


def test_ec142_complement_has_independent_provenance_and_art15():
    manifest = json.loads((ROOT / "sources/support/manifest.json").read_text())
    entry, = (row for row in manifest["files"] if row["local_path"].endswith("ec142.html"))
    assert entry["repository"] == "https://github.com/Cendar-Lab/constituicao-1988-lean"
    assert entry["commit"] == "0743bd98bac64ad6245d3af520f9d547559fd339"
    text = (ROOT / "sources/support" / entry["local_path"]).read_text(encoding=entry["encoding"])
    assert "III-A - prisão provisória, durante o período de recolhimento;" in " ".join(text.split())
