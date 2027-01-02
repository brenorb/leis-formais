# Leis formais

[![Verificação formal](https://github.com/brenorb/leis-formais/actions/workflows/verify.yml/badge.svg)](https://github.com/brenorb/leis-formais/actions/workflows/verify.yml)

Formalização em Lean 4 do acervo de [ctresb/leis](https://github.com/ctresb/leis),
começando pela Constituição Federal, conforme a prioridade definida por Breno.
Estadual, distrital e municipal ficam para uma etapa posterior.

## Inspiração

- [Publicação de Eli Vieira](https://x.com/elivieira/status/2130290411076002183).
- [Publicação de @lexifinadotcom](https://x.com/lexifinadotcom/status/2129733723381706938).

Referências de inspiração indicadas por Breno; a fonte dos textos legais é o
acervo de `ctresb/leis` identificado abaixo.

O trabalho tem duas medidas independentes: representação do texto como dados e
formalização semântica com teoremas. Um texto importado ainda não tem seu
significado formalizado. As provas verificam o modelo declarado; a fidelidade da
interpretação ao direito exige revisão jurídica.

## Reproduzir

Instale [Lean via elan](https://github.com/leanprover/elan). A versão está fixada
em `lean-toolchain`. Execute `lake build` e `lake exe verification`.
Não há dependências externas ao Lean/Std.

## Prioridade atual

1. Preservar integralmente a Constituição do snapshot da fonte.
2. Representar artigos permanentes e ADCT separadamente, com rastreabilidade.
3. Formalizar quóruns e processo legislativo (arts. 44–69).
4. Expandir a semântica para os demais dispositivos constitucionais e, depois,
   para as demais normas federais, reguladores, tratados e jurisprudência federal.

Não há declaração de verificação integral do ordenamento. O progresso e as
limitações de cada módulo serão registrados no repositório.

O [quadro de progresso](PROGRESSO.md) lista todos os 424 artigos, os recortes
modelados, os teoremas correspondentes e as pendências semânticas.

## Texto constitucional

Para o art. 15, o modelo distingue a edição de outubro da
[EC 142/2026](https://planalto.gov.br/ccivil_03/constituicao/emendas/emc/emc142.htm).
O [manifesto complementar](sources/support/manifest.json) fixa também a edição
integral da Câmara de 09/12, preservada por [Cendar-Lab](https://github.com/Cendar-Lab/constituicao-1988-lean/tree/0743bd98bac64ad6245d3af520f9d547559fd339/fontes).
Os totais e o texto importado em Lean continuam relativos à edição de outubro.
A incorporação dos demais dispositivos da emenda segue pendente.

O snapshot `c9f21b4ab11aa0d7ca6fe861d75028e94219c2d6` contém 424 artigos:
276 no corpo permanente (incluindo artigos com letras) e 148 no ADCT.
O Markdown integral está em `sources/constituicao.md`; sua identidade SHA-256,
blob Git e edição estão em `sources/manifest.json`. É a edição da fonte,
obtida por ela em 20/10/2026; não há atualização automática para o texto atual.

`Leis/Constitution/Text.lean` preserva todo o texto como fatias literais e prova
as contagens por seção. O importador confere a reprodução byte a byte; os
artigos têm índices de linhas em `sources/articles.json`.

```sh
python3 scripts/import_constitution.py --check
uv run --group dev python -m pytest -q
```

A importação conserva também as regras constitucionais relativas a Estados e
Municípios; o adiamento dessas esferas refere-se às suas legislações próprias.

As [decisões de modelagem e os limites de cada prova](docs/SEMANTICA.md) indicam
quais dispositivos já possuem semântica e quais ainda estão apenas transcritos.

As referências complementares em `sources/support/manifest.json` usam o mesmo
commit e têm hashes próprios. Incluem as ECs 103/2019 e 135/2024, com transições
de vantagens e parcelas indenizatórias, e a Súmula Vinculante 37. Preservar uma
referência integral não significa formalizar integralmente seu conteúdo. O
acervo complementar preserva também a Lei de Greve, a Lei de Improbidade e
sua reforma de 2021, com os Temas 531, 541, 666, 897, 899 e 1199 do STF.
Os metadados de histórico dos precedentes não são usados para inferir datas
de julgamento, aprovação ou vigência; os enunciados são conferidos
separadamente na fonte oficial ao desenvolver os modelos.

## Verificação contínua

Cada push executa os testes de importação, `lake build`, auditoria transitiva
de axiomas e `leanchecker`. A auditoria rejeita axiomas locais e dependências
fora de `propext`, `Classical.choice` e `Quot.sound`, incluindo `sorryAx` e
atalhos de avaliação nativa. Um teste confere que todos os módulos Lean do
projeto são alcançados pela auditoria.

O CI usa `--jobs 2` na segunda conferência. Cada módulo roda em um processo
isolado do `leanchecker`. Se qualquer processo falhar, a verificação falha.
O padrão local é um processo por vez.

Para repetir a segunda conferência de provas localmente:

```sh
python3 scripts/recheck_proofs.py
```

Para desenvolvimento, ative os checks locais antes de cada commit:

```sh
git config core.hooksPath .githooks
```
