# Trabalho neste repositório

- Prioridade de Breno: começar pela Constituição; aprofundar Constituição e
  processo legislativo antes de expandir para o restante do acervo federal.
- Estados, Distrito Federal e Municípios ficam para outra etapa quanto às suas
  legislações próprias. Preserve o texto integral da Constituição Federal.
- Preserve as duas referências de inspiração do README.
- Faça commits atômicos, convencionais, com documentação e verificação da mudança.

## Fontes e cobertura

- `sources/manifest.json` fixa repositório, commit, blob e SHA-256 da edição.
  Atualizações de edição devem atualizar texto, manifesto, importação e cobertura
  juntos; nunca corrija silenciosamente uma citação no snapshot.
- Preserve HTML pelo conteúdo base64 do blob Git e confira o hash dos bytes
  decodificados; registre a codificação original no manifesto complementar.
- `Text.lean` é gerado. Use `python3 scripts/import_constitution.py`.
- Separe CF permanente e ADCT. Artigos com letras são identidades próprias.
- Acrescente recortes e teoremas em `docs/coverage-map.json` e explique as
  hipóteses em `docs/SEMANTICA.md`; regenere `python3 scripts/progress.py`.
- Texto como dado, enumeração de conceitos e prova semântica têm alcances
  diferentes. Registre os limites e mantenha a cobertura parcial até justificar
  a completude de cada dispositivo. Não use número de teoremas como percentual
  de correção jurídica.

## Provas

- Use termos conferidos pelo kernel. A auditoria aceita somente `propext`,
  `Classical.choice` e `Quot.sound`; não acrescente axiomas locais, `sorry`,
  `admit` ou `native_decide` às provas do projeto.
- Explicite certificações de fatos jurídicos e classificações materiais como
  entradas. Documente interpretações, exceções e requisitos ainda ausentes.
- Distinga votos, presença, tamanho de cada Casa e os relógios constitucionais.
- Inclua cenários positivos e negativos, especialmente nos limites e exceções.
- Use identificadores como `adminStructure`, `localShare`, `protectedChange` e
  `sourceSection`; palavras reservadas de Lean ficam restritas à sintaxe.
- Em atualizações de registros Lean com vários campos em linhas distintas,
  comece os campos após `with` em linhas próprias e com indentação uniforme.
- Importe todos os módulos de prova pelo caminho de `Audit.lean`. O teste de
  fechamento de imports deve permanecer aprovado.

## Verificação

Ative a barreira local com `git config core.hooksPath .githooks`. Ela exige
importação e cobertura atualizadas, pytest aprovado e build Lean completo antes
de aceitar o commit. Aguarde e confira o resultado dos processos de verificação
antes de iniciar operações Git que publiquem o progresso.

```sh
python3 scripts/import_constitution.py --check
python3 scripts/progress.py --check
uv run --group dev python -m pytest -q
lake build
lake exe verification
python3 scripts/recheck_proofs.py
python3 scripts/test_proof_audit.py
```

Se Lean estiver apenas em `.tools/`, use o executável `lake` dessa instalação e
passe seu caminho com `--lake` aos dois scripts. No Linux, mantenha o replay de
cada módulo em processo separado; a chamada conjunta do `leanchecker` v4.36.0
falhou por sinal 11 no GitHub Actions, embora o build e a auditoria passassem.
O script de replay separado foi verificado em macOS e no CI Linux.

Antes de relatar um push como verificado, confira o resultado do GitHub Actions
para o mesmo SHA. A meta completa continua aberta enquanto houver dispositivos
constitucionais ou normas federais sem formalização semântica.
