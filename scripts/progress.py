"""Gera cobertura constitucional por artigo, separando texto e semântica parcial."""

from __future__ import annotations

import argparse
from collections import Counter
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def outputs() -> dict[Path, str]:
    index = json.loads((ROOT / "sources/articles.json").read_text())
    mapping = json.loads((ROOT / "docs/coverage-map.json").read_text())
    rows = []
    declarations = {}
    theorem_count = 0
    for path in sorted((ROOT / "Leis/Constitution").glob("*.lean")):
        if path.stem == "Text":
            continue
        for line, text in enumerate(path.read_text().splitlines(), 1):
            match = re.match(r"theorem (?:\w+\.)?(\w+)", text)
            if match:
                theorem_count += 1
                declarations[match.group(1)] = (path, line)
    used_keys = set()
    for article in index["articles"]:
        evidence = mapping.get(article["number"]) if article["section"] == "permanent" else None
        if evidence:
            used_keys.add(article["number"])
            for name in evidence["theorems"]:
                if name not in declarations:
                    raise ValueError(f"Teorema referenciado não encontrado: {name}")
            for module in evidence["modules"]:
                if not (ROOT / "Leis/Constitution" / (module + ".lean")).is_file():
                    raise ValueError(f"Módulo não encontrado: {module}")
        rows.append({**article, "semantic_status": "partial" if evidence else "text_only",
                     "evidence": evidence})
    if set(mapping) != used_keys:
        raise ValueError("Mapa referencia artigo ausente ou seção incorreta")
    counts = Counter(row["semantic_status"] for row in rows)
    scenarios = sum(len(re.findall(r"^example\s", path.read_text(), re.M))
                    for path in (ROOT / "TestCases").glob("*.lean"))
    summary = {
        "source_sha256": index["source_sha256"], "text_articles": len(rows),
        "partially_modeled_articles": counts["partial"], "fully_modeled_articles": 0,
        "authored_named_theorems": theorem_count, "lean_scenarios": scenarios,
        "articles": rows,
    }
    lines = ["# Progresso constitucional", "",
             "Gerado por `python3 scripts/progress.py`; edição fixada em `sources/manifest.json`.", "",
             "| Medida | Quantidade |", "| --- | ---: |",
             f"| Artigos com texto integral representado em Lean | {len(rows)} / {len(rows)} |",
             f"| Artigos com algum modelo semântico parcial | {counts['partial']} / {len(rows)} |",
             "| Artigos declarados semanticamente completos | 0 |",
             f"| Teoremas nomeados escritos nos módulos semânticos | {theorem_count} |",
             f"| Cenários Lean positivos e negativos | {scenarios} |", "",
             "A contagem de teoremas exclui auxiliares gerados pelo compilador e provas de",
             "contagem do texto; não mede completude jurídica. Todos os modelos semânticos",
             "estão sujeitos às [hipóteses e limitações documentadas](docs/SEMANTICA.md).", "",
             "## Próximos passos", "",
             "1. Aprofundar os arts. 59–69, incluindo iniciativa reservada, veto parcial e rejeição seletiva de emendas.",
             "2. Aprofundar os conceitos e deveres dos arts. 1º–5º; ampliar nacionalidade e direitos políticos.",
             "3. Ampliar artigo a artigo, preservando o ADCT e as regras de transição.",
             "4. Depois da Constituição, avançar no restante da esfera federal da fonte.", "",
             "## Modelos e evidências", "",
             "| Artigo permanente | Recorte modelado | Provas |", "| --- | --- | --- |"]
    for number, evidence in mapping.items():
        links = []
        for name in evidence["theorems"]:
            path, line = declarations[name]
            links.append(f"[`{name}`]({path.relative_to(ROOT)}#L{line})")
        lines.append(f"| {number} | {evidence['scope']} | " + "; ".join(links) + " |")
    lines += ["", "## Cobertura de todos os artigos", "",
              "`parcial` significa que apenas o recorte acima tem modelo; `texto` indica semântica pendente.", "",
              "| Seção | Artigo | Texto de referência | Semântica |", "| --- | --- | --- | --- |"]
    for row in rows:
        section = "CF" if row["section"] == "permanent" else "ADCT"
        status = "parcial" if row["semantic_status"] == "partial" else "texto"
        lines.append(f"| {section} | {row['number']} | [linha {row['start_line']}](sources/constituicao.md#L{row['start_line']}) | {status} |")
    return {
        ROOT / "PROGRESSO.md": "\n".join(lines) + "\n",
        ROOT / "sources/coverage.json": json.dumps(summary, ensure_ascii=False, indent=2) + "\n",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for path, content in outputs().items():
        if args.check:
            if not path.exists() or path.read_text() != content:
                raise SystemExit(f"Progresso desatualizado: {path.relative_to(ROOT)}")
        else:
            path.write_text(content)
    print("Cobertura constitucional conferida.")


if __name__ == "__main__":
    main()
