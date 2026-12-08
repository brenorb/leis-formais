"""Importa o snapshot constitucional com identidade e partição sem perda de bytes."""

from __future__ import annotations

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
ARTICLE = re.compile(r"^\*\*Art\. (\d+(?:-[A-Z])?)(?:º\.?|\.)?\*\*", re.MULTILINE)
ADCT = "# ATO DAS DISPOSIÇÕES CONSTITUCIONAIS TRANSITÓRIAS\n"


def parse(text: str) -> list[dict]:
    """Fatias contíguas; headings e assinaturas não integram o texto dos artigos."""
    if text.count(ADCT) != 1:
        raise ValueError("O snapshot deve ter exatamente um início explícito de ADCT")
    adct_start = text.index(ADCT)
    starts: dict[int, tuple[str, str]] = {0: ("scaffolding", "")}
    for match in re.finditer(r"^#{1,6} .*$|^Brasília, 5 de outubro de 1988\.$", text, re.M):
        starts[match.start()] = ("scaffolding", "")
    for match in ARTICLE.finditer(text):
        starts[match.start()] = ("article", match.group(1))
    if len(list(ARTICLE.finditer(text))) != len(re.findall(r"^\*\*Art\.", text, re.M)):
        raise ValueError("Marcador de artigo não reconhecido; revisar o parser")
    positions = sorted(starts)
    blocks = []
    keys = set()
    for index, start in enumerate(positions):
        end = positions[index + 1] if index + 1 < len(positions) else len(text)
        kind, number = starts[start]
        section = "adct" if start >= adct_start else "permanent"
        key = (section, number)
        if kind == "article":
            if key in keys:
                raise ValueError(f"Identidade de artigo duplicada: {key}")
            keys.add(key)
        blocks.append({
            "section": section, "kind": kind, "number": number,
            "start_line": text.count("\n", 0, start) + 1,
            "end_line": text.count("\n", 0, end - 1) + 1,
            "text": text[start:end],
        })
    if "".join(block["text"] for block in blocks) != text:
        raise ValueError("A partição não reproduz o texto integral")
    return blocks


def lean_string(value: str) -> str:
    # JSON e Lean compartilham escapes de aspas, barras e quebras de linha.
    return json.dumps(value, ensure_ascii=False)


def render(blocks: list[dict], digest: str) -> str:
    lines = [
        "-- Gerado por scripts/import_constitution.py; não editar manualmente.",
        "import Leis.Source", "", "namespace Leis.Constitution.Text", "",
        f"def sourceSha256 : String := {lean_string(digest)}", "",
        "def blocks : List SourceBlock := [",
    ]
    for index, block in enumerate(blocks):
        suffix = "," if index + 1 < len(blocks) else ""
        lines.append(
            "  ⟨." + block["section"] + ", ." + block["kind"] + ", "
            + lean_string(block["number"]) + ", " + str(block["start_line"])
            + ", " + str(block["end_line"]) + ", " + lean_string(block["text"])
            + "⟩" + suffix
        )
    counts = Counter(b["section"] for b in blocks if b["kind"] == "article")
    lines += ["]", "", "def articles : List SourceBlock :=",
              "  blocks.filter (fun b => b.kind == .article)", "",
              "set_option maxRecDepth 10000 in",
              f"theorem article_count : articles.length = {sum(counts.values())} := by decide",
              "", "set_option maxRecDepth 10000 in",
              "theorem permanent_count :",
              "    (articles.filter (fun b => b.part == .permanent)).length = "
              f"{counts['permanent']} := by decide", "",
              "set_option maxRecDepth 10000 in",
              "theorem adct_count :",
              "    (articles.filter (fun b => b.part == .adct)).length = "
              f"{counts['adct']} := by decide", "",
              "end Leis.Constitution.Text", ""]
    return "\n".join(lines)


def outputs() -> dict[Path, str]:
    manifest = json.loads((ROOT / "sources/manifest.json").read_text())
    raw = (ROOT / "sources/constituicao.md").read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    git_blob = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()
    if (digest, git_blob, len(raw)) != (
        manifest["sha256"], manifest["git_blob_sha1"], manifest["bytes"]
    ):
        raise ValueError("O texto não corresponde à identidade fixada no manifesto")
    text = raw.decode("utf-8")
    blocks = parse(text)
    articles = [{k: v for k, v in b.items() if k != "text"}
                for b in blocks if b["kind"] == "article"]
    index = {"source_sha256": digest, "articles": articles}
    return {
        ROOT / "Leis/Constitution/Text.lean": render(blocks, digest),
        ROOT / "sources/articles.json": json.dumps(index, ensure_ascii=False, indent=2) + "\n",
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Confere sem escrever")
    args = parser.parse_args()
    for path, content in outputs().items():
        if args.check:
            if not path.exists() or path.read_text() != content:
                raise SystemExit(f"Arquivo desatualizado: {path.relative_to(ROOT)}")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content)
    print("Constituição: identidade e importação integral verificadas.")


if __name__ == "__main__":
    main()
