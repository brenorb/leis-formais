# Leis formais

Formalização em Lean 4 do acervo de [ctresb/leis](https://github.com/ctresb/leis),
começando pela Constituição Federal, conforme a prioridade definida por Breno.
Estadual, distrital e municipal ficam para uma etapa posterior.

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
