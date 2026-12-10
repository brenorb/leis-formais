# Constituição: decisões de modelagem

Edição de referência: o snapshot identificado em `sources/manifest.json`.
Os totais de 513 Deputados e 81 Senadores aparecem em exemplos aritméticos;
os teoremas recebem o tamanho de cada Casa como parâmetro.

| Dispositivo | Representação | Propriedades verificadas | Limites |
| --- | --- | --- | --- |
| Art. 1º | `RepublicanFoundation`, `popularPowerRouteMeetsArt1` | Compromissos incluem os cinco fundamentos; rota representativa requer eleição certificada | Vocabulário e requisitos necessários; não define dignidade ou Estado Democrático de Direito, nem exige eleição para todos os cargos públicos |
| Art. 2º | `PowerArrangement` | Sem subordinação hierárquica entre Poderes distintos; compatibilidade abstrata com controle constitucionalmente autorizado | Harmonia e autorização de controles são certificadas; não decide conflitos concretos de competências |
| Art. 3º | `ObjectiveProfile` | Cada objetivo exige compromisso; compromisso registrado não implica resultado alcançado | Avaliação de atuação e omissão estatal não modelada; compromisso declarado não prova cumprimento do dever |
| Art. 4º | `InternationalPrinciple`, `LatinAmericanIntegrationCommitment` | Compromisso inclui direitos humanos e quatro dimensões de integração, com a finalidade indicada | Princípios permanecem conceitos abstratos; sem solução de conflitos internacionais ou ponderação |
| Art. 6º | `SocialRightCatalogEntry`, `FamilyIncomeProgramFacts` | Catálogo e programa de renda permanente, com normas legais e observância fiscal | Reconhecimento não prova realização material; valor e acesso efetivo dependem de legislação não modelada |
| Art. 7º XIII, XV e EC 141/2026 | `EC141Timeline`, `ec141ApplicableWeeklyLimit` | Patamares semanais de 44, 42 e 40 h; prazo máximo de adiamento de contratos públicos; exceções do art. 8º sem dispensa de repouso; salário e piso protegidos | Datas e enquadramentos certificados; sem cálculo civil de meses, regime diário compensatório, execução de medidas para pequenas empresas ou validação integral de componentes salariais |
| Art. 7º VI, VII, IX, XIII–XIV, XVI–XVIII e XXI | `IndividualLabourRights` | Condição coletiva para redução salarial; mínimo na remuneração variável; superioridade do trabalho noturno; pisos de horas extras, férias, licença e aviso | Bases e períodos equivalentes certificados; sem cálculo integral de folha, remuneração de aposentadoria ou regulamentação das licenças |
| Art. 7º XXV, XXVIII, XXXIII e § 1º | `MinorWorkFacts`, `domesticClauseExpresslyCoveredUnderArt7Paragraph1` | Faixa de assistência infantil; seguro não substitui indenização por dolo/culpa; aprendizagem não permite trabalho noturno de menor; listas domésticas disjuntas | Enquadramentos e condições legais certificados; não afasta responsabilidade objetiva nem esgota direitos de domésticos ou normas de proteção de menores |
| Art. 8º I–III, V–VIII | `UnionInstitutionalFacts`, `UnionProtectionTimeline` | Registro distinto de autorização prévia; representação da categoria sem requisito de filiação; livre filiação; participação coletiva; direitos de aposentados; proteção desde candidatura até marco certificado | Unicidade, falta grave e datas certificados; sem contribuição confederativa, processo de apuração de falta grave ou legislação rural específica |
| Art. 9º | `StrikeExerciseFacts` | Decisão pelos trabalhadores, atendimento de necessidades inadiáveis essenciais e base legal de responsabilidade por abuso | Sem aviso prévio legal, apuração de abusividade, contingentes mínimos ou regime de servidores públicos |
| Arts. 10–11 | `publicCollegiateParticipationMeetsArt10`, `companyRepresentationMeetsArt11` | Participação de ambos os polos em colegiado relevante; dever a partir de 201 empregados; representante não dispensa participação sindical em negociação | Não calcula composição de colegiado ou comissão de empregados; enquadramento e finalidade certificados |
| Art. 12 | `BirthNationalityFacts`, `ResidenceDuration`, `NationalityLossFacts` | Registro de filho de brasileiro no exterior dispensa opção após maioridade; naturalização extraordinária exige mais de quinze anos; reserva de cargos; renúncia não pode causar apatridia; outra nacionalidade sozinha não fundamenta perda | Fatos e competências certificados; sem concessão de naturalização, procedimento de perda ou reaquisição do § 5º; anos e frações não são calculados por calendário |
| Art. 14, §§ 1º–4º | `ElectoralPerson`, `CandidateConditions` | Faixas de voto, vedação para conscritos, idades mínimas e condições necessárias de elegibilidade; Presidência exige brasileiro nato | Registro antecipado e datas legais de aferição não calculados; paridade portuguesa e requisito de filiação certificados; disciplina militar do § 8º pendente |
| Art. 14, §§ 5º–7º e 10 | `executiveHeadNextTermMeetsArt14Paragraph5`, `ElectoralFamilyContext` | Terceiro período executivo consecutivo bloqueado; antecedência de seis meses para renúncia; parentesco e exceção de titular em reeleição; prazo e provas na impugnação | Contagem de substituições, parentesco, calendário e enquadramento territorial certificados; sem julgamento de inelegibilidades ou ação judicial |
| Art. 15 | `PoliticalRightsRestrictionFacts` | Cassação vedada; efeitos de condenação penal requerem trânsito em julgado e duração atual; deficiência isolada não é fundamento | Não escolhe perda ou suspensão para cada hipótese nem formaliza estatutos, tratados ou procedimento judicial |
| Art. 16 | `ElectoralProcessLawTiming` | Vigência pode coexistir com inaplicabilidade ao pleito | Enquadramento na janela constitucional anual é certificado; sem calendário ou escolha de interpretação para aniversário exato |
| Art. 17, § 3º e EC 97/2017 art. 3º | `PartyPerformanceFacts`, `partyPerformanceThresholdMet` | Vias por votos ou cadeiras são alternativas; UF distintas; um terço exige arredondamento para cima; critério definitivo implica o de 2026 | Dados de votos, titulares e distribuição de cadeiras são certificados; não calcula apuração nem concede acesso aos fundos |
| Art. 17 caput e §§ 1º, 2º e 4º | `PartyOperationFacts`, `partyRegistrationOrderMeetsArt17Paragraph2` | Veda financiamento e subordinação estrangeiros e organização paramilitar; personalidade precede registro; coligações proporcionais vedadas a partir de 2020 | Salvaguardas, fonte dos recursos e requisitos legais são certificados; autonomia interna permanece abstrata |
| Art. 17 §§ 5º–6º | `PartyDepartureFacts`, `partyDepartureTriggersLossUnderArt17` | Exceção por falta de desempenho protege a migração; anuência e justa causa impedem perda por desfiliação; senador fora desse recorte | Não afasta perdas independentes do mandato; referência de partido não concede verba e não resolve fusão ou incorporação |
| Art. 17 §§ 7º–9º | `WomenProgramBudget`, `PartyCampaignResourcePlan` | Pisos de 5% e 30% sem arredondar para baixo; participação feminina superior eleva o mínimo; cada fundo tem sua base; interseção de mulheres e pessoas pretas/pardas não duplica orçamento | Bases, candidaturas e gastos certificados; sem prestação de contas, devoluções, aplicação regional, compensações históricas ou regras infraconstitucionais adicionais |
| Art. 5º, XI e XVI | `HomeEntryContext`, `MeetingContext` | Ordem judicial isolada exige dia; socorro é exceção independente; reunião armada ou que frustre anterior não satisfaz o inciso | Consentimento válido, flagrante, socorro, aviso e demais fatos são certificados; jurisprudência não modelada |
| Art. 5º, XIX | `associationRestrictionMeetsArt5XIX` | Dissolução compulsória exige decisão final; suspensão exige decisão judicial | Verifica só essas condições, sem procedimento processual |
| Art. 5º, XXXIX e XL | `criminalLegalityMeetsArt5XXXIX`, `penalTemporalApplicationMeetsArt5XL` | Lei posterior prejudicial não retroage; definição e pena exigem anterioridade; retroatividade benéfica admitida | Tempos são instantes de vigência certificados; benefício ao réu é classificação externa |
| Art. 5º, XLVII | `penaltyKindMeetsArt5XLVII` | Guerra declarada só excepciona a pena de morte; penas cruéis e perpétuas continuam vedadas | Exceção exige certificação do art. 84 XIX; espécie “other” não significa validade integral da pena |
| Art. 47 | `Ballot`, `ordinaryApproved` | Sem maioria absoluta de presentes não há aprovação; empate não aprova | Votação binária; abstenções fora dos votos válidos; sem desempate regimental; regra geral condicionada à ausência de regra especial |
| Art. 69 | `complementaryApproved` | Aprovação exige mais da metade dos membros; implica presença suficiente e maioria simples | Não representa por si só todo o procedimento de lei complementar |
| Art. 60, I–III | `AmendmentInitiative`, `initiativeValid` | Limites de um terço em cada Casa; mais da metade das Assembleias | Contagens parlamentares pressupõem subscritores distintos; Assembleias têm identificadores distintos e certificação explícita de maioria relativa |
| Art. 60, § 1º | `EmergencyContext` | Intervenção, defesa e sítio impedem a aprovação modelada | A identificação da vigência dessas situações é entrada do modelo |
| Art. 60, § 2º | `AmendmentVotes` | Quatro votações com três quintos dos membros; cada turno tem presença suficiente | Não verifica identidade do texto votado, interstícios ou regras regimentais |
| Art. 60, § 3º | `AmendmentPromulgator` | Representa as Mesas das duas Casas como autoridade promulgadora | Ainda sem máquina de estados de promulgação |
| Art. 60, § 4º | `ProtectedChange` | Classificação de abolição da separação dos Poderes impede admissibilidade | A classificação jurídica das quatro cláusulas é externa; não há interpretação automática de propostas |
| Art. 60, § 5º | `amendmentResubmissionAllowed` | Mesma matéria rejeitada/prejudicada não retorna na mesma sessão | Identidade material e identidade da sessão são entradas |
| Art. 59 | `LegislativeInstrument` | Enumeração completa das sete espécies | Sem relações de validade ou hierarquia entre instrumentos |
| Art. 61 | `GeneralLawInitiator`, `PopularInitiative`, `ModeledBillIntroduction` | Cinco Estados distintos, 1% nacional e 0,3% local; reserva do § 1º exige Presidente mesmo com petição popular válida | Classificação de matérias, titularidade do cargo e assinaturas são certificadas; outras reservas de iniciativa e alternativa de decreto do art. 84 VI ainda pendentes |
| Art. 64 | `requiredStartingHouse`, `presidentialUrgencyBlocksAgenda` | Iniciativa presidencial inicia na Câmara; 45 dias por Casa, ressalva para códigos e itens com prazo constitucional; dez dias para emendas do Senado | Contagem certificada; a janela de dez dias usa dias corridos e não interpreta regras regimentais de recesso |
| Art. 65 | `reviewOutcome`, `House.other`, `BillReachable` | Casa revisora distinta; rejeição arquiva e emenda devolve; histórico exige aprovação da mesma versão antes de envio | Protocolo cobre aprovação integral e aceite integral de emenda; rejeição seletiva de emendas e diferenças redacionais ainda pendentes |
| Art. 67 | `rejectedBillResubmissionAllowed` | Reapresentação na mesma sessão exige maioria absoluta em uma das Casas | Identidade material é entrada; contagens de apoio devem ser certificadas |
| Art. 66, §§ 1º–3º | `vetoTimely`, `tacitSanction`, `PartialVetoTarget` | Silêncio após o prazo implica sanção no modelo; não cabe veto de palavras nem frações de unidades | Índices de dias úteis certificados, sem calendário; fundamentos materiais e comunicação não integram máquina de tramitação |
| Art. 66, §§ 4º–7º | `vetoRejected`, `vetoAgendaBlocked`, `fallbackPromulgator` | Derrubada exige maioria absoluta em cada Casa; sucessão das janelas de 48 horas | Sobrestamento é predicado abstrato; sucessão só se aplica aos casos dos §§ 3º e 5º sem promulgação anterior |
| Arts. 47, 65, 66 e 69 | `BillStep`, `BillReachable` | Todo histórico alcançável preserva aprovações necessárias; promulgação exige a mesma versão aprovada nas duas Casas; arquivamento e promulgação encerram o protocolo | Iniciativa, certificação de atos, calendários e publicação são externos; sem veto parcial, rejeição seletiva de emendas ou disposições constitucionais especiais de votação |
| Art. 62, caput e § 1º | `MPSubject`, `mpIssuanceMeetsModeledConditions` | Urgência e relevância necessárias; matérias vedadas bloqueiam; exceção de crédito extraordinário exige certificação | Outras vedações constitucionais, avaliação material dos pressupostos e jurisprudência ainda pendentes |
| Art. 62, §§ 3º, 4º, 7º e 12 | `NonRecessDayIndex`, `mpOperationalStatus` | Recesso suspende relógio; período inicial e única extensão; § 12 impede expiração automática no modelo | Fase processual é certificada; não há rastreamento do histórico de conversão ou sanção |
| Art. 62, §§ 10 e 11 | `mpReissuanceAllowed`, `relationsPreservedByMP` | Reedição bloqueada na mesma sessão; preservação só para atos durante vigência sem decreto após prazo | Identidade material e regime do decreto são entradas |
| Art. 62, § 2º | `mpTaxNextYearMeetsArt62Paragraph2` | Majoração de imposto fora das cinco exceções exige conversão até fim do ano de edição para efeitos no exercício seguinte | Não resolve anterioridades, calendário, validade ou efeitos em outros exercícios |
| Art. 62, §§ 5º e 9º | `MPMeritEvidence` | Parecer e juízo próprio de admissibilidade devem anteceder mérito; sessão conjunta não substitui sessões separadas | Tempos e teor dos atos são certificados; não reconstrói o processo de emissão do parecer |
| Art. 62, § 6º | `mpUrgencyRequired`, `mpUrgencyBlocksHouseItem` | Janela de 45 dias não reinicia na outra Casa; bloqueio só na Casa em tramitação e para item no alcance certificado | Regimento suspende no recesso; classificação dos itens e interpretação do MS 27.931 são externas |
| Art. 63 | `expenditureAmendmentAllowedUnderArt63` | Aumento de despesa administrativa é vedado; iniciativa presidencial exige exceção orçamentária | Enquadramento da matéria e exceção do art. 166 são certificados externamente |
| Art. 68 | `delegationMeetsModeledConditions`, `delegatedReviewConforms` | Matérias vedadas, resolução com conteúdo e termos, revisão em votação única sem emendas | Não representa edição, assinatura, publicação ou controle judicial da lei delegada |

`amendmentPasses` reúne as condições modeladas de admissibilidade e votação.
Seu nome não declara validade constitucional integral nem promulgação. É
possível satisfazer o modelo e faltar requisito fora deste recorte.

As estruturas de votação impedem mais presenças que membros e exigem
`favoráveis + contrários + abstenções = presentes`. Provas de desigualdades
usam aritmética natural sem divisão truncada, evitando erros de arredondamento.

`TestCases/Constitution.lean` contém cenários positivos e negativos nos limites,
inclusive aprovação conjunta fictícia que falha no quórum separado do Senado.
As provas usam `decide` e táticas que produzem termos conferidos pelo kernel.

Todos os demais artigos estão, por enquanto, representados como texto. Não
se deve contar a importação literal como formalização semântica.

O protocolo de projetos em `BillProcedure.lean` recebe uma Casa iniciadora e
contagens de membros; não decide a legitimidade da iniciativa. O invariante é
provado por indução sobre passos, para qualquer comprimento de histórico.
As fases intermediárias registram a versão aprovada em cada Casa; a emenda
da revisora mantém a aprovação anterior da iniciadora associada à versão
antiga até um novo aceite. Os eventos de sanção expressa e rejeição representam
atos certificados externamente. `promulgated` não significa publicação ou
início de vigência.

`LawInitiative.lean` mantém a reserva de matéria tributária da alínea b do
art. 61 § 1º no âmbito da administração dos Territórios. O caso `other` não
significa iniciativa livre: apenas não aciona a reserva desse parágrafo.
`IntroducedBillHistory` combina requisitos de iniciativa modelados com a prova
de tramitação; a combinação continua sujeita às limitações dos dois módulos.

Os módulos de MPs descrevem o regime posterior à EC 32/2001; as MPs anteriores
mantidas pelo art. 2º da emenda têm regime próprio ainda não modelado. A
[Resolução 1/2002-CN](../sources/support/rcn-1-2002-05-08.md), art. 18, é referência
complementar para a suspensão de prazos no recesso e foi preservada no mesmo
commit de `ctresb/leis` usado para a Constituição, com manifesto próprio.

O alcance do sobrestamento não é tratado como proibição de votar qualquer
espécie normativa. A decisão do [STF no MS 27.931](https://noticias.stf.jus.br/postsnoticias/stf-decide-que-trancamento-de-pauta-da-camara-por-mps-nao-alcanca-todos-os-projetos-e-propostas/)
é referência para a necessidade de classificar o item da pauta; a decisão
completa e sua interpretação ainda não estão formalizadas neste projeto.

Em direitos políticos, a idade é informada na data jurídica pertinente a cada
regra. O modelo não confunde voto com inscrição antecipada: o [cadastro do
TSE](https://www.tse.jus.br/eleicoes/historia/processo-eleitoral-brasileiro/cadastro-de-eleitores)
admite pedido de título aos quinze anos, voto a partir de dezesseis e registra
facultatividade a partir dos setenta anos completos. A inscrição regular e
demais requisitos para votar em uma eleição específica continuam externos.

`portuguesePoliticalParityCertified` representa a igualdade de direitos políticos
já reconhecida, sem conceder nacionalidade brasileira. A exceção ao tratamento
do estrangeiro é também identificada nas [orientações da Justiça Eleitoral](https://www.tre-rj.jus.br/servicos-eleitorais/perguntas-frequentes/direito-obrigatoriedade-do-voto).
O campo de requisito de filiação partidária é certificado conforme a regra ou
exceção aplicável; não afirma que militares em atividade possam filiar-se.

Os recortes de elegibilidade, reeleição, renúncia e parentesco são condições
necessárias separadas. O projeto ainda não os reúne em uma decisão completa de
registro de candidatura, nem formaliza todas as causas de inelegibilidade da
legislação complementar. O parâmetro de ausência de outros impedimentos deve
ser juridicamente comprovado; não é calculado pelo modelo.

## Transição da cláusula de desempenho partidário

O texto definitivo do art. 17 § 3º deve ser lido com o art. 3º da
[EC 97/2017 preservada na fonte](../sources/support/emc-97-2017-10-04.md).
O ciclo selecionado é o da eleição para a Câmara dos Deputados que determina
o acesso na legislatura seguinte. Os regimes anteriores a 2018 ainda não estão
modelados. As cotas das ECs 117/2022 e 133/2024 também estão preservadas como
fontes complementares identificadas por blob e SHA-256.

| Eleição de referência | Votos válidos nacionais | Votos por UF qualificada | Deputados eleitos pela via alternativa | Dispersão em cada via |
| --- | ---: | ---: | ---: | --- |
| 2018 | 1,5% | 1% | 9 | Pelo menos 1/3 das UF |
| 2022 | 2% | 1% | 11 | Pelo menos 1/3 das UF |
| 2026 | 2,5% | 1,5% | 13 | Pelo menos 1/3 das UF |
| 2030 e seguintes | 3% | 2% | 15 | Pelo menos 1/3 das UF |

Os percentuais usam multiplicação inteira em milésimos, com denominadores
positivos e limites físicos de votos e cadeiras. Identificadores finitos e
provas de não duplicação impedem contar a mesma UF várias vezes. As UF da
via de cadeiras têm, cada uma, pelo menos um eleito; o número de UF não pode
superar o total de deputados informado.

## Cotas de programas, campanhas e propaganda

`PartyResourceQuotas.lean` verifica condições aritméticas do regime atual das
[ECs 117/2022](../sources/support/emc-117-2022-04-05.md) e
[133/2024](../sources/support/emc-133-2024-08-22.md). Cada base monetária usa uma
partição disjunta entre mulheres pretas/pardas, demais mulheres, demais pessoas
pretas/pardas, outros gastos e valor não alocado. A soma coincide com a base
certificada. A classificação da candidatura não é inferida pelo programa.

O piso de 30% é controlado separadamente do percentual proporcional de
candidatas: uma proporção de 40% exige alocação de pelo menos 40%, além do piso.
FEFC, parcela de campanha do fundo partidário e propaganda são verificados
individualmente, com a base de candidaturas pertinente certificada em cada caso.
O [TSE, Resolução 23.607/2019 compilada](https://www.tse.jus.br/legislacao/compilada/res/2019/resolucao-no-23-607-de-17-de-dezembro-de-2019?texto=compilado),
disciplina essas proporções e o piso para candidaturas negras; sua regulamentação
integral ainda não está formalizada. O § 9º não é usado para criar piso racial
de tempo de rádio e televisão.

A interseção pode atender simultaneamente aos dois pisos financeiros: destinar
30 de uma base de 100 a mulheres pretas/pardas não gasta 60. O modelo prova essa
possibilidade aritmética sem certificar o enquadramento jurídico de despesas.
O piso de 5% para programas de participação política usa sua própria base de
fundo partidário, sem ser confundido com a parcela destinada às campanhas.
Regras de eficácia e compensações de exercícios anteriores das emendas seguem
pendentes; o módulo não retroage esses critérios a eleições passadas.

## Duração normal, repouso e EC 141/2026

A [captura HTML da EC 141](../sources/support/emc141.htm) é a mesma preservada
por `ctresb/leis`, com blob, SHA-256 e codificação original conferidos. O patamar
anterior de 44 h corresponde à redação anterior do art. 7º XIII, consultável no
[snapshot histórico da fonte](https://github.com/ctresb/leis/blob/c9f21b4ab11aa0d7ca6fe861d75028e94219c2d6/fonte/constituicao.htm).

| Marco certificado | Regra geral de horas normais semanais | Repouso |
| --- | --- | --- |
| Antes de dois meses da publicação | Patamar anterior de 44 h | Regime anterior certificado |
| Dois meses da publicação | 42 h | Novo XV: dois dias, ou exceção coletiva qualificada do § 2º |
| Um ano após o primeiro prazo | 40 h | Mantém novo regime de repouso |

Os instantes dos testes são índices abstratos; `60` não significa que dois
meses tenham sessenta dias. O calendário civil fornece os marcos. A emenda
não implica redução proporcional de jornada que já era de quarenta horas ou
menos. Os limites aqui são de trabalho **normal**, sem somar horas extras.

O art. 8º exige diploma superior e remuneração de pelo menos 2,5 vezes o teto
do RGPS, com ressalvas de emprego público e adoção das regras pelo empregador
ou instrumento coletivo. A exclusão é um resultado próprio, não uma afirmação
de validade de qualquer escala; o repouso continua sendo verificado à parte.
O art. 9º adia a redução nos contratos públicos abrangidos até o aditamento
ou o prazo de um ano. Um aditamento anterior ao primeiro marco não antecipa a
vigência geral; o adiamento não vira dispensa automática do novo repouso.

A média mensal de repouso, a garantia de repouso no período máximo de uma
semana de trabalho e a validade do instrumento coletivo são certificações
separadas. Não se troca mês civil por quatro semanas. As durações diárias gerais
e de turnos têm recortes no módulo individual; a validação dos arranjos coletivos
e da flexibilização transitória do art. 7º da emenda permanece pendente. O teste
de proteção remuneratória é aplicado ao salário e ao piso; a classificação e
proteção de todos os componentes remuneratórios ainda não estão esgotadas.

Os valores de horas extras e férias comparam bases equivalentes informadas pelo
usuário do modelo. O adicional de 50% usa `2 × extraordinário ≥ 3 × normal`;
o terço de férias usa `3 × férias ≥ 4 × salário normal`. Não se arredonda para
baixo uma fração da unidade monetária mínima. Os índices constitucionais do
§ 1º do art. 7º são listados em dois grupos: extensão direta e extensão sob
condições legais. Uma condição não certificada não significa que a legislação
vigente a tenha deixado de satisfazer; o projeto ainda não formalizou toda essa
regulamentação.

## Direitos sociais e coletivos do trabalho

`SocialCollectiveRights.lean` distingue reconhecimento do catálogo do art. 6º,
âmbito pessoal da renda básica e implementação do programa. Uma regra fiscal
não é transformada em exclusão automática do âmbito pessoal. O modelo não
determina benefício, montante ou acesso concreto a programa de transferência.

A proteção sindical usa eventos ordenados e o marco certificado de um ano após
o fim do mandato. Inclui a fase desde o registro da candidatura, quando o
resultado ainda não havia ocorrido, e a eleição como suplente. A ausência desse
impedimento específico não autoriza dispensa por qualquer outro fundamento;
a falta grave precisa ser juridicamente estabelecida, sem presunção a partir
de uma alegação do empregador.

O campo de autorização pública não é requisito do recorte de greve do art. 9º.
Isso não certifica a validade integral da paralisação: lei de greve, aviso,
enquadramento essencial e demais requisitos processuais continuam pendentes.
Os recortes aqui não são aplicados automaticamente ao regime de servidores.

No art. 11, o limite é **mais de** duzentos empregados, não duzentos ou mais.
Abaixo desse patamar, o predicado não afasta garantias de outras fontes. A
representação eleita não é modelada como substituta do sindicato em negociação
coletiva. Também permanecem pendentes a prescrição do art. 7º XXIX, o regime
de contribuição do art. 8º IV e as condições legais das categorias do seu
parágrafo único, entre outros recortes dos direitos trabalhistas.

## Fontes complementares das garantias individuais

O manifesto complementar preserva as Súmulas
[629](../sources/support/sumula-629.md),
[630](../sources/support/sumula-630.md) e
[Vinculante 25](../sources/support/sumula-vinculante-25.md) da mesma revisão
de `ctresb/leis`. Os dois primeiros enunciados distinguem o mandado de segurança
coletivo da representação associativa geral. O terceiro afasta prisão civil de
depositário infiel, qualquer que seja a modalidade de depósito, conforme
[referência oficial do STF](https://jurisprudencia.stf.jus.br/pages/search/seq-sumula774/false).
O registro reproduzido do CNJ contém metadados históricos que não usamos como
datas de aprovação ou vigência da súmula: a rastreabilidade dos bytes da fonte
não certifica a correção de todos os seus metadados. A inclusão destes arquivos
não aumenta, por si só, a cobertura semântica.

## Remédios constitucionais

`ConstitutionalRemedies.lean` verifica recortes do art. 5º XXI, LXVIII–LXXIV,
LXXVI e LXXVII. Habeas corpus admite ameaça ou coação já existente à locomoção,
por ilegalidade ou abuso. Habeas data trata informações do próprio impetrante
em registros governamentais ou de caráter público. A preferência por via
sigilosa alternativa é verificada na retificação, sem restringir a consulta.
O mandado de segurança exige direito líquido e certo certificado e exclui
matéria juridicamente amparada por HC ou HD; uma falha processual em outra ação
não muda automaticamente essa classificação.

No mandado coletivo, representação partidária em uma das Casas atende ao
recorte parlamentar. O funcionamento de pelo menos um ano é aplicado à
associação; a qualificação jurídica das organizações e a pertinência da demanda
são certificadas. A autorização individual e a abrangência de toda a categoria
não são exigidas no modelo, conforme Súmulas 629/630 e
[aplicação pelo STF](https://portal.stf.jus.br/jurisprudencia/sumariosumulas.asp?base=30&sumula=2826).
A representação associativa geral do XXI tem predicado próprio que exige
autorização expressa certificada. O modelo não deduz pertinência temática
partidária da mera presença parlamentar.

A injunção exige nexo entre a falta de regulamentação e a inviabilidade do
exercício protegido. A ação popular exige cidadania, pedido de anulação e
lesividade juridicamente certificados. Má-fé comprovada afasta a isenção
específica de custas e sucumbência, sem ser confundida com ilegitimidade.

A gratuidade de HC/HD independe de insuficiência de recursos; a assistência
jurídica integral do LXXIV verifica comprovação separadamente. Registro de
nascimento, certidão de óbito e atos de cidadania têm garantias constitucionais
próprias. O resultado negativo do predicado de isenção significa apenas que
esta garantia específica não foi estabelecida: não é uma ordem de cobrança,
nem afasta gratuidades legais mais amplas.

Permanecem pendentes prazos, competência, resistência administrativa no HD,
liminares, demais requisitos das leis de regência e a definição integral dos
fatos jurídicos certificados. Estes predicados não decidem processos reais.

## Prisão e garantias da pessoa presa

`CustodyGuarantees.lean` separa os incisos XLIX–L, LXI–LXVII e LXXV. Ordem
judicial escrita, fundamentada e competente, flagrante certificado e hipóteses
militares definidas em lei são rotas distintas do LXI. A rota judicial, por si
só, não satisfaz os deveres de comunicação: prisão **e** localização devem ser
comunicadas imediatamente ao juiz e à família ou à pessoa indicada.

Informação sobre os direitos, incluindo silêncio, assistência familiar e de
advogado, identificação de responsáveis e integridade física e moral têm
verificações separadas. O recorte da amamentação exige condições para permanecer
com o filho no período protegido. Assistência assegurada não significa impor
contato familiar à pessoa presa. Formas de atendimento, recusa válida e
exceções legais não são inferidas destes campos.

A ilegalidade e o preenchimento das condições legais da liberdade provisória
são certificados externamente. Quando presentes, exigem respectivamente
relaxamento judicial imediato e ausência de ingresso ou manutenção na prisão.
A etiqueta de crime afiançável não substitui essa avaliação. A ausência de um
gatilho nestes predicados não certifica que a prisão seja lícita.

Para dívida civil, há uma função explicitamente **textual** do LXVII e outra
que a combina com a [SV 25](../sources/support/sumula-vinculante-25.md).
A primeira não deve ser usada como autorização. O modelo combinado prova que
somente inadimplemento alimentício voluntário e inescusável supera a vedação
material aqui tratada; depósito infiel é sempre excluído. Isso ainda não
certifica parcelas exigíveis, procedimento e demais requisitos de prisão por
alimentos. Prisão penal por fato distinto não é classificada como prisão civil
por dívida. A interpretação está documentada pelo
[STF](https://portal.stf.jus.br/jurisprudencia/sumariosumulas.asp?base=26&sumula=1268).

Os fundamentos de indenização do LXXV distinguem condenação por erro judiciário
de permanência além do tempo fixado na sentença. O excesso é certificado,
sem equiparar automaticamente toda absolvição após prisão provisória a esses
fundamentos. Valores, prova da responsabilidade, execução penal, audiência de
custódia, regimes militares e demais garantias permanecem pendentes. O recorte
de HC do outro módulo também não esgota as limitações específicas militares.

## Garantias processuais e extradição

`ProceduralGuarantees.lean` contém requisitos dos incisos XXXV, XXXVII, LI–LX
e LXXVIII. A extradição de brasileiro nato é excluída mesmo no caso de tráfico.
Para naturalizado, o modelo exige crime comum anterior à naturalização ou
envolvimento comprovado em tráfico na forma da lei; para estrangeiro, bloqueia
crime político ou de opinião. Superar essas barreiras específicas não autoriza
extradição: tratados, demais vedações, temporalidade da nacionalidade, dupla
tipicidade, procedimento e prova continuam pendentes. Não são regras de entrega
ao Tribunal Penal Internacional, deportação ou expulsão.

Competência é exigida tanto para processar como para sentenciar. Devido
processo é exigido nas privações de bens e de liberdade. Contraditório e ampla
defesa com meios e recursos abrangem litigantes judiciais e administrativos
e acusados em geral. O módulo consome avaliações jurídicas certificadas destes
requisitos; não constrói uma noção completa de devido processo a partir de
eventos. Prova obtida ilicitamente não pode ser admitida no recorte do LVI;
a classificação da ilicitude, prova derivada e discussões de exceções ainda
não são resolvidas pelo modelo.

Há uma prova conjunta de que um fundamento de prisão do LXI pode estar presente
sem que se possa tratar a pessoa como culpada antes de condenação penal
transitada em julgado. O trânsito é condição necessária do predicado do LVII,
não uma função que automaticamente atribui culpa. Execução provisória e suas
hipóteses jurisprudenciais específicas não são decididas por esse predicado.

Identificação criminal de pessoa civilmente identificada exige hipótese legal
certificada. A ação privada subsidiária exige falta de promoção da ação pública
no prazo legal, sem equiparar discordância do requerente a omissão. Restrição
à publicidade exige lei e necessidade por intimidade ou interesse social;
alegação genérica de privacidade não é tratada como certificação de necessidade.

Os recortes de acesso à Justiça e vedação de tribunais de exceção dependem da
classificação jurídica das medidas. Requisitos processuais legítimos não são
automaticamente classificados como exclusão de apreciação judicial. Duração
razoável e meios de celeridade são condições cumulativas; o projeto não inventa
um prazo único para todos os processos. Organização do júri, limites completos
à atuação estatal e outras garantias do art. 5º ainda permanecem pendentes.

## Júri, restrições penais e sucessão patrimonial

`CriminalGuarantees.lean` acrescenta recortes dos incisos XXXVIII e XLI–XLVI.
As garantias institucionais do júri são cumulativas: organização legal,
plenitude de defesa, sigilo das votações, soberania e competência material
certificadas. Soberania não é definida como proibição de recursos. Exceções
constitucionais de competência, organização do julgamento e efeitos concretos
do veredicto ainda não são calculados pelo modelo.

O dever de punir discriminação atentatória a direitos fundamentais não é
transformado em tipo penal automaticamente aplicável sem lei anterior.
Para XLII–XLIV, o módulo enumera **restrições expressas** por categoria:

| Categoria certificada | Sem fiança | Imprescritibilidade expressa | Sem graça/anistia expressamente | Previsão de reclusão |
| --- | --- | --- | --- | --- |
| Racismo | Sim | Sim | Não especificado neste inciso | Sim |
| Tortura, tráfico, terrorismo e hediondos legais | Sim | Não especificado neste inciso | Sim | Não especificado neste inciso |
| Grupos armados contra ordem constitucional e Estado Democrático | Sim | Sim | Não especificado neste inciso | Não especificado neste inciso |

Campo não especificado não autoriza benefício nem afasta restrições de outras
fontes. Uma conduta pode receber várias categorias certificadas; o predicado
acumula todas as restrições. Regras legais de tipificação, enquadramento de
condutas, alterações jurisprudenciais e hipóteses particulares, como tráfico
privilegiado, não são inferidas pela enumeração. A classificação precisa refletir
o regime jurídico aplicável, sem presumir que toda referência coloquial a um
crime corresponda a uma dessas categorias.

Há prova de compatibilidade entre inafiançabilidade e liberdade provisória
sem fiança, quando os requisitos legais desta estão certificados, distinção
explicada pelo [STF no HC 104339](https://www.stf.jus.br/arquivo/informativo/documento/informativo665.htm).
Isso não concede liberdade automaticamente nem afasta medidas cautelares
cabíveis. O âmbito de papéis do XLIII inclui mandantes, executores e quem se
omite podendo evitar o crime; não se dispensa comprovação dos demais elementos
de responsabilidade penal.

A pena pessoal exige identidade entre o condenado e seu destinatário. O
orçamento de execução contra sucessores contém apenas reparação e perdimento
qualificados nos termos da lei, sob um teto patrimonial agregado. Os valores
devem representar a mesma base sucessória e unidade de avaliação; a base não
é recalculada independentemente para cada execução. São provados o bloqueio
da soma acima do patrimônio transferido e a impossibilidade de execução positiva
quando nada foi transferido. Partilha, concorrência entre credores, avaliação,
regime de bens e distinções entre perdimento e outras medidas patrimoniais
permanecem externos. O modelo não transmite multa penal como dívida hereditária.

O XLVI verifica disciplina legal e avaliação individual certificada, sem ainda
formalizar a dosimetria, a lista aberta de espécies de pena ou todos os critérios
de individualização. Estes recortes permanecem parciais.

## Tratados de direitos humanos: aprovação qualificada

`HumanRightsTreaties.lean` formaliza um protocolo restrito do art. 5º § 3º.
Cada passo acrescenta uma votação de uma Casa a um texto fixo. O registro
contém o índice do turno, os votos e a versão aprovada. O primeiro registro
da Casa deve ser do primeiro turno e o segundo, do segundo; o mesmo registro
não pode substituir dois turnos. Os denominadores são os membros de cada Casa,
com presença e totais físicos verificados pelo tipo `Ballot`.

Por indução no histórico, são provados o máximo de dois turnos por Casa, a
ordem dos turnos em cada Casa, a identidade textual e o quórum de três quintos
em todos os registros. A aprovação qualificada exige exatamente dois turnos
em cada Casa e matéria de direitos humanos certificada. Maioria conjunta,
votação excedente em outro turno ou aprovação de uma versão diferente não
compensam a insuficiência. A conclusão também implica quórum de presença em
todos os turnos e impede novo passo neste protocolo já completo.

Não é imposta ordem entre as Casas por este recorte do § 3º. A possibilidade
de um histórico começar no Senado nos testes expressa essa ausência no modelo,
não afirma que qualquer rito regimental concreto permita tal início. Iniciativa
de PEC, promulgação por duas Mesas e outras regras específicas do art. 60 não
são incorporadas ao rito por mera semelhança de quórum.

A aprovação qualificada e a incorporação são resultados distintos. O predicado
de equivalência constitucional interna também exige certificação externa de
incorporação. Ele não produz celebração, decreto legislativo, ratificação,
vigência ou promulgação executiva. A distinção entre essas fases é discutida
pelo [STF no RE 349703](https://portal.stf.jus.br/jurisprudencia/obterInteiroTeor.asp?classe=RE&numero=349703).
Não se presume vigência doméstica apenas porque o Congresso aprovou o texto.

Reservas, declarações interpretativas, emendas durante a tramitação, mudanças
de composição das Casas, intervalos regimentais e todo o rito de incorporação
continuam pendentes. A igualdade de String compara versões certificadas; não
resolve se duas redações, idiomas ou reservas são juridicamente equivalentes.
Os §§ 1º, 2º e 4º do art. 5º ainda não recebem semântica deste módulo.

## Garantias patrimoniais

`PropertyGuarantees.lean` contém recortes do art. 5º XXII–XXVI e XXX–XXXI.
Reconhecimento do direito de propriedade e do dever de função social são
requisitos distintos; não há inferência de perda automática da propriedade
com base em alegação de descumprimento da função social.

A transação de desapropriação representa exclusivamente o regime geral do XXIV
na **transferência de domínio**. A finalidade, o procedimento e o valor justo
são certificados; o registro compara o pagamento monetário com esse valor e
exige evento de pagamento anterior ao de transferência. Valores usam a mesma
unidade e base de avaliação final certificada. O pagamento deve corresponder
a esse valor; excedente não é usado como prova de justiça da avaliação. Índices
temporais são eventos lógicos ordenados, não dias nem simples datas de calendário.

Esse teste não é aplicado à imissão provisória na posse, cuja distinção em
relação à transferência é registrada pelo
[STF](https://www.stf.jus.br/arquivo/informativo/documento/informativo62.htm).
Depósitos judiciais, atualização monetária, precatórios, complementação e
procedimentos de pagamento ainda não são calculados. O resultado negativo
quando o regime geral não foi certificado **não** invalida desapropriação sob
regime constitucional especial. Reformas urbana e agrária e expropriação do
art. 243 exigem modelos próprios ainda pendentes.

A requisição do XXV é tratada como uso de propriedade particular por autoridade
competente em perigo público iminente. A garantia de indenização ulterior
depende de dano certificado; não é convertida em exigência de pagamento prévio
para o fundamento de uso. Prazo, valor e liquidação da indenização permanecem
externos. Reconhecer esse fundamento não decide todos os limites da intervenção.

A proteção do XXVI usa classificação legal de pequena propriedade rural,
trabalho familiar e dívida da atividade produtiva, sem requisito adicional de
residência no imóvel, conforme também registra o
[STJ](https://scon.stj.jus.br/SCON/GetInteiroTeorDoAcordao?dt_publicacao=21%2F12%2F2023&num_registro=202300789458).
O campo de tamanho já deve considerar as regras legais e jurisprudenciais de
enquadramento; não se calcula apenas uma matrícula isolada por conveniência.
A ausência de um requisito do recorte constitucional não autoriza penhora nem
afasta proteção mais ampla do CPC ou de outras fontes. Financiamento do
desenvolvimento, ônus da prova, hipoteca e execução extrajudicial ainda não
recebem semântica aqui.

A garantia institucional de herança não fixa quinhões. Para o XXXI, são
certificados falecimento de estrangeiro, localização dos bens no Brasil e
beneficiário brasileiro que seja cônjuge ou filho. A comparação de favorabilidade
é jurídica e externa, com um resultado explícito de avaliação pendente.
Dentro desse âmbito, a lei pessoal estritamente mais favorável prevalece sobre
o padrão brasileiro. Ausência de avaliação não comprova escolha de lei alguma,
nem é tratada como desfavorabilidade. Regras completas de sucessão, escolha de
lei fora desse âmbito e comparação de direitos concorrentes seguem pendentes.

## Liberdades individuais e associativas

`FundamentalFreedoms.lean` acrescenta recortes dos incisos II–III, VI–IX,
XIII, XV, XVII–XVIII e XX do art. 5º. O fundamento legal da obrigação de fazer
ou não fazer é certificado; não se exige que toda ordem esteja literalmente
escrita em lei formal, nem se certifica qualquer regulamento como válido.
Tortura, tratamento desumano e degradante são três vedações cumulativas.

Consciência, crença, culto e proteção legal de locais e liturgias têm garantias
separadas. Assistência religiosa em internação coletiva civil ou militar é
prestação assegurada, não prática imposta ao internado. Limites legítimos de
atos concretos e condições de prestação são externos. A exceção do VIII exige
todos os seus elementos: invocar crença ou convicção para evitar obrigação
legal geral e recusar alternativa fixada em lei. A recusa da obrigação original
não é confundida com a recusa da alternativa. Passar por esse recorte não
estabelece automaticamente uma sanção, suspensão de direitos políticos ou
perda de direitos; procedimento, proporcionalidade e demais fundamentos ainda
exigem avaliação. Acomodação de concursos e deveres funcionais permanece
pendente, incluindo sua jurisprudência específica.

O IX verifica independência de censura e licença prévia de expressão nas quatro
atividades mencionadas, sem excluir responsabilidade posterior nem classificar
toda regulação como censura. No XIII, as qualificações aplicáveis devem ser
juridicamente válidas e satisfeitas; sua constitucionalidade não decorre da
mera edição de lei. O XV modela o âmbito de paz e os requisitos legais para
entrada, permanência e saída com bens. Resultado fora desse âmbito não declara
inexistência de liberdade de locomoção por outras garantias.

No XVII, a finalidade lícita não salva caráter paramilitar. No XVIII, criação
sem autorização estatal e forma legal da cooperativa são requisitos distintos.
Interferência estatal vedada é classificada externamente, sem abranger
automaticamente fiscalização legítima ou as decisões judiciais do XIX.
O XX impede tanto associação forçada quanto permanência compulsória, mesmo
depois de ingresso voluntário. Registros, personalidade jurídica, contribuições
e outras condições legais das organizações ainda não são decididos aqui.

## Informação, expressão e privacidade

`InformationPrivacy.lean` acrescenta recortes dos incisos IV–V, X, XII, XIV,
XXXIII–XXXIV e LXXIX. O anonimato vedado no IV é classificado juridicamente;
pseudônimo, denúncia anônima e confidencialidade da fonte não são equiparados
automaticamente a essa vedação. Uma prova mostra a compatibilidade entre
expressão identificada e sigilo da fonte necessário ao exercício profissional.
As condições legais de revelação e os limites de cada espécie de manifestação
permanecem externos.

Resposta proporcional e indenização devida são garantias cumulativas. O modelo
não converte todo agravo em obrigação de indenizar sem qualificação jurídica.
A proteção do X inclui intimidade, vida privada, honra, imagem e reconhecimento
do direito à reparação por dano material ou moral decorrente. Colisões de
direitos, prova do dano, presunções e quantificação não são decididas aqui.

O regime de interceptação exige ordem judicial, competência, finalidade penal,
hipóteses e forma legais certificadas. O enquadramento abrange fluxos de
informática e telemática quando juridicamente aplicável, conforme art. 1º da
[Lei 9.296 preservada](../sources/support/lei-9296-1996-07-24.md), da mesma
revisão da fonte. Não se afirma que só telefonia de voz possa ser interceptada.
Busca de dados armazenados, acesso cadastral, gravação por interlocutor,
captação ambiental, outros sigilos e regimes de defesa ou sítio precisam de
avaliação própria. Falhar por estar fora deste regime não é decisão de ilicitude
global. A lei integral e sua jurisprudência ainda não estão formalizadas:
prazo, renovações, necessidade, requerimentos e demais condições continuam
incluídos nas certificações ou pendentes. O teste não usa a mera existência
de ordem judicial como autorização para qualquer acesso.

O XXXIII distingue interesse particular, coletivo e geral. O dever de resposta
confirmado exige custódia pública, ausência do sigilo indispensável à segurança
da sociedade e do Estado e observância dos demais limites constitucionais,
incluindo privacidade. Estes não são dispensados por interesse coletivo.
A contagem legal fornece um prazo certificado; a resposta prestada deve estar
entre o recebimento e esse marco. O modelo não declara mora antes de vencimento,
não cria prazo genérico nem calcula as prorrogações da LAI. Sanções por atraso,
classificação/desclassificação de sigilo e recursos administrativos ficam
pendentes. A falta de confirmação deste dever não autoriza recusa arbitrária.

O XXXIV tem dois fundamentos próprios de independência de taxas: petição aos
Poderes Públicos nas finalidades constitucionais e certidão pública para defesa
de direitos ou esclarecimento pessoal. Não se exige pobreza nessas definições.
O resultado negativo não determina cobrança por outras fontes. O LXXIX exige
garantia de proteção de dados pessoais digitais e não digitais na forma da lei;
não é uma formalização integral da LGPD, de suas bases legais ou exceções.

## Direitos autorais, propriedade industrial e consumidor

`CreativeEconomicRights.lean` acrescenta recortes dos incisos XXVII–XXIX e
XXXII. As garantias autorais verificam utilização, publicação e reprodução
exclusivas e transmissibilidade aos herdeiros no termo legal. A janela
sucessória recebe titularidade dos direitos patrimoniais e período legal
certificados; não fixa setenta anos ou outro prazo a partir da Constituição.
O início pertence à janela e o marco final representa o primeiro instante fora
dela. Autoria, cessão, coautoria, direitos morais, exceções de uso, contagem
civil e particularidades de obras permanecem externos. Falhar nessa janela
não declara extinção de toda proteção autoral.

Participação individual em obra coletiva, imagem e voz têm proteções distintas
sob a lei. O contexto esportivo não dispensa nenhuma delas e não é tratado
como licença de reprodução. Fiscalização do aproveitamento econômico abrange
criador, intérprete e respectivas representações sindicais e associativas,
com titularidade e pertinência certificadas. Isso não autoriza exploração da
obra ou representa qualquer sindicato como titular de toda criação.

A política industrial verifica separadamente inventos, criações, marcas,
nomes empresariais e demais signos distintivos. Interesse social e objetivos
de desenvolvimento tecnológico e econômico são compromissos certificados,
sem afirmar resultados já alcançados. A exigência de privilégio temporário
de invento não é aplicada como se todas as marcas tivessem o mesmo prazo.

O registro de privilégio de invento modela concessão qualificada com duração
positiva e termo legal certificados. `expiresAt = none` significa pretensão
ilimitada, não desconhecimento do prazo. É provado que satisfazer o recorte
temporário exige um término finito posterior ao início. Datas são índices
abstratos; prazo legal específico, depósito, concessão, exceções, nulidade,
caducidade e licenciamento compulsório ainda não são calculados. Estes
predicados não concedem patente nem decidem sua validade integral.

O XXXII exige promoção estatal da defesa do consumidor sob forma legal
certificada. A mera previsão de forma legal não comprova atuação do Estado.
Relação de consumo, vulnerabilidade, deveres de fornecedores, sanções e
procedimentos do CDC ainda não recebem semântica deste módulo.

## Segurança jurídica e separação de estabelecimentos penais

`LegalCertaintyCustody.lean` acrescenta recortes dos incisos XXXVI e XLVIII.
Direito adquirido, ato jurídico perfeito e coisa julgada são categorias próprias.
A constituição da posição, a proteção contra a lei nova e a existência de
prejuízo são certificadas juridicamente; não são deduzidas da mera pretensão
de uma parte. A preservação de um direito não compensa prejuízo a outra posição
protegida. Expectativa, coisa julgada rescindida ou controvérsia sobre direito
adquirido não são automaticamente classificadas como posições protegidas.
Regras de transição, determinação temporal, ações rescisórias e demais limites
continuam pendentes. A falta de proteção confirmada pelo predicado não decide
a validade global de uma aplicação legislativa.

O cadastro de alocações penais recebe grupos de separação por natureza do
delito, idade e sexo e identificadores de estabelecimentos juridicamente
qualificados. Uma idade diferente não implica, por si só, grupo diferente.
O certificado deve refletir as exigências constitucionais e legais pertinentes;
não se podem escolher grupos iguais apenas para obter aprovação do verificador.
O identificador de estabelecimento também não é simples endereço de prédio.

A avaliação verifica todos os pares de alocações. São provadas a preservação
da conformidade ao remover alocações e a condição exata para acrescentar uma:
classificação certificada, conformidade anterior e separação de todos os grupos
incompatíveis. Pessoas do mesmo grupo podem ser alocadas em unidades diferentes.
As provas não classificam pessoas, nem decidem identidade de gênero, adequação
de instalações, lotação, regime de cumprimento ou todas as normas da execução
penal. Esses enquadramentos e a jurisprudência específica permanecem externos.

## Estrutura geral dos direitos fundamentais

`RightsFramework.lean` acrescenta recortes do caput, I e §§ 1º, 2º e 4º do
art. 5º. O catálogo do caput contém vida, liberdade, igualdade, segurança e
propriedade; a garantia institucional exige proteção de cada item, igualdade
perante a lei e ausência de discriminação constitucionalmente injustificada.
A completude da enumeração é uma prova de dados; o enquadramento jurídico e
a concretização integral de cada direito continuam externos.

O âmbito pessoal inclui brasileiros, estrangeiros residentes e outras
hipóteses de proteção fundamental certificadas. Não se usa a ausência de
residência para excluir todo direito fundamental de estrangeiros, distinção
reconhecida pelo [STF](https://portal.stf.jus.br/constituicao-supremo/artigo.asp?abrirArtigo=5&abrirBase=CF).
Falta de certificação desse âmbito não prova inexistência de direitos. O I
controla distinções de direitos e de obrigações entre homens e mulheres com
justificações constitucionais certificadas separadamente, sem exigir tratamento
idêntico em qualquer situação nem declarar válida uma distinção por constar
em lei. O modelo não classifica identidade de gênero ou esgota a igualdade
material, as ações afirmativas e os direitos de outras pessoas.

No § 1º, aplicação imediata não é definida como concretização automática de
todos os efeitos sem regulamentação. As provas preservam a compatibilidade
entre aplicabilidade reconhecida e necessidade de medidas regulatórias, sem
permitir que esta elimine o requisito de aplicabilidade imediata. Eficácia,
omissão e medidas judiciais cabíveis ainda exigem modelos próprios.

O § 2º proíbe excluir um direito qualificado apenas por não estar expresso
no texto. Derivação do regime ou dos princípios é certificada; a fonte de
tratado exige também que o Brasil seja parte. Não se cria hierarquia
constitucional automática para todos os tratados. Ausência de qualificação
por uma fonte não afasta eventual fundamento por outra. O § 3º continua
tratado no protocolo de aprovação qualificada e com incorporação externa.

O § 4º verifica reconhecimento da submissão à jurisdição do TPI cuja criação
teve adesão do Brasil. Há prova de compatibilidade desse reconhecimento com
a vedação de extradição do brasileiro nato: são relações distintas. O modelo
não decide competência do TPI, complementaridade, admissibilidade, entrega,
imunidades ou execução de ordens em um caso concreto. Nenhum destes recortes
declara o art. 5º semanticamente completo.

## Idioma, símbolos e organização federativa

`FederativeOrganization.lean` acrescenta recortes dos arts. 13, 18 e 19.
A oficialidade do português não é transformada em proibição de uso lícito de
outras línguas. A enumeração de bandeira, hino, armas e selo é prova de dados,
sem verificar seus desenhos, usos, descrição ou regulamentação. A autorização
de símbolos próprios do art. 13 § 2º é distinguida dos símbolos nacionais.

União, Estados, Distrito Federal e Municípios têm autonomia reconhecida no
recorte do art. 18. Território Federal integra a União e não é listado como
ente federativo autônomo; sua transformação em Estado exige o instrumento
constitucional. Os testes não criam ou delimitam entes reais. Brasília é
representada como Capital Federal, sem confundir a cidade com todas as
atribuições do Distrito Federal.

Reorganização estadual exige universo plebiscitário diretamente interessado,
resultado juridicamente suficiente e aprovação congressual por LC federal
certificados. Não basta aprovação de parcela arbitrariamente escolhida da
população. O universo, quóruns, iniciativa e rito completos não são calculados.

No § 4º, o procedimento prospectivo ordinário exige lei estadual dentro da
janela determinada por LC federal, estudos apresentados e publicados na forma
da lei, consulta a todas as populações envolvidas e resultado plebiscitário
suficiente. O modelo prova a ordem divulgação–plebiscito–lei, conforme o
[STF](https://portal.stf.jus.br/constituicao-supremo/artigo.asp?abrirArtigo=18&abrirBase=CF).
Os índices são eventos abstratos, sem equivalência automática a dias. O marco
final da janela é o primeiro instante fora do período; os limites reais e sua
contagem vêm da lei certificada. Não se inventa período permitido nem se
declara inexistente a LC mencionada na edição da fonte. A LC 230/2026, os
demais requisitos infraconstitucionais, situações históricas do ADCT 96 e
convalidações ainda não são formalizados. Falhar no rito prospectivo não decide
automaticamente a validade de um caso histórico. São requisitos da CF, sem
formalização de legislação estadual ou municipal própria.

No art. 19 I, a colaboração de interesse público na forma legal é distinta de
estabelecer culto estatal, subvencionar culto como tal, embaraçar indevidamente
seu funcionamento ou manter dependência/aliança proibida. Repasse para serviço
público não é automaticamente classificado como subvenção religiosa proibida.
A classificação é jurídica e externa; a invocação de interesse público não
elimina as outras vedações. Os incisos II e III verificam a garantia de fé de
documentos públicos e a ausência de distinções/preferências constitucionalmente
proibidas. Isso não presume autenticidade de documento nem classifica toda
política regional ou diferença constitucional legítima como discriminação.
Atos concretos, fé documental, limites da colaboração e jurisprudência
específica ainda dependem de formalização mais detalhada.

## Bens da União

`UnionAssets.lean` acrescenta recortes do art. 20. Cada fundamento usa fatos
jurídicos certificados. Um resultado negativo não estabelece domínio estadual,
municipal ou privado. Fundamentos alternativos referem-se ao **mesmo bem
individualizado**; não se podem reunir certificados de bens diferentes como
se fossem títulos da mesma área. Um novo fundamento não elimina os anteriores.

As terras devolutas exigem essa classificação, indispensabilidade pertinente
e definição legal. A faixa de fronteira, por si só, não transforma terra
privada em devoluta. O limite constitucional de largura usa metros e verifica
apenas o teto de 150 km; localização geodésica, largura legal efetiva, títulos
anteriores, alienações e regularização fundiária continuam externos. A distinção
entre faixa e domínio é tratada pelo
[STJ](https://scon.stj.jus.br/SCON/GetInteiroTeorDoAcordao?dt_publicacao=08%2F10%2F2012&num_registro=200500728650).

Águas têm rotas distintas: domínio territorial da União, dois ou mais Estados
com identificadores sem repetição, fronteira internacional, extensão ao exterior
ou proveniência estrangeira. A identificação dos Estados e o contato com o
corpo d'água são certificados. Terrenos marginais e praias fluviais exigem a
conexão qualificada com águas federais; não se torna toda margem de qualquer
rio federal. Potencial hidráulico e recurso mineral são objetos próprios, sem
transferência automática do domínio do solo ou de toda a água correspondente.

A regra das ilhas costeiras avalia uma parcela. A exceção de sede municipal
mantém avaliação específica de afetação ao serviço público preservadora do
domínio federal, unidade ambiental federal e exclusão de domínio estadual do
art. 26 II. A existência de uma pequena unidade federal não federaliza toda
a ilha. Parcelas oceânicas têm enquadramento constitucional certificado próprio.
Praias marítimas e terrenos de marinha/acrescidos são fundamentos separados;
falhar pela regra costeira não afasta título estabelecido por outra regra,
distinção discutida pelo
[STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/verPronunciamento.asp?pronunciamento=4579946).

Os demais incisos recebem categorias com classificação certificada, inclusive
recursos da plataforma/ZEE, mar territorial, cavidades naturais, sítios
arqueológicos/pré-históricos e terras tradicionalmente indígenas. A enumeração
não demarca áreas, declara título, resolve posse indígena ou determina todas
as regras de exploração. O § 1º admite participação **ou** compensação sob
escopo territorial e legal certificado, sem criar percentual, base de cálculo
ou direito de propriedade para o beneficiário. Leis patrimoniais, marcos
históricos, registros, exploração, royalties e jurisprudência integral seguem
pendentes; não há declaração de completude do art. 20.

## Competência legislativa privativa e autorização específica

`LegislativeCompetence.lean` acrescenta recortes do art. 22 e do art. 32 § 1º.
O vocabulário de matérias aponta para os trinta incisos, distinguindo os dez
ramos do inciso I. Esse índice é prova de dados; não classifica automaticamente
uma lei concreta. Competência comum, concorrente, local e suplementar e os
limites entre normas gerais, procedimentos e direito processual permanecem
fora deste módulo. O enquadramento no art. 22 deve refletir essa análise.

A autorização exige instrumento federal de lei complementar, maioria absoluta
dos membros em cada Casa, eficácia e demais requisitos de formação certificados.
A forma de LC é exigida para **autorizar**, sem transformar todas as leis
federais das matérias do art. 22 em leis complementares. Iniciativa, identidade
do texto, sanção, promulgação e demais condições não são deduzidas apenas dos
dois boletins: integram a certificação de formação ainda não vinculada aqui a
todo o protocolo de tramitação do projeto.

A questão precisa ser materialmente classificada, específica e constar do
escopo fielmente extraído da lei eficaz. Duas questões do mesmo ramo não são
automaticamente intercambiáveis. Identidades de questões são certificadas;
igualdade de String não substitui interpretação de conteúdo ou extensão da
autorização. Há provas de bloqueio por lei ordinária, insuficiência no Senado,
questão não autorizada e transferência genérica de matéria. A especificidade
também é discutida pelo [STF na ADI 4391](https://portal.stf.jus.br/jurisprudencia/obterInteiroTeor.asp?classe=ADI&numero=4391).

Estados e DF podem ser destinatários por essa via; o DF recebe a capacidade
legislativa estadual pelo art. 32 § 1º. Isso não concede autorização por si só.
Municípios não recebem essa autorização estadual, o que não afasta outras
competências constitucionais municipais. A União tem competência originária,
sem depender de uma autorização a si própria. O teste não valida uma lei
estadual ou distrital concreta e não importa sua legislação própria. A LC
103/2000 é exemplo real da via, conforme
[registro oficial](https://legis.senado.leg.br/norma/572858), mas os testes usam
questões hipotéticas e não formalizam integralmente seus requisitos ou alcance.

## Competências materiais da União

`UnionMaterialCompetence.lean` acrescenta recortes do art. 21 XI–XIII, XVI,
XXIII a–d e XXVI. A exploração direta exige operador União certificado;
autorização, concessão e permissão exigem outorga federal eficaz. Um contrato
privado, por si só, não a substitui. Escopo constitucional/geográfico e
condições legais da modalidade são certificados, sem presumir que qualquer
modalidade seja cabível em todo caso. Articulação com os Estados onde se situam
os potenciais energéticos tem verificação própria das condições aplicáveis.
Não se decide competência de transporte local apenas pelo nome do serviço,
nem se deriva competência administrativa da propriedade de um bem.

O XIII distingue Judiciário e MP do DF/Territórios e Defensoria dos Territórios
da Defensoria do DF, conforme redação da EC 69/2012. O resultado negativo para
a DPDF é específico desse inciso; não decide qualquer possível apoio financeiro
federal por outra norma. O XVI preserva efeito indicativo da classificação,
compatível com liberdade de expressão sem censura/licença, distinção registrada
pelo [STF](https://portal.stf.jus.br/Constituicao-Supremo/artigo.asp?abrirArtigo=21&abrirBase=CF).
Regulamentação, idade, divulgação e eventuais obrigações concretas ficam pendentes.

Atividade nuclear no âmbito certificado exige finalidade pacífica e cobertura
de aprovação congressual aplicável. Essa cobertura pode decorrer de aprovação
geral: não se inventa votação parlamentar individual para cada uso médico.
A via de permissão das alíneas b/c distingue comercialização/utilização
agrícolas ou industriais de produção/comercialização/utilização médicas, na
redação da [EC 118/2022](https://planalto.gov.br/ccivil_03/constituicao/emendas/emc/emc118.htm).
Produção agrícola/industrial não passa por essa via específica; isso não decide
todos os demais regimes nucleares. Outorga, radioproteção, atos de órgãos
competentes, condições técnicas e exploração/monopólio do caput ainda exigem
formalização detalhada. A existência de permissão não dispensa finalidade
pacífica nem cobertura congressual aplicável.

O teste de responsabilidade nuclear impede exigir prova de culpa como condição
quando dano e âmbito causal aplicável estão certificados, independentemente
de culpa ter sido demonstrada no caso. Nexo, enquadramento, excludentes legais,
responsáveis, limites e valores não são calculados pelo modelo. O XXVI separa
organização, fiscalização e condições legais da proteção/tratamento de dados.
Competência regulatória, organização administrativa e regime integral da LGPD
continuam pendentes, assim como os demais incisos do art. 21.

## Competência comum, concorrente e superveniência federal

`ConcurrentCompetence.lean` acrescenta recortes dos arts. 23 e 24. O vocabulário
do art. 23 atribui competência material comum aos quatro tipos de ente, sem
exigir execução pessoal de todo ato por todos eles. A competência não desaparece
por falta de marco de cooperação, nem se converte automaticamente na autorização
legislativa do art. 22. Distribuição concreta de atribuições, processos e
responsabilidade por omissões ainda depende de legislação e enquadramento.
O marco de cooperação exige regras por leis complementares aplicáveis e
objetivos de equilíbrio do desenvolvimento e bem-estar; os objetivos não são
afirmações de resultados alcançados.

No art. 24, a via federal exige normas gerais qualificadas; Estados e DF têm
vias próprias de suplementação e de competência plena para peculiaridades,
esta quando inexiste lei federal sobre normas gerais. O modelo não exige
autorização de LC federal do art. 22 para essas vias concorrentes. Municípios
ficam fora da via do caput do art. 24, sem negar suas competências locais e
suplementares por outros dispositivos. Classificação material e caráter geral
ou suplementar são certificados, sem decidir o enquadramento por palavras
isoladas. A distinção entre as vias é discutida pelo
[STF](https://www.stf.jus.br/arquivo/informativo/documento/informativo418.htm).

O caso temporal do § 4º parte de lei regional originalmente válida no âmbito
do § 3º e norma geral federal superveniente qualificada. Cada disposição tem
identidade sem duplicação, eficácia por outros fundamentos e conflito
certificados. O cálculo permite parte conflitante suspensa e parte compatível
eficaz no mesmo texto; são provadas a preservação do texto e da existência
formal pela operação, a ausência de antecipação do efeito federal e a condição
de conflito de toda disposição suspensa. Não há revogação produzida por esse
cálculo. Os marcos são efeitos jurídicos certificados, com início regional
anterior ao efeito federal; não são automaticamente datas de publicação.

O modelo não convalida uma lei originalmente inválida e encaminha casos sem
certificação para outra avaliação. Outras causas de invalidade, revogação,
alterações do texto, normas federais anteriores e restauração de eficácia após
cessação do conflito federal não são resolvidas por este cenário. O cálculo
pressupõe que as certificações continuem pertinentes ao instante avaliado.
Leis regionais próprias não são importadas; os cenários são abstratos.

## Fundamentos materiais da intervenção federal

`FederalInterventionGrounds.lean` acrescenta recortes dos arts. 34 e 35 quanto
à intervenção da União. Os alvos são Estados, DF e Municípios de Território
Federal conforme os fundamentos próprios. Município localizado em Estado não
recebe diretamente essa intervenção federal por esses artigos. O módulo não
formaliza intervenção estadual em Municípios nem importa Constituição Estadual.

O inadimplemento de dívida fundada exige consecutividade e ausência do motivo
qualificado de força maior. O art. 34 V a exige **mais de** dois anos; o art.
35 I exige dois anos. São provadas a diferença no limite exato e a implicação
da duração mais estrita para a menos estrita. Anos completos e resto positivo
depois do aniversário são certificados civilmente; não se usa número fixo de
dias por ano. A exceção de força maior pertence a esse fundamento de dívida,
sem eliminar automaticamente outros fundamentos possíveis.

Invasão, gravidade da ordem pública, coação a Poder, inadimplemento tributário
municipal, recusa de execução e violação de princípio são qualificações jurídicas
externas. A enumeração de princípios do VII não exige violação simultânea de
todos os componentes de um grupo; o certificado identifica a violação pertinente.
Os mínimos de educação/saúde exigem suas bases constitucionais próprias e
não são calculados a partir de qualquer receita informada. Duração financeira,
provas, necessidade/proporcionalidade, conveniência e critérios materiais
detalhados ainda permanecem pendentes.

O fundamento judicial do art. 35 IV, quando aplicável ao recorte territorial,
exige provimento juridicamente qualificado pelo órgão competente. O modelo não
inventa Constituição Estadual para Território nem cria tribunal ou competência
judicial por enumeração. As configurações de Territórios são abstratas; a
organização legal aplicável exige certificação própria. O fundamento material
isolado não constitui decreto nem comprova o procedimento constitucional.

## Decreto e controle da intervenção federal

`FederalInterventionProcedure.lean` acrescenta recortes do art. 36 e do art.
84 X para a União. Solicitação do Legislativo/Executivo deve corresponder ao
Poder coacto ou impedido. Restauração do livre exercício do Judiciário exige
requisição do STF. Execução de ordem/decisão admite STF, STJ ou TSE, com
competência e efetividade da requisição certificadas. Princípios sensíveis e
recusa de executar lei federal exigem representação do PGR provida pelo STF;
mero ajuizamento não basta. O ramo territorial do art. 35 IV depende de
provimento competente juridicamente qualificado, sem criar jurisdição por enumeração.

A emissão deve ser pela Presidência, abrangendo substituto constitucional
regular, com amplitude, prazo e condições de execução especificados. Nomeação
de interventor é condicional ao cabimento certificado. O resultado positivo
verifica apenas estas condições e as de submissão: não estabelece adequação
integral, proporcionalidade, consultas a Conselhos, votação de aprovação,
validade indefinida ou execução lícita de qualquer medida.

O prazo de 24 horas corre da edição do decreto para **submissão** à apreciação,
não para concluir votação parlamentar. Se necessária essa apreciação e o
Congresso não estiver funcionando, há também convocação extraordinária no
mesmo prazo. O tipo de relógio é de horas, sem conversão em dias úteis.

A alternativa limitada do § 3º exige fundamento do art. 34 VI/VII ou do art.
35 IV, suficiência certificada da suspensão para restabelecer a normalidade e
decreto limitado ao ato. Nesse ramo é dispensada a apreciação; fora dele,
o verificador exige submissão. A suficiência também impõe a limitação da medida,
que não é sanada por submetê-la ao Congresso. Essa leitura dos ramos é exposta
na [explicação institucional do STF](https://noticias.stf.jus.br/postsnoticias/lei-sobre-representacao-interventiva-no-stf-esta-em-vigor/).
Não se deduz dispensa de controle de qualquer requisição judicial: o art. 34
IV, por exemplo, tem gatilho judicial próprio e não está listado no § 3º.

O § 4º exige retorno das autoridades afastadas quando cessam os motivos, salvo
impedimento legal certificado. Isso não julga outros fundamentos de afastamento.
Permanecem pendentes o rito integral da representação, a Lei 12.562/2011,
seus quóruns e o relógio legal de quinze dias, distintos das 24 horas do
decreto; também os demais controles políticos/judiciais, juízo de necessidade,
forma de cessação e execução concreta. As certificações não são inferidas de
relatos e os cenários não descrevem uma intervenção real.

## Administração pública, ingresso e concurso

`PublicRecruitment.lean` acrescenta recortes do art. 37 caput, I–V, IX e § 2º.
O catálogo dos cinco princípios é prova de dados; sua observância por ação,
órgão ou entidade é certificada juridicamente. A avaliação inclui administração
direta e indireta, qualquer Poder e ente, sem reduzir publicidade à divulgação
irrestrita de informações protegidas. Não se calcula eficiência administrativa.

O acesso exige requisitos constitucionais e legais, incluindo reservas de
nacionalidade quando aplicáveis; estrangeiros têm condição legal própria.
Na via ordinária, aprovação prévia, forma legal/natureza/complexidade e provas
ou provas e títulos são cumulativos. Seleção apenas por títulos não passa por
essa via. Comissão depende de declaração legal de livre nomeação/exoneração,
atribuições de direção/chefia/assessoramento e reservas de carreira aplicáveis.
Função de confiança exige titular de cargo efetivo. A classificação material
da função, cargos em comissão e proibições jurisprudenciais ainda são externas.

O prazo inicial é qualificado civilmente: até dois anos, com no máximo uma
prorrogação e período igual ao original. Os campos de anos completos e resto
positivo verificam apenas o limite inicial; dois restos positivos não provam
igualdade de duração. Essa igualdade tem certificado próprio. Um concurso
inferior a um ano não ganha automaticamente dois anos adicionais. Calendário,
homologação, publicação, suspensões legais e demais requisitos de prorrogação
permanecem externos; não se convertem anos em 365 dias.

A prioridade do IV exige aprovação, âmbito comparável na mesma carreira e
janela pertinente do edital certificados. Não se equipara abertura de novo
concurso a preterição automática, nem se deduz direito de nomeação de toda
aprovação, distinção tratada pelo
[STF](https://www.stf.jus.br/arquivo/informativo/documento/informativo268.htm).
Vagas, classificação, preterição e jurisprudência integral ficam pendentes.

O IX exige caso legalmente previsto, prazo determinado, necessidade temporária
qualificada e excepcional interesse público. Prazo curto não substitui
temporariedade da necessidade; o enquadramento integral do
[Tema 612 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/verAndamentoProcesso.asp?classeProcesso=RE&incidente=4144344&numeroTema=612)
ainda depende de formalização. O § 2º verifica resposta de nulidade do ato e
tratamento sancionatório da autoridade responsável na forma da lei quando a
violação de II/III está qualificada. Não condena automaticamente alguém nem
decide efeitos trabalhistas, remuneração por trabalho prestado ou todo o
procedimento de responsabilização.

### Acumulação pública e mandato eletivo

`PublicAccumulation.lean` recorta os arts. 37 XVI–XVII e § 10 e 38. A edição
fixada contém a [EC 138/2025](https://www.planalto.gov.br/ccivil_03/constituicao/emendas/emc/emc138.htm):
professor com outro cargo de qualquer natureza. A identificação material como
cargo de professor ou cargo/emprego privativo de profissional de saúde com
profissão regulamentada é certificada. Não basta trabalhar em estabelecimento
de saúde. Os dois vínculos têm identidades distintas; a rota de XVI não aceita
três vínculos. Isso não decide acumulações sob outros dispositivos, situações
transitórias ou o regime específico de magistrados, membros do MP e militares.
As classes abrangem cargos, empregos e funções e empregadores do XVII,
inclusive sociedades controladas direta ou indiretamente pelo poder público.

Compatibilidade de horários recebe certificado concreto, incluindo condições
reais de exercício. Não se cria limite abstrato de sessenta horas semanais,
conforme o [Tema 1081 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=1081).
O teto é conferido individualmente nos dois vínculos constitucionalmente
acumuláveis, conforme os [Temas 377 e 384 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=377).
O cenário de soma superior ao teto individual continua aceito quando cada
vínculo respeita seu limite. Valores usam unidades monetárias inteiras comuns;
base sujeita ao teto, subteto aplicável e sua validade jurídica são certificados.
Não se resolvem composição remuneratória, verbas indenizatórias ou todos os
regimes especiais de teto neste módulo.

O § 10 tem âmbito próprio para proventos dos arts. 40, 42 e 142 recebidos com
remuneração pública. As ressalvas são cargos constitucionalmente acumuláveis,
eletivos ou comissão declarada em lei de livre nomeação/exoneração. O
enquadramento jurídico da exceção deve estar certificado. Benefício do RGPS
não é automaticamente incluído nessa proibição específica; isso não afirma
licitude integral, afasta rompimento do vínculo pelo § 14 ou decide transições.

O art. 38 é aplicado a servidor qualificado da administração direta, autárquica
ou fundacional. Mandatos federal, estadual e distrital exigem afastamento;
o inciso I isolado não é usado para determinar toda a remuneração. Prefeito
tem afastamento e opção remuneratória mesmo com horários compatíveis.
Vereador compatível conserva vantagens do vínculo e remuneração eletiva;
incompatível segue afastamento/opção de prefeito. Tempo do afastamento conta
para efeitos legais, com exclusão de promoção por merecimento. Segurado de
RPPS permanece no regime do ente de origem. Não se formalizam elegibilidade,
licenças pré-eleitorais, contribuições ou toda a legislação funcional.

### Responsabilidade civil pública e regresso

`PublicCivilLiability.lean` recorta o art. 37, § 6º. O enquadramento exige
pessoa jurídica de direito público ou de direito privado prestadora de serviço
público, atuação do agente nessa qualidade, dano a terceiro, nexo juridicamente
suficiente, regime objetivo aplicável e ausência de excludente extintiva,
todos qualificados externamente. A responsabilidade objetiva da entidade não
exige demonstração de dolo/culpa do agente. Isso não transforma todo dano em
responsabilidade, presume nexo ou resolve todos os regimes de omissão, risco
integral, concorrência causal ou atividade jurisdicional.

Usuário e não usuário não são diferenciados como barreira nessa rota, conforme
o [Tema 130 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=130).
A ação inicial qualificada dirige-se à identidade da pessoa jurídica
responsável, não ao agente individual nem a outra entidade, conforme o
[Tema 940 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=940).
A identidade do agente é separada da da entidade. O regresso exige dolo ou
culpa estabelecidos e demais condições legais/adjudicação certificados.
Ausência de dolo/culpa estabelecidos não prova inocência e não impede, por si,
a obrigação objetiva da entidade. Legitimidade, procedimento e pressupostos
integrais das ações ainda não são formalizados.

O histórico indutivo trata de um caso, uma entidade, um agente e valores
inteiros já fixados e exigíveis. Pagamentos parciais somam-se até a condenação;
regressos parciais somam-se até o desembolso da entidade e a parcela do dano
atribuída ao agente. Essas são guardas contábeis explícitas para o principal
indenizatório do caso, não uma formalização integral da execução. A prova por
indução vale para qualquer quantidade de passos e preserva os três limites,
impedindo que pagamentos sucessivos contornem o saldo. Outra prova mostra
que todo histórico com recuperação positiva tem dolo/culpa estabelecidos;
sem isso, o total recuperado do agente permanece zero mesmo quando a entidade
paga a vítima. Juros, correção, despesas, vários responsáveis, recursos,
acordos, prescrição e outras fontes de recuperação ficam pendentes.

### Estabilidade, reintegração e readaptação

`PublicServiceStability.lean` recorta o art. 41 e o art. 37, § 13. A via de
aquisição modelada é a redação pós-EC 19/1998: nomeação por concurso para
cargo efetivo, três anos completos de efetivo exercício juridicamente
computado e avaliação especial satisfeita por comissão instituída para esse
fim. Anos são períodos civis certificados, não múltiplos de 365 dias. Isso
não decide a contagem de afastamentos, estágio probatório integral, situações
anteriores, ADCT 19, estabilidade excepcional ou proteção de empregados.
Resultado e regularidade da avaliação são certificados; avaliação genérica e
mero decurso de três anos não substituem o requisito específico do § 4º.

O classificador de perda imposta de cargo estável distingue sentença
transitada, processo administrativo com ampla defesa e avaliação periódica
na forma de lei complementar com ampla defesa. Todas as rotas exigem causa e
procedimento juridicamente qualificados. Mantém-se uma via separada do
art. 169, cujos requisitos específicos ainda são um certificado externo;
o rol do § 1º não é usado para apagar essa previsão constitucional.
Não se deduz perda automática de qualquer avaliação negativa, nem se
classificam aposentadoria, exoneração voluntária ou todos os regimes especiais.

Invalidada operativamente por sentença a demissão do servidor previamente
estável, a resposta exige reintegração. Não se introduz aqui requisito de
trânsito em julgado que o § 2º não enuncia; eficácia e cumprimento judicial
dependem de qualificação própria. Ocupante atual também estável não bloqueia
a reintegração: recebe recondução ao cargo de origem, aproveitamento em outro
cargo ou disponibilidade com remuneração proporcional, com enquadramento
legal certificado. Não há indenização apenas pelo deslocamento dessa vaga;
isso não afasta reparação por outra causa jurídica. Situação do ocupante não
estável, efeitos financeiros completos e cumprimento processual ficam pendentes.

Extinção ou declaração de desnecessidade do cargo de servidor estável exige,
enquanto pendente adequado aproveitamento, disponibilidade com remuneração
proporcional ao tempo de serviço. Não se equipara extinção a demissão livre.
A readaptação tem requisitos próprios: titularidade efetiva, limitação física
ou mental persistente, compatibilidade das atribuições e responsabilidades,
habilitação e escolaridade de destino. Preserva-se a remuneração do cargo de
origem em comparação monetária qualificada. Não se escolhe cargo de destino,
calcula toda a folha, decide incapacidade previdenciária ou determina o que
ocorre após cessar a limitação.

### Constituição de entidades da administração indireta

`AdministrativeEntities.lean` recorta os incisos XIX–XX do art. 37. O estatuto
federal contém um `IntroducedBillHistory` já modelado, estado promulgado,
eficácia/demais requisitos de formação e extração fiel de efeitos certificados.
Prova-se que a versão da lei administrativa foi aprovada por ambas as Casas;
não se admite trocar o texto ao extrair sua base legislativa. Isso não é prova
automática de constitucionalidade material nem de toda a iniciativa reservada.
Identidades de entidades, efeitos materiais e especificidade são qualificações
externas ligadas a esse texto, não análise semântica automática de português.

O histórico de criação distingue ausência, instituição autorizada e pessoa
constituída. Autarquia, incluindo fundação autárquica juridicamente qualificada,
é criada pela lei específica eficaz. Empresa pública, sociedade de economia
mista e fundação pública de direito privado passam por autorização e posterior
constituição, com atos constitutivos e registros exigíveis certificados. Não
há passo direto de ausência para pessoa privada apenas pela autorização.
Todo histórico iniciado conserva uma lei específica com efeito correspondente
à identidade e à forma da entidade. O estado constituído encerra este protocolo;
alteração, extinção e desestatização exigirão modelos próprios.

A natureza de uma fundação depende de qualificação jurídica, conforme a
[ADI 191 do STF](https://portal.stf.jus.br/jurisprudencia/obterInteiroTeor.asp?classe=ADI&numero=191).
Na constituição da fundação de direito privado, exige-se área coberta por lei
complementar ou legislação pré-constitucional recebida com essa força e
aplicável. Não se exige que toda base tenha sido originalmente editada com
nome de lei complementar: a recepção do DL 200/1967 foi reconhecida na
[ADI 4197, informativo 1085 do STF](https://www.stf.jus.br/arquivo/informativo/documento/informativo1085.htm).
A avaliação da área ocorre no passo de constituição, sem certificar validade
integral de toda lei autorizativa ou enumerar atividades fundacionais.

No XX, a entidade matriz deve estar qualificada no XIX e a operação concreta
coberta pelo escopo legislativo. Autorização para subsidiárias e para participar
de empresa privada são efeitos distintos; criar ou autorizar a matriz não
concede automaticamente ambos. Admite-se autorização geral pertinente à
matriz, conforme a [ADI 1649 do STF](https://noticias.stf.jus.br/postsnoticias/supremo-julga-improcedente-adi-contra-lei-que-permite-petrobras-criar-subsidiarias/),
sem exigir nova lei específica para cada subsidiária. Identidade da matriz,
alcance material e condições societárias permanecem certificados. O modelo
não autoriza genericamente operações fora desse alcance nem decide alienação
de controle, regras concorrenciais ou todo o regime de empresas estatais.

### Contratação pública e condições de concorrência

`PublicProcurement.lean` recorta o art. 37 XXI para obras, serviços, compras
e alienações com âmbito constitucional certificado. A rota é licitação pública
ou exceção efetiva especificada na legislação, com fatos concretos enquadrados
e demais condições legais de contratação direta satisfeitas. O identificador
da base legal não basta para provar a exceção. Não se enumeram todas as
dispensas/inexigibilidades nem se formalizam integralmente as leis 14.133/2021
e 13.303/2016 ou regimes constitucionais especiais de concessão.

As exigências listadas são apenas as técnicas e econômicas; todas têm
indispensabilidade certificada para garantir o cumprimento das obrigações.
Isso não proíbe qualificações jurídicas, fiscais ou trabalhistas legalmente
exigíveis, que ainda não são modeladas. Identidades de requisitos e concorrentes
são únicas, e cada requisito imposto precisa constar do edital representado.
Concorrentes da mesma classe constitucionalmente comparável recebem o mesmo
conjunto de exigências; a ordem dos identificadores não altera essa igualdade.
A prova transporta qualquer exigência de um concorrente para outro comparável,
usando o fechamento do catálogo para impedir requisitos ocultos.

As classes e o tratamento diferenciado precisam de qualificação jurídica
externa, além dos demais requisitos de igualdade de condições. Essa entrada
não permite criar uma classe arbitrária por concorrente para dispensar
isonomia. Reservas e tratamentos legais especiais não são automaticamente
discriminação ilícita. Regras de comparação, indispensabilidade e seu alcance
constitucional exigirão aprofundamento material próprio.

A proposta selecionada registra sua identidade, concorrente e origem/seleção
legal certificados. Na licitação, esse concorrente deve constar dos participantes;
um edital sem participantes não permite adjudicar por essa rota. O contrato
deve referir-se à proposta selecionada, estabelecer obrigações de pagamento e
preservar as condições efetivas da proposta nos termos da lei. Não se equipara
essa preservação à imutabilidade de preço nominal: revisão, reajuste e
reequilíbrio dependem de qualificação legal externa. Critério de julgamento,
habilitação integral, fases regimentais, impugnações e execução ficam pendentes.

### Publicidade, participação e governança administrativa

`AdministrativeGovernance.lean` recorta o art. 37 XVIII, XXII e §§ 1º, 3º,
8º e 16. A publicidade institucional tem âmbito/conteúdo qualificados,
finalidades educativas, informativas ou de orientação social e elementos
identificadores sem promoção pessoal qualificada de autoridade/servidor.
Uma finalidade educativa não neutraliza nome, símbolo, imagem ou slogan
promocional; a qualificação segue a distinção presente na
[jurisprudência do STF](https://noticias.stf.jus.br/postsnoticias/stf-derruba-regras-do-df-sobre-divulgacao-de-atos-de-autoridades-publicas/).
Identificação legítima não é tratada como proibição automática de todo nome.
Não se classifica conteúdo audiovisual automaticamente nem se afasta a
necessidade de observar outras normas constitucionais e eleitorais.

O framework do § 3º exige formas de participação e reclamações reguladas,
serviços de atendimento mantidos, avaliações periódicas externa e interna,
acesso regulado com garantias do art. 5º e representação por exercício
negligente/abusivo. Os fatos de implementação são certificados, sem afirmar
que todo serviço brasileiro cumpre esses deveres. A resposta concreta a pedido
qualificado reutiliza `PublicInformationRequest`: se o dever de divulgação
estiver estabelecido, exige fornecimento dentro do relógio legal já modelado.
Participação não remove privacidade, sigilos ou outros limites constitucionais.
Quando esse dever específico não está estabelecido, o predicado não decide
todo o regime de resposta, fundamentação de negativa ou acesso parcial.
A [Lei 13.460/2017](https://planalto.gov.br/ccivil_03/_ato2015-2018/2017/lei/l13460.htm)
e a LAI ainda dependem de formalização própria; não se fixam prazos ou
periodicidades legais como se fossem números enunciados pela Constituição.

No § 8º, contrato de ampliação de autonomia tem âmbito administrativo e
partes competentes certificados, metas fixadas não vazias e disciplina legal
de duração, controles/critérios de avaliação, direitos/obrigações/responsabilidade
dos dirigentes e remuneração. Metas não substituem controles; contrato não
autoriza livre alteração de salários ou dispensa de outras reservas legais.
Esse é um recorte constitucional; a [Lei 13.934/2019](https://planalto.gov.br/ccivil_03/_ato2019-2022/2019/lei/l13934.htm)
e a execução/inexecução do contrato ainda não são formalizadas. Fixação de
metas não é prova de resultado alcançado.

No § 16, a avaliação qualificada precisa ser realizada e divulgar objeto e
resultados na forma da lei, respeitando salvaguardas constitucionais. A
representação de avaliadores exige uma identidade no modo individual ou
duas ou mais distintas no conjunto: repetir uma identidade não cria cooperação.
Essa condição expressa o modo representado, não um quórum constitucional
autônomo. Avaliação de uma política não prova avaliação de todas as políticas,
sucesso da política ou cumprimento material de todos os seus objetivos.

O XVIII verifica precedência sobre os demais setores administrativos quando
competência/jurisdição e aplicação legal estão qualificadas, sem criar
superioridade genérica sobre outros Poderes. No XXII, exigem-se carreiras
específicas, recursos prioritários, atuação integrada, mecanismos de
compartilhamento de cadastros/informações fiscais na forma da lei ou convênio
e salvaguardas de sigilo. Compartilhamento administrativo não significa
divulgação pública irrestrita, nem prioridade corresponde a percentual fixo
de orçamento. Competência concreta, vínculos funcionais e regimes de acesso
e cooperação continuam certificados externamente.

### Lei remuneratória, revisão e garantias de valor

`PublicRemunerationRules.lean` recorta o art. 37 X e XIII–XV. A via ordinária
de fixação/alteração exige lei específica eficaz, iniciativa privativa aplicável
e demais requisitos constitucionais/orçamentários certificados. Dotação
orçamentária, ato administrativo e aumento judicial por isonomia não suprem
essa via, em consonância com a
[Súmula Vinculante 37](https://portal.stf.jus.br/jurisprudencia/sumariosumulas.asp?base=26&sumula=1961).
Não se aplica esse classificador como proibição de todo instrumento especial
expressamente previsto na Constituição, nem de cumprimento judicial de lei
existente. Formação legislativa completa e titularidade da iniciativa, que
varia conforme o caso, ainda dependem de integração/qualificação própria.

A revisão geral anual tem período, âmbito e lista completa de destinatários
juridicamente certificados. Na lista, identidades são únicas e todos recebem
a mesma data civil e índice, comparado como razão exata de inteiros com
denominadores positivos: 1/10 e 2/20 são o mesmo índice. Datas são identidades
civis certificadas, não contagem artificial de 365 dias. A regra não escolhe
índice inflacionário, garante ganho real, valida revisão zero ou equipara toda
reestruturação setorial à revisão geral. Abrangência e iniciativa não são
deduzidas apenas do nome dado ao projeto.

O [Tema 19 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=19)
é representado em dois aspectos: ausência qualificada de proposta não gera,
por si, indenização; o Executivo deve prestar manifestação fundamentada.
O [Tema 624](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=624)
barra compelir o Executivo a apresentar essa proposta ou fixar judicialmente
o índice. Cumprimento de direito legal existente fica fora dessas barreiras
específicas, sem obter procedência automática de uma ação.

O XIII distingue vinculação/equiparação automática vedada de comparação
argumentativa, com ressalva apenas de exceção constitucional concretamente
qualificada. O XIV usa base elegível de cálculo juridicamente delimitada:
acréscimo anterior positivo não pode ser somado à base para novo acréscimo.
Não se formalizam todas as rubricas, incidências e fórmulas de folha. O XV
compara bases nominais equivalentes; redução exige uma das remissões
constitucionais tipadas e aplicação concreta certificada. A mera indicação do
artigo não basta. Tributos, teto e subsídio não são permissões genéricas para
qualquer corte, e não se confunde irredutibilidade nominal com recomposição
automática do poder aquisitivo.

### Base de incidência e teto remuneratório

`PublicPayCeiling.lean` recorta o art. 37 XI e §§ 9º, 11 e 12. O livro de
rubricas representa uma unidade de incidência completa e juridicamente
qualificada, com identidades únicas e valores inteiros na mesma unidade
monetária/período. Não se soma indiscriminadamente tudo recebido por uma pessoa:
a acumulação constitucional de vínculos conserva o tratamento individual já
modelado em `PublicAccumulation.lean`, e pensões/outros recebimentos precisam
de enquadramento próprio. A base é a soma das rubricas contadas. Provam-se o
limite de cada parcela contada pela base total, o respeito ao teto selecionado
e nacional e a impossibilidade de reduzir a base apenas acrescentando rubricas
não negativas sob o mesmo regime.

O rótulo de vantagem pessoal não exclui parcela. A exclusão indenizatória
requer natureza genuína e condições legais/judiciais satisfeitas. Na transição
do [art. 3º da EC 135/2024](../sources/support/emc-135-2024-12-20.md),
exige-se previsão na legislação aplicável. No regime da lei nacional, exige-se
cobertura expressa por lei ordinária aprovada pelo Congresso, de caráter
nacional para todos os Poderes e órgãos constitucionalmente autônomos. A
classificação temporal/legislativa é certificada: o modelo não presume se essa
lei já foi editada em uma data concreta. Novas decisões ou restrições de
pagamento também integram a qualificação externa; natureza indenizatória não
é inferida do nome da rubrica. Passar pelo teto não autoriza o pagamento nem
prova sua legalidade integral.

As rotas de referência são teto do STF, prefeito, governador, deputado,
subsídio do TJ com limite de 90,25% e opção do § 12. Cada rota exige
enquadramento do destinatário e precedentes certificados; limites subnacionais
não podem superar o nacional. O percentual usa multiplicação inteira exata
(`10000 × limite ≤ 9025 × subsídio STF`), sem arredondamento flutuante.
Não se atribui automaticamente o subteto a todo magistrado estadual, à vista
das [ADIs 3854 e 4014](https://portal.stf.jus.br/noticias/verNoticiaDetalhe.asp?idConteudo=456773&ori=1),
nem o limite do prefeito a todo procurador municipal, considerando o
[Tema 510](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=510).
A seleção concreta desses enquadramentos ainda não é um classificador
automático. A opção do § 12 exige emenda constitucional estadual/à Lei
Orgânica do DF e exclui deputados estaduais/distritais e vereadores.

O § 9º é verificado separadamente: recursos públicos para pessoal ou custeio
geral estabelecem a condição específica de incidência nas estatais abrangidas,
com origem e finalidade qualificadas. Apoio de outra finalidade, sozinho,
não prova essa condição; isso não declara a entidade livre de todo teto ou
regime jurídico. Não se fixa o valor atual dos subsídios, resolvem todas as
parcelas ou executam automaticamente cortes/restituições de folha.

### Critérios e garantias de pessoal do art. 39

`PublicServicePersonnel.lean` recorta §§ 1º–4º, 6º e 9º do art. 39. A
fixação dos padrões considera natureza/responsabilidade/complexidade,
requisitos de investidura e peculiaridades, com avaliação material certificada.
Escolas de governo são obrigação expressa de União, Estados e DF no § 2º;
isso não impede escolas municipais nem decide suas obrigações por outras
fontes. Participação em cursos é um requisito de promoção no caso coberto,
sem dispensar os demais requisitos aplicáveis. Convênio/contrato entre entes
não é convertido em requisito obrigatório de toda escola.

O catálogo de remissões do § 3º conserva exatamente IV, VII–IX, XII–XIII,
XV–XX e XXII e XXX do art. 7º. Ausência de inciso desse catálogo não nega
proteção decorrente de outro dispositivo, como a irredutibilidade do art. 37.
Para casos e bases monetárias qualificados, reutilizam-se os predicados já
verificados de horas extras (mínimo de 50%), férias acrescidas de um terço e
licença-maternidade de pelo menos 120 dias com cargo/remuneração preservados.
Não se revogam garantias legais mais favoráveis nem se declaram inteiramente
modelados todos os direitos remissivos. Requisitos diferenciados de admissão
precisam de lei e de necessidade decorrente da natureza do cargo, sem afastar
igualdade, acessibilidade ou outras condições constitucionais.

No § 4º, a parcela mensal ordinária qualificada não admite acréscimo
remuneratório mensal positivo, e os requisitos de art. 37 X/XI são certificados.
Isso não é uma proibição genérica de todo pagamento anual ou indenizatório.
A compatibilidade de 13º e terço de férias segue o
[Tema 484 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=484),
com direito legal específico, classificação e demais condições certificados;
compatibilidade não cria pagamento automático. Outros pagamentos e regimes
especiais ficam fora dessa rota. A ligação de toda a folha aos cálculos de
teto e formação legal ainda exige integração adicional.

O § 6º compara o catálogo completo de cargos/empregos com os efetivamente
publicados, exige fidelidade dos valores e publicação no ciclo civil anual
aplicável. Ordem dos identificadores não importa, e omitir um cargo exigível
falha. Não se presume que publicar identificadores, sozinho, publique valores;
esse fato tem certificado próprio. A avaliação não decide toda a transparência
de dados pessoais ou o calendário por conversão fixa em dias.

O § 9º é combinado com o
[art. 13 da EC 103/2019](../sources/support/emc-103-2019-11-12.md): incorporação
à remuneração efetiva de vantagem temporária, ligada a função de confiança
ou cargo em comissão só passa pelo recorte temporal se já efetivada até o
marco de vigência e juridicamente estabelecida. Datas são índices de ordem
civil comuns e qualificados, sem supor que antigo exercício de função prove
incorporação. Coincidência de data não convalida incorporação ilegal. O marco
de vigência e o sentido jurídico da efetivação são externos; proventos,
direitos adquiridos de outras espécies e todas as transições previdenciárias
não são decididos. Caput/ADI 2135, §§ 5º, 7º e 8º e demais partes permanecem
pendentes, sem declaração de completude do artigo.

### Associação, greve e remuneração na paralisação pública

`PublicServiceCollectiveRights.lean` recorta art. 37 VI–VII e art. 142 § 3º IV.
O servidor civil qualificado tem associação sindical livre, com a proteção
contra filiação/permanência forçada já modelada no art. 8º V. O militar das
Forças Armadas tem proibição própria de sindicalização e greve. Não se
classifica vínculo funcional automaticamente nem se resolve todo o regime de
militares estaduais, inativos ou carreiras especiais.

A greve civil ordinária requer regime específico ou aplicação judicial
qualificada da Lei 7.783/1989, nos termos da decisão dos
[mandados de injunção de greve](https://portal.stf.jus.br/noticias/verNoticiaDetalhe.asp?idConteudo=75355&ori=1),
mais limites aplicáveis e continuidade/necessidades essenciais certificados.
Não basta aplicar sem qualificação todo o regime privado. O
[Tema 541](../sources/support/tema-541.md) distingue a vedação da greve na
segurança pública direta da obrigação de participação do Poder Público em
mediação instaurada pelo órgão classista nos termos do art. 165 do CPC.
O reconhecimento da associação sindical civil não implica permissão de greve.
Quóruns sindicais, avisos, exercício concreto, abusividade, competência e todo
o procedimento de mediação permanecem pendentes.

O [Tema 531](../sources/support/tema-531.md) é um recorte financeiro próprio:
no caso ordinário qualificado, desconto e parcela compensada por acordo
validado somam o valor dos períodos não trabalhados. Compensação positiva
exige acordo e condições jurídicas de cumprimento certificados. Valores usam
a mesma base monetária qualificada; não se presume divisor mensal fixo ou
conversão automática de horas em dinheiro. Nenhum desconto supera a parcela
não trabalhada. Demonstrado que a greve foi causada por conduta ilícita do
Poder Público, o desconto é zero; essa exceção não exige compensação como
condição para afastar o desconto. A prova não declara toda greve abusiva nem
transforma desconto remuneratório em sanção disciplinar. Outras situações
judiciais excepcionais e toda a apuração de folha exigem qualificação/modelos
adicionais; passar pelo recorte não declara licitude integral da paralisação.

### Reserva de vagas e adaptação no acesso público

`DisabilityPublicAccess.lean` recorta o art. 37 VIII: percentual positivo
estabelecido em lei aplicável, não superior ao todo, e critérios legais de
admissão definidos. A CF não é tratada como fonte de percentual fixo de 5%
ou teto universal de 20%. Percentual, unidade de cálculo, limites inteiros e
arredondamento são parâmetros cuja derivação da legislação é certificada.
Não se infere a política completa de nomeações a partir de uma vaga isolada.

A alocação identifica cargos/empregos, impede duplicação para inflar contagens
e exige que cada vaga reservada pertença ao conjunto examinado. A quantidade
respeita os limites legais qualificados e não supera o total. Um mínimo
positivo não passa com lista reservada vazia. Um lote com mínimo zero só
passa sob certificado de unidade/limites/arredondamento aplicáveis; isso não
elimina a obrigação de reserva no universo e na sequência de nomeações
pertinentes. O cálculo desses limites a partir de toda a legislação e sua
jurisprudência ainda não está automatizado, nem se presume direito de nomeação
de toda pessoa classificada na lista reservada.

O recorte da [ADI 6476](https://portal.stf.jus.br/processos/listarProcessos.asp?classe=ADI&numeroProcesso=6476)
preserva adaptação razoável devida e opção de tecnologias assistivas próprias:
essa opção não dispensa a adaptação. Impor os mesmos critérios de aprovação
física requer indispensabilidade para as funções do cargo específico.
Avaliação médica/funcional, devida adaptação e âmbito do precedente são
qualificados externamente. Não se trata deficiência como incapacidade
automática para toda atividade policial nem se dispensa genericamente todo
requisito funcional. O decreto e a legislação de inclusão integral, a CDPD e
todas as etapas do concurso ainda dependem de formalização própria.

### Improbidade, medidas patrimoniais e prescrição

`AdministrativeImprobity.lean` recorta art. 37 §§ 4º–5º e art. 15 V,
com referências à [LIA na edição fixada](../sources/support/lei-8429-1992-06-02.md)
e sua reforma. A via atual modelada exige abrangência subjetiva, elementos
objetivos tipificados e dolo dirigido ao resultado ilícito, todos estabelecidos
e juridicamente qualificados. Mera voluntariedade ou negligência não suprem
esse dolo. Art. 10 exige dano efetivo comprovado; esse requisito não é
indiscriminadamente imposto a toda conduta dos arts. 9º e 11. Ilegalidade
genérica ou ofensa abstrata a princípio não substitui tipificação. Todos os
tipos, elementos subjetivos específicos e leis especiais ainda não estão
formalizados, e o modelo não condena alguém com base apenas em classificação.

Perda de função e suspensão política exigem sanção especificamente imposta,
gradação/alcance legais qualificados e trânsito em julgado na via atual da LIA.
A hipótese atual do art. 12 III, sozinha, não fornece essas duas sanções. Isso
não é afirmação sobre todos os efeitos de antigos julgados protegidos,
outras leis ou consequências por outra causa. O predicado do art. 15 já
existente verifica fundamentos necessários, sem autorizar execução automática;
este recorte acrescenta requisitos de efetivação pela LIA. Sanções podem ser
individualizadas, e a enumeração constitucional não impõe todas cumulativamente.
Consequências por improbidade não bastam, sozinhas, para barrar ação penal
independentemente cabível, sem antecipar condenação ou excluir efeitos
prejudiciais e garantias de não duplicação que sejam juridicamente aplicáveis.
Multas, durações, perda de bens, alcance de vínculos e todo o processo de
dosimetria permanecem pendentes.

A indisponibilidade cautelar é independente da efetivação de suspensão/perda
de função: requer probabilidade instruída, perigo concreto, contraditório ou
exceção estatutária qualificada e demais condições legais/judiciais. Não se
presume urgência. O livro agrega por proprietário todas as medidas do mesmo
caso, com completude certificada, e confere a soma contra o máximo legal de
ressarcimento/acréscimo ilícito qualificado. Identidades únicas são convenção
de agregação, sem proibir múltiplos bens de um mesmo proprietário. Multa civil
prospectiva não aumenta esse máximo. Bens protegidos, terceiros, caução,
substituição, revisão e alterações jurisprudenciais integram qualificações
externas ou ficam pendentes; não se declara o art. 16 inteiro verificado.

O art. 12 § 6º deduz os créditos juridicamente reconhecidos nas instâncias
criminal, civil e administrativa pelos mesmos fatos. Dano/créditos precisam
estar corretamente apurados, sem duplicar o mesmo crédito. A demanda adicional
é a diferença não negativa: recuperação integral impede cobrança adicional.
Excesso de crédito produz zero nessa conta, sem decidir restituição de
pagamento indevido, correção, juros ou todo o cumprimento de sentença.

A classificação distingue ressarcimento fundado em ato doloso tipificado na
LIA ([Tema 897](../sources/support/tema-897.md)), ilícito civil comum qualificado
([Tema 666](../sources/support/tema-666.md)), execução de título do Tribunal de
Contas ([Tema 899](../sources/support/tema-899.md)) e sanções punitivas ordinárias.
Não se estende imprescritibilidade a todo dano ao erário nem a toda sanção.
O fundamento doloso pode ser estabelecido na própria demanda de ressarcimento;
o classificador não exige condenação prévia transitada em improbidade. Se a
qualificação faltar, o resultado é indeterminado por este modelo, sem presumir
prescrição consumada. Prazo concreto, termo inicial, suspensão/interrupção e
prescrição intercorrente ainda não são calculados.

O [Tema 1199](../sources/support/tema-1199.md) distingue coisa julgada/execução
protegida contra desfazimento automático só pela revogação da culpa, caso
antigo pendente com exame judicial do eventual dolo e aplicação do regime
novo. Esse classificador trata a questão de transição, sem resolver toda a
ação ou impedir reconhecimento de outros óbices processuais. Novos marcos
prescricionais qualificados não antecedem a publicação da reforma, em relógio
de ordem comum certificado. Não se convertem oito anos em dias fixos nem se
extraem datas normativas dos metadados de histórico dos precedentes.

### Informações privilegiadas e transições de aposentadoria

`PublicServiceTransitions.lean` recorta art. 37 XII e §§ 7º, 14–15. O XII
compara vencimentos e referências executivas juridicamente comparáveis, sem
conceder aumento por isonomia ou escolher automaticamente o cargo de referência.
O § 7º exige requisitos e restrições definidos na lei aplicável e seu
cumprimento, quando o cargo/emprego direto ou indireto qualificado permite
acesso a informação privilegiada. Não se equipara todo dado pessoal ou
sigiloso a essa categoria nem se formaliza integralmente a lei de conflitos
de interesses, quarentena ou cada restrição funcional.

No § 14, a aposentadoria já concedida identifica as origens contributivas
efetivamente usadas. O rompimento por esse fundamento exige tempo oriundo de
cargo/emprego/função pública daquele vínculo, incidência temporal qualificada
e ausência da ressalva do [art. 6º da EC 103/2019](../sources/support/emc-103-2019-11-12.md).
Aposentadoria RGPS concedida até o marco de vigência não entra nessa regra.
O modelo não presume que todos os demais benefícios antigos estejam sujeitos
retroativamente ao § 14: demais condições de incidência têm certificado próprio.
A interpretação relativa ao emprego público é também tratada no
[Tema 606 do STF](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=606).

A lista de rompimentos sob o § 14 tem identidades distintas, inclui todos os
vínculos exigidos e não pode atingir vínculo sem a origem contributiva
qualificada. Tempo privado ou tempo público não utilizado não basta para esse
fundamento. Isso não garante permanência/reintegração por outras normas nem
decide acumulação de proventos, demais hipóteses de vacância ou toda a competência
processual; esses controles precisam ser combinados com os modelos próprios.

O § 15 é modelado com duas bases alternativas: regime complementar dos
§§ 14–16 do art. 40 ou lei de extinção de RPPS, com requisitos concretos.
Essa leitura das ressalvas segue o
[guia do Ministério da Previdência](https://www.gov.br/previdencia/pt-br/assuntos/rpps/legislacao-dos-rpps/arquivos/2025/copy_of_GuiaOrientativoSobreExtinoRPPSVersao116_02_2024.pdf),
sem transformar a construção negativa do texto em exigência simultânea das
duas bases. A ressalva do art. 7º da EC 103 refere-se à complementação já
concedida até o marco de vigência, não apenas à aposentadoria antiga ou a
expectativa de complemento. A proteção temporal não convalida direito ilegal.
Ordens civis são comuns e certificadas, sem conversão fixa em dias. Não se
calcula benefício ou se declara inteiro o regime de previdência complementar.

### Composição do Congresso e base das votações

`FederalCongressComposition.lean` recorta arts. 44–46. As Casas são distintas
no cadastro, com Câmara e Senado presentes. Cada Estado/DF tem três senadores,
eleição majoritária para o Senado e proporcional para deputados, com limites
de oito a setenta. Território tem quatro deputados e não entra na representação
senatorial. Identidades das unidades não se repetem e há um DF. Existência,
integralidade do cadastro e situação constitucional das unidades são fatos
certificados; um cadastro hipotético não comprova a composição brasileira atual.

A distribuição de deputados exige base em lei complementar, população e
condições temporais/judiciais aplicáveis certificadas. Lei ordinária ou resolução
eleitoral isolada não substitui essa base. O modelo não calcula proporcionalidade
populacional, distribuição de vagas partidárias ou a apuração eleitoral; não
fixa o total da Câmara como constante constitucional. A
[Constituição anotada do TSE](https://www.tse.jus.br/legislacao/codigo-eleitoral/constituicao-federal/constituicao-da-republica-federativa-do-brasil)
registra condições judiciais de aplicação do art. 45, inclusive ADO 38. A edição
constitucional preservada permanece a mesma; não se importam mudanças da página
atual para o snapshot sem controle de versão.

A soma dos senadores é provada por indução sobre o cadastro: três por unidade
representada, sem senadores para Territórios. Com 27 unidades representadas,
deriva-se 81. `CompositionCheckedBillHistory` combina a composição qualificada
com o histórico bicameral já existente: os totais de cada Casa alimentam os
denominadores das votações, e promulgação alcançada preserva aprovação do mesmo
texto por ambas. Esse vínculo não resolve iniciativa, elegibilidade, todos os
vícios de tramitação ou outras condições de validade material de cada lei.

Duração da legislatura e mandato senatorial exigem respectivamente quatro e oito
anos civis exatos, com qualificação temporal, sem conversão fixa em dias. A
renovação senatorial alterna um e dois assentos por unidade a cada quatro anos;
duas renovações somam três e devolvem a fase original. Cada chapa senatorial
qualificada contém dois suplentes distintos entre si e do titular. São recortes
da eleição regular: vacância, substituição, afastamentos e perda de mandato
precisam de modelos próprios. Os testes usam dados esquemáticos explicitamente
hipotéticos, incluindo uma tramitação até a promulgação com esses denominadores.

### Comissões: recurso ao plenário e investigação parlamentar

`ParliamentaryCommittees.lean` recorta art. 58 § 2º I e § 3º. Assinaturas
são listas de identidades finitas dos membros de cada Casa; repetição impede
a qualificação e cadastro/autenticidade exigem certificação. Um terço e um
décimo usam desigualdades inteiras com arredondamento para cima provado.
Casa sem membros não fornece apoio válido. CPI mista exige um terço em cada
Casa; somar assinaturas das Casas não supre insuficiência em uma delas.
`CompositionCheckedInquiry` usa os totais derivados da composição qualificada.
CPI de uma Casa exige as assinaturas dessa Casa, sem transferir o requisito
para a outra. Situações de retirada de assinaturas e sua referência temporal
permanecem na qualificação externa do registro.

O recurso do § 2º I exige um décimo dos membros da Casa, tempestividade e
forma aplicáveis. Recurso eficaz impede a dispensa do plenário. A lista de
recursos exige registro completo e janela encerrada; ausência em lista aberta
não comprova ausência de recurso. A decisão ordinária da comissão depende de
maioria de votos com presença da maioria absoluta dos membros da comissão,
com denominador distinto do recurso. Matéria, dispensa regimental, constituição
e proporcionalidade partidária tanto quanto possível são certificadas. Não se
reproduz todo regimento nem se acrescenta essa via conclusiva ao autômato de
votações plenárias de `BillProcedure`; integrar as duas vias é trabalho pendente.

A criação de CPI exige fato determinado e competência federal qualificados,
prazo certo positivo e relógio comum certificado. O teto da legislatura usa
[Lei 1.579/1952, art. 5º § 2º](../sources/support/lei-1579-1952-03-18.md),
com condições de encerramento e prorrogação da sessão legislativa ainda
certificadas, sem algoritmo completo de prorrogação. Os limites finais são
instantes exclusivos, qualificados com o calendário aplicável. Não se acrescenta
aprovação da maioria aos requisitos constitucionais da minoria, conforme
[MS 37.760, decisão do STF](https://www.stf.jus.br/arquivo/cms/noticiaNoticiaStf/anexo/MS37760decisaoMRB.pdf).
A satisfação do predicado não executa por si a criação ou instalação real.

Atos sob autoridade própria da CPI requerem comissão instalada e funcionando,
intervalo vigente, pertinência, necessidade, motivação, decisão competente,
procedimento, garantias e sigilo certificados. Os tipos admitidos neste recorte
são documentos, testemunha qualificada e registros bancários/fiscais/telefônicos
pretéritos. A distinção entre registros e interceptação segue o
[Informativo 217 do STF](https://www.stf.jus.br/arquivo/informativo/documento/informativo217.htm).
Interceptação, busca domiciliar não consentida, prisão preventiva,
indisponibilidade patrimonial, proibição de viagem e sentença não se tornam
poderes próprios da CPI. O [MS 23.652](https://portal.stf.jus.br/jurisprudencia/obterInteiroTeor.asp?classe=MS&numero=23652)
explicita essas limitações. Solicitar medida ao juízo competente, previsto no
art. 3º-A da Lei 1.579, não equivale a decretá-la. Flagrante, consentimento
válido para ingresso, condução, direito ao silêncio e outras diligências
precisam de recortes próprios; um tipo não listado não é declarado ilícito em
todos os contextos. Encaminhamento das conclusões ao MP é exigido quando
apropriado, sem equivaler a condenação ou obrigar denúncia. Não se modela ainda
todo o fluxo de relatórios da lei, os §§ 1º e 4º ou as demais atribuições do § 2º.

### Fiscalização: comparecimento e informação escrita

`ParliamentaryOversight.lean` recorta art. 50 e a convocação ministerial do
art. 58 § 2º III. Os destinatários do caput distinguem Ministro de Estado,
titular de órgão diretamente subordinado à Presidência e Presidente do Comitê
Gestor do IBS, este já incluído pela EC 132 na edição preservada. Enquadramento
concreto da autoridade, competência, assunto previamente determinado, regular
expedição e ciência são certificados. A mera condição de agente público não
inclui alguém no rol. Convite, solicitação de depoimento e poderes de CPI são
vias diferentes, não decididas pela exclusão do rol do art. 50.

A convocação exige atuação da Casa ou comissão competente, inclusive comissão
mista com competência e procedimento especificamente qualificados. Membro
isolado ou Mesa atuando apenas em nome próprio não substituem a deliberação
do órgão competente; a execução administrativa de convocação aprovada não
é negada. Comparecimento pessoal, representante e ausência são distintos.
Justificação adequada afasta o fundamento específico de ausência injustificada;
a presença de representante, isoladamente, não é comparecimento pessoal.
Ainda é preciso qualificar se o comparecimento era devido naquela ocasião.
O modelo não presume que presença pessoal esgote todos os deveres de resposta.

A via voluntária do § 1º é específica para ministros, por iniciativa própria,
mediante entendimentos com a Mesa e assunto relevante do Ministério. O pedido
escrito do § 2º é encaminhado pela Mesa da Câmara ou do Senado; requerimento
individual ou de comissão não se confunde com esse encaminhamento. São
certificados pertinência, forma escrita, recebimento e condições regimentais.
A [Constituição e o Supremo, art. 50](https://portal.stf.jus.br/constituicao-supremo/artigo.asp?abrirArtigo=50&abrirBase=CF)
registra o controle parlamentar e seus limites.

O relógio de trinta dias é próprio da informação escrita e precisa ser
juridicamente qualificado; não se reutiliza o relógio de quinze dias úteis
do veto. Não se implementam calendário, ciência real, suspensão ou prorrogação
concreta do prazo. Resposta registrada não pode estar no futuro do relógio.
Atendimento adequado no índice 30 é tempestivo; falta de atendimento passa a
compor o fundamento temporal no índice 31. Resposta posterior não apaga essa
falta. Recusa qualificada é uma hipótese autônoma que não espera o prazo.
Informação falsa qualificada também é autônoma. Informação não avaliada difere
de informação verdadeira e de falsa; o desconhecimento não comprova atendimento
integral nem, sozinho, falsidade. Resposta tempestiva adequada e verdadeira,
sem recusa, exclui as três hipóteses neste recorte.

Esses predicados classificam fatos constitucionais sob hipóteses explícitas;
não instauram processo ou condenam por crime de responsabilidade. Tipificação
infraconstitucional, imputação subjetiva, provas, defesa, competência de julgamento
e sanções ainda precisam de modelos próprios. A falta de um certificado bloqueia
a conclusão formal; não demonstra licitude ou imunidade no caso real.

### Datas legislativas e condição da LDO para o recesso

`LegislativeCalendar.lean` recorta art. 57 caput e §§ 1º–2º. As datas nominais
são 2/2, 17/7, 1/8 e 22/12. Para reunião juridicamente enquadrada no § 1º,
a sequência de dias começa na data nominal e contém dias civis consecutivos,
com dias da semana, feriados aplicáveis e correspondência com uma ordem civil
certificados. O algoritmo percorre a sequência e retorna o primeiro dia útil.
A prova por indução garante que o dia encontrado é útil e todos os anteriores
são não úteis. Data já útil não é adiada; a transferência nunca antecipa a data
nominal. Se a sequência termina antes de encontrar dia útil, não se aceita
uma escolha sem suporte: isso não demonstra inexistência de dia útil futuro.
Não se implementa calendário gregoriano, base de feriados ou agenda anual real.

O § 1º é aplicado à reunião marcada para uma das datas constitucionais,
conforme o texto preservado. O [guia do Senado](https://www25.senado.leg.br/web/conhecendo-o-senado/guia-parlamentar)
explica a transferência. A agenda prática pode marcar outras reuniões e
tratar especificamente o encerramento; a presente prova não qualifica toda
última sessão real como reunião marcada para a data do § 1º. O certificado
explicita esse enquadramento, sem alterar silenciosamente as datas da fonte.

O recesso de julho exige aprovação do projeto de LDO pelo Congresso, com
identidade e sessão aplicáveis certificadas. Projeto pendente, LOA aprovada ou
PPA aprovado não substituem essa condição. Não se acrescenta sanção/promulgação
como requisito textual do § 2º. O [guia da Câmara sobre recesso](https://www2.camara.leg.br/comunicacao/assessoria-de-imprensa/guia-para-jornalistas/recesso-dos-deputados)
distingue a interrupção de julho. Essa condição não é uma formalização completa
da tramitação orçamentária do art. 166 nem autoriza qualquer interrupção em
qualquer data. Sede, sessões conjuntas, preparatórias, Mesas e convocação
extraordinária exigem recortes adicionais. Não se deduz automaticamente daqui
a suspensão do relógio de medidas provisórias ou outros prazos regimentais.

### Espécies tributárias do art. 145

`Taxation.lean` recorta art. 145 caput, incisos I–III e §§ 1º–4º na redação da
[EC 132/2023](https://www.planalto.gov.br/ccivil_03/constituicao/emendas/emc/emc132.htm)
preservada na fonte. O catálogo do caput lista impostos, taxas e contribuição
de melhoria como prova de dados; a completude vale para esse catálogo, sem
declarar esgotada a sistemática tributária dos artigos seguintes, que segue
pendente. Os quatro entes do caput formam enumeração fechada no modelo, e a
possibilidade de instituição é provada para cada ente e espécie com
fundamentos que satisfazem o inciso próprio; o processo legislativo de criação
não é formalizado aqui.

No inciso II, as rotas da taxa são alternativas: exercício do poder de polícia
ou utilização de serviço público específico e divisível. O exercício do poder
de polícia é certificação externa e independe de utilização de serviço. Na via
do serviço, a utilização efetiva ou potencial e a prestação ao contribuinte ou
a disponibilidade são disjunções certificadas: o modelo não escolhe qual
leitura prevalece. Serviço não específico ou não divisível não funda taxa
neste recorte; a classificação material do serviço é entrada. No inciso III, a
contribuição de melhoria exige obra pública certificada; valorização e limites
de cobrança seguem na disciplina legal e não constam do texto constitucional
preservado.

O § 1º aplica o "sempre que possível" ao caráter pessoal do imposto: a
impossibilidade é certificada, não decidida pelo modelo, e a graduação segundo
a capacidade econômica é exigida em todos os casos deste recorte. A
identificação de patrimônio, rendimentos e atividades econômicas é faculdade
condicionada à lei e ao respeito aos direitos individuais; não se modela
procedimento, sigilo ou dado concreto, nem se define capacidade econômica. O
§ 2º veda base de cálculo própria de impostos: a identificação material da
base é externa e nenhum valor ou fórmula é calculado.

Os §§ 3º e 4º, incluídos pela EC 132/2023, registram compromissos
programáticos. A observância dos princípios da simplicidade, da transparência,
da justiça tributária, da cooperação e da defesa do meio ambiente é exigida
como reconhecimento de cada princípio, sem prova de resultado administrativo
alcançado. O "buscarão atenuar efeitos regressivos" distingue a busca
registrada do efeito alcançado, que é avaliação externa. Nenhum destes
predicados valida lei tributária concreta, define regime fiscal ou calcula
regressividade; os impostos de cada ente seguem nos arts. 153–156 e as demais
espécies dos arts. 148–149 permanecem fora deste módulo.
