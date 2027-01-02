import Std

/-!
CF art. 145: espécies tributárias do caput e §§ 1º–4º, na redação da
EC 132/2023 preservada na fonte. Fonte: sources/constituicao.md, snapshot
identificado em sources/manifest.json. Exercício do poder de polícia,
serviço público específico e divisível, obra pública, capacidade econômica
e base de cálculo são classificações materiais certificadas externamente.
Os impostos de cada ente seguem nos arts. 153–156 e não integram este recorte.
-/

namespace Leis.Constitution

inductive TaxationEntity where
  | union
  | state
  | federalDistrict
  | municipality
  deriving DecidableEq, Repr

/-- Entes políticos do caput: União, Estados, Distrito Federal e Municípios. -/
def taxationEntities : List TaxationEntity :=
  [.union, .state, .federalDistrict, .municipality]

theorem taxation_entities_complete (entity : TaxationEntity) :
    entity ∈ taxationEntities := by
  cases entity <;> simp [taxationEntities]

/-- Espécies do catálogo do caput. Empréstimos compulsórios e contribuições
    especiais dos arts. 148–149 não integram este recorte. -/
inductive CaputTaxKind where
  | tax
  | fee
  | improvementContribution
  deriving DecidableEq, Repr

def caputTaxKinds : List CaputTaxKind := [.tax, .fee, .improvementContribution]

theorem caput_tax_kinds_complete (kind : CaputTaxKind) :
    kind ∈ caputTaxKinds := by
  cases kind <;> simp [caputTaxKinds]

inductive FeeLegalGround where
  | policePower
  | publicServiceUse
  deriving DecidableEq, Repr

/-- Inciso II: fundamentos alternativos da taxa. O exercício do poder de
    polícia é certificação externa; as características do serviço público
    são entradas certificadas, sem decidir as leituras das disjunções. -/
structure FeeGrounds where
  ground : FeeLegalGround
  policePowerExerciseCertified : Bool
  serviceSpecific : Bool
  serviceDivisible : Bool
  effectiveUse : Bool
  potentialUse : Bool
  providedToTaxpayer : Bool
  madeAvailableToTaxpayer : Bool
  deriving DecidableEq, Repr

def FeeGrounds.meetsArt145II (grounds : FeeGrounds) : Prop :=
  match grounds.ground with
  | .policePower => grounds.policePowerExerciseCertified = true
  | .publicServiceUse =>
      grounds.serviceSpecific = true ∧ grounds.serviceDivisible = true ∧
        (grounds.effectiveUse = true ∨ grounds.potentialUse = true) ∧
        (grounds.providedToTaxpayer = true ∨ grounds.madeAvailableToTaxpayer = true)

instance (grounds : FeeGrounds) : Decidable grounds.meetsArt145II := by
  unfold FeeGrounds.meetsArt145II
  cases grounds.ground <;> infer_instance

theorem police_power_fee_does_not_require_service_use :
    (FeeGrounds.mk .policePower true false false false false false false).meetsArt145II := by
  decide

theorem uncertified_police_power_does_not_ground_fee (grounds : FeeGrounds)
    (policeRoute : grounds.ground = .policePower)
    (uncertified : grounds.policePowerExerciseCertified = false) :
    ¬ grounds.meetsArt145II := by
  simp [FeeGrounds.meetsArt145II, policeRoute, uncertified]

theorem non_divisible_service_does_not_ground_fee (grounds : FeeGrounds)
    (serviceRoute : grounds.ground = .publicServiceUse)
    (notDivisible : grounds.serviceDivisible = false) : ¬ grounds.meetsArt145II := by
  simp [FeeGrounds.meetsArt145II, serviceRoute, notDivisible]

theorem non_specific_service_does_not_ground_fee (grounds : FeeGrounds)
    (serviceRoute : grounds.ground = .publicServiceUse)
    (notSpecific : grounds.serviceSpecific = false) : ¬ grounds.meetsArt145II := by
  simp [FeeGrounds.meetsArt145II, serviceRoute, notSpecific]

theorem service_fee_requires_specific_divisible_service (grounds : FeeGrounds)
    (h : grounds.meetsArt145II) (serviceRoute : grounds.ground = .publicServiceUse) :
    grounds.serviceSpecific = true ∧ grounds.serviceDivisible = true := by
  unfold FeeGrounds.meetsArt145II at h
  simp only [serviceRoute] at h
  exact ⟨h.1, h.2.1⟩

/-- A utilização potencial de serviço específico e divisível funda taxa
    neste recorte: o texto admite utilização "efetiva ou potencial" como
    disjunção certificada, sem decidir qual leitura prevalece. -/
theorem potential_use_suffices_for_service_fee :
    (FeeGrounds.mk .publicServiceUse false true true false true false true).meetsArt145II := by
  decide

/-- Serviço específico e divisível prestado ou posto à disposição: a
    disponibilidade ao contribuinte basta, sem exigir utilização comprovada. -/
theorem service_availability_suffices_for_service_fee :
    (FeeGrounds.mk .publicServiceUse false true true true false false true).meetsArt145II := by
  decide

/-- Inciso III: a contribuição de melhoria decorre de obra pública. A
    classificação da obra como pública é entrada certificada; valorização
    e limites seguem na disciplina legal, fora deste recorte. -/
def improvementContributionMeetsArt145III (derivesFromPublicWorkCertified : Bool) : Prop :=
  derivesFromPublicWorkCertified = true

instance (publicWork : Bool) :
    Decidable (improvementContributionMeetsArt145III publicWork) := by
  unfold improvementContributionMeetsArt145III
  infer_instance

theorem improvement_contribution_requires_public_work (publicWork : Bool)
    (notPublic : publicWork = false) : ¬ improvementContributionMeetsArt145III publicWork := by
  simp [improvementContributionMeetsArt145III, notPublic]

/-- Caput: instituição por ente do catálogo de espécie do catálogo, com as
    condições definicionais do próprio inciso. Os requisitos dos §§ 1º–4º
    têm predicados próprios e não integram este predicado. -/
structure CaputTaxInstitution where
  institutingEntity : TaxationEntity
  institutedKind : CaputTaxKind
  feeGrounds : FeeGrounds
  improvementDerivesFromPublicWorkCertified : Bool
  deriving DecidableEq, Repr

def CaputTaxInstitution.meetsArt145Caput (institution : CaputTaxInstitution) : Prop :=
  institution.institutingEntity ∈ taxationEntities ∧
    match institution.institutedKind with
    | .tax => True
    | .fee => institution.feeGrounds.meetsArt145II
    | .improvementContribution =>
        improvementContributionMeetsArt145III institution.improvementDerivesFromPublicWorkCertified

instance (institution : CaputTaxInstitution) : Decidable institution.meetsArt145Caput := by
  unfold CaputTaxInstitution.meetsArt145Caput
  cases institution.institutedKind <;> infer_instance

theorem caput_fee_requires_qualifying_grounds (institution : CaputTaxInstitution)
    (h : institution.meetsArt145Caput) (feeKind : institution.institutedKind = .fee) :
    institution.feeGrounds.meetsArt145II := by
  have grounds := h.2
  simp only [feeKind] at grounds
  exact grounds

theorem caput_blocks_nonqualifying_fee (institution : CaputTaxInstitution)
    (feeKind : institution.institutedKind = .fee)
    (blocked : ¬ institution.feeGrounds.meetsArt145II) : ¬ institution.meetsArt145Caput := by
  intro h
  exact blocked (caput_fee_requires_qualifying_grounds institution h feeKind)

/-- O "poderão instituir" do caput: cada ente listado pode instituir cada
    espécie do catálogo com fundamentos que satisfazem o inciso próprio. -/
theorem each_entity_may_institute_each_caput_kind (entity : TaxationEntity) (kind : CaputTaxKind) :
    ∃ institution : CaputTaxInstitution, institution.institutingEntity = entity ∧
      institution.institutedKind = kind ∧ institution.meetsArt145Caput :=
  ⟨⟨entity, kind, ⟨.policePower, true, false, false, false, false, false, false⟩, true⟩, rfl, rfl,
    ⟨taxation_entities_complete entity, by
      cases kind <;>
        simp [FeeGrounds.meetsArt145II, improvementContributionMeetsArt145III]⟩⟩

structure TaxDesignFacts where
  personalCharacterAchieved : Bool
  personalCharacterImpossibleCertified : Bool
  graduatedByEconomicCapacity : Bool
  deriving DecidableEq, Repr

/-- § 1º: "sempre que possível" qualifica o caráter pessoal do imposto; a
    impossibilidade é certificação externa, não decisão do modelo. -/
def taxDesignMeetsArt145Paragraph1 (design : TaxDesignFacts) : Prop :=
  (design.personalCharacterAchieved = true ∨ design.personalCharacterImpossibleCertified = true) ∧
    design.graduatedByEconomicCapacity = true

instance (design : TaxDesignFacts) : Decidable (taxDesignMeetsArt145Paragraph1 design) := by
  unfold taxDesignMeetsArt145Paragraph1
  infer_instance

theorem impersonal_tax_requires_certified_impossibility (design : TaxDesignFacts)
    (h : taxDesignMeetsArt145Paragraph1 design)
    (notPersonal : design.personalCharacterAchieved = false) :
    design.personalCharacterImpossibleCertified = true := by
  rcases h.1 with personal | impossible
  · simp [notPersonal] at personal
  · exact impossible

/-- § 1º, parte final: identificação de patrimônio, rendimentos e atividades
    econômicas faculdada à administração tributária nos termos da lei e com
    respeito aos direitos individuais. -/
def taxpayerIdentificationAllowedUnderArt145Paragraph1
    (withinLaw individualRightsRespected : Bool) : Prop :=
  withinLaw = true ∧ individualRightsRespected = true

instance (withinLaw rights : Bool) :
    Decidable (taxpayerIdentificationAllowedUnderArt145Paragraph1 withinLaw rights) := by
  unfold taxpayerIdentificationAllowedUnderArt145Paragraph1
  infer_instance

theorem taxpayer_identification_blocked_without_law_or_rights (withinLaw rights : Bool)
    (outside : withinLaw = false ∨ rights = false) :
    ¬ taxpayerIdentificationAllowedUnderArt145Paragraph1 withinLaw rights := by
  rcases outside with lawOutside | rightsOutside
  · simp [taxpayerIdentificationAllowedUnderArt145Paragraph1, lawOutside]
  · simp [taxpayerIdentificationAllowedUnderArt145Paragraph1, rightsOutside]

/-- § 2º: as taxas não poderão ter base de cálculo própria de impostos. A
    identificação material da base de cálculo é entrada certificada. -/
def feeBaseMeetsArt145Paragraph2 (feeCalculationBaseOwnToTaxCertified : Bool) : Prop :=
  feeCalculationBaseOwnToTaxCertified = false

instance (ownToTax : Bool) : Decidable (feeBaseMeetsArt145Paragraph2 ownToTax) := by
  unfold feeBaseMeetsArt145Paragraph2
  infer_instance

theorem fee_with_tax_calculation_base_fails_paragraph2 (ownToTax : Bool)
    (own : ownToTax = true) : ¬ feeBaseMeetsArt145Paragraph2 ownToTax := by
  simp [feeBaseMeetsArt145Paragraph2, own]

/-- §§ 3º e 4º foram incluídos pela EC 132/2023, conforme o texto preservado. -/
inductive TaxationSystemPrinciple where
  | simplicity
  | transparency
  | taxJustice
  | cooperation
  | environmentProtection
  deriving DecidableEq, Repr

/-- § 3º: princípios que o Sistema Tributário Nacional deve observar. -/
def taxationSystemPrinciples : List TaxationSystemPrinciple :=
  [.simplicity, .transparency, .taxJustice, .cooperation, .environmentProtection]

theorem taxation_system_principles_complete (principle : TaxationSystemPrinciple) :
    principle ∈ taxationSystemPrinciples := by
  cases principle <;> simp [taxationSystemPrinciples]

/-- § 3º: observância modelada como reconhecimento de cada princípio; não é
    prova de resultado administrativo alcançado. -/
def taxationSystemObservesArt145Paragraph3 (observed : TaxationSystemPrinciple → Bool) : Prop :=
  ∀ principle ∈ taxationSystemPrinciples, observed principle = true

instance (observed : TaxationSystemPrinciple → Bool) :
    Decidable (taxationSystemObservesArt145Paragraph3 observed) := by
  unfold taxationSystemObservesArt145Paragraph3
  infer_instance

theorem tax_system_requires_each_principle (observed : TaxationSystemPrinciple → Bool)
    (h : taxationSystemObservesArt145Paragraph3 observed) (principle : TaxationSystemPrinciple) :
    observed principle = true :=
  h principle (taxation_system_principles_complete principle)

theorem simplicity_lapse_blocks_paragraph3 (observed : TaxationSystemPrinciple → Bool)
    (lapse : observed .simplicity = false) :
    ¬ taxationSystemObservesArt145Paragraph3 observed := by
  intro h
  have required := tax_system_requires_each_principle observed h .simplicity
  simp [lapse] at required

structure TaxLegislationAmendment where
  regressionAttenuationSought : Bool
  regressionAttenuationAchieved : Bool
  deriving DecidableEq, Repr

/-- § 4º: "buscarão" registra compromisso programático; o efeito regressivo
    efetivamente atenuado é avaliação externa. -/
def TaxLegislationAmendment.meetsArt145Paragraph4 (amendment : TaxLegislationAmendment) : Prop :=
  amendment.regressionAttenuationSought = true

instance (amendment : TaxLegislationAmendment) : Decidable amendment.meetsArt145Paragraph4 := by
  unfold TaxLegislationAmendment.meetsArt145Paragraph4
  infer_instance

theorem amendment_without_attenuation_seek_fails_paragraph4 (amendment : TaxLegislationAmendment)
    (notSought : amendment.regressionAttenuationSought = false) :
    ¬ amendment.meetsArt145Paragraph4 := by
  simp [TaxLegislationAmendment.meetsArt145Paragraph4, notSought]

theorem regression_attenuation_commitment_does_not_assert_achievement :
    ∃ amendment : TaxLegislationAmendment, amendment.meetsArt145Paragraph4 ∧
      amendment.regressionAttenuationAchieved = false :=
  ⟨⟨true, false⟩, by decide, rfl⟩

end Leis.Constitution
