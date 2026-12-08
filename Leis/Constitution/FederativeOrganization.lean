import Std

/-!
Arts. 13, 18 e 19. Constituição Federal, inclusive requisitos federais que
alcançam reorganizações territoriais. Legislações estaduais e municipais
próprias não são importadas nem formalizadas aqui. Enquadramentos, aprovação
plebiscitária, leis válidas e marcos legais são certificados externamente.
-/
namespace Leis.Constitution

structure OfficialLanguagePolicy where
  portugueseOfficialStatusRecognized : Bool
  lawfulUseOfOtherLanguagesRecognized : Bool
  deriving DecidableEq, Repr

/-- Art. 13: oficialidade do português não é proibição de uso lícito de línguas. -/
def OfficialLanguagePolicy.meetsArt13 (policy : OfficialLanguagePolicy) : Prop :=
  policy.portugueseOfficialStatusRecognized = true

instance (policy : OfficialLanguagePolicy) : Decidable policy.meetsArt13 := by
  unfold OfficialLanguagePolicy.meetsArt13; infer_instance

theorem portuguese_official_status_compatible_with_other_lawful_language_use :
    (OfficialLanguagePolicy.mk true true).meetsArt13 := by decide

inductive NationalSymbol where
  | flag
  | anthem
  | arms
  | seal
  deriving DecidableEq, Repr

def nationalSymbolsUnderArt13Paragraph1 : List NationalSymbol := [.flag, .anthem, .arms, .seal]

theorem national_symbol_catalogue_complete (symbol : NationalSymbol) :
    symbol ∈ nationalSymbolsUnderArt13Paragraph1 := by cases symbol <;> decide

inductive FederativeEntityClass where
  | union
  | state
  | federalDistrict
  | municipality
  deriving DecidableEq, Repr

def autonomousFederativeEntityClasses : List FederativeEntityClass :=
  [.union, .state, .federalDistrict, .municipality]

theorem art18_autonomous_entity_catalogue_complete (entity : FederativeEntityClass) :
    entity ∈ autonomousFederativeEntityClasses := by cases entity <;> decide

/-- Art. 13 § 2º: autorização específica de símbolos próprios; não nega os
    símbolos nacionais da União nem decide outros fundamentos legais. -/
def ownSymbolsAuthorizedByArt13Paragraph2 (entity : FederativeEntityClass) : Prop :=
  entity ≠ .union

instance (entity : FederativeEntityClass) : Decidable (ownSymbolsAuthorizedByArt13Paragraph2 entity) := by
  unfold ownSymbolsAuthorizedByArt13Paragraph2; infer_instance

def federativeAutonomyGuaranteeMeetsArt18 (autonomyRecognized : FederativeEntityClass → Bool) : Prop :=
  ∀ entity ∈ autonomousFederativeEntityClasses, autonomyRecognized entity = true

instance (recognized : FederativeEntityClass → Bool) :
    Decidable (federativeAutonomyGuaranteeMeetsArt18 recognized) := by
  unfold federativeAutonomyGuaranteeMeetsArt18; infer_instance

theorem art18_requires_municipal_autonomy (recognized : FederativeEntityClass → Bool)
    (h : federativeAutonomyGuaranteeMeetsArt18 recognized) : recognized .municipality = true :=
  h .municipality (by decide)

inductive FederalCapital where
  | brasilia
  | other
  deriving DecidableEq, Repr

def capitalDesignationMeetsArt18Paragraph1 (capital : FederalCapital) : Prop := capital = .brasilia

instance (capital : FederalCapital) : Decidable (capitalDesignationMeetsArt18Paragraph1 capital) := by
  unfold capitalDesignationMeetsArt18Paragraph1; infer_instance

inductive FederalTerritoryChange where
  | creation
  | transformationIntoState
  | reintegrationIntoOriginalState
  deriving DecidableEq, Repr

def federalTerritoryStatusMeetsArt18Paragraph2
    (integratesUnionRecognized treatedAsAutonomousFederativeEntity : Bool) : Prop :=
  integratesUnionRecognized = true ∧ treatedAsAutonomousFederativeEntity = false

instance (integrates autonomous : Bool) :
    Decidable (federalTerritoryStatusMeetsArt18Paragraph2 integrates autonomous) := by
  unfold federalTerritoryStatusMeetsArt18Paragraph2; infer_instance

def federalTerritoryChangeMeetsArt18Paragraph2 (_change : FederalTerritoryChange)
    (federalComplementaryLawEstablishedCertified : Bool) : Prop :=
  federalComplementaryLawEstablishedCertified = true

instance (change : FederalTerritoryChange) (law : Bool) :
    Decidable (federalTerritoryChangeMeetsArt18Paragraph2 change law) := by
  unfold federalTerritoryChangeMeetsArt18Paragraph2; infer_instance

theorem federal_territory_not_an_autonomous_federative_entity :
    ¬ federalTerritoryStatusMeetsArt18Paragraph2 true true := by decide

structure StateReorganizationApproval where
  allDirectlyInterestedPopulationsIncludedCertified : Bool
  plebisciteApprovalEstablishedCertified : Bool
  congressionalApprovalByFederalComplementaryLawCertified : Bool
  deriving DecidableEq, Repr

/-- § 3º: incorporação, subdivisão e desmembramento nos fins constitucionais.
    Os quóruns plebiscitários e a delimitação do universo consultado são externos. -/
def StateReorganizationApproval.meetsArt18Paragraph3 (approval : StateReorganizationApproval) : Prop :=
  approval.allDirectlyInterestedPopulationsIncludedCertified = true ∧
  approval.plebisciteApprovalEstablishedCertified = true ∧
  approval.congressionalApprovalByFederalComplementaryLawCertified = true

instance (approval : StateReorganizationApproval) : Decidable approval.meetsArt18Paragraph3 := by
  unfold StateReorganizationApproval.meetsArt18Paragraph3; infer_instance

theorem congressional_state_reorganization_approval_cannot_replace_plebiscite (population : Bool) :
    ¬ (StateReorganizationApproval.mk population false true).meetsArt18Paragraph3 := by
  simp [StateReorganizationApproval.meetsArt18Paragraph3]

theorem subset_population_approval_insufficient_for_state_reorganization (plebiscite congress : Bool) :
    ¬ (StateReorganizationApproval.mk false plebiscite congress).meetsArt18Paragraph3 := by
  simp [StateReorganizationApproval.meetsArt18Paragraph3]

structure MunicipalReorganizationProcedure where
  federalComplementaryLawPeriodEstablishedCertified : Bool
  permittedPeriodStart : Nat
  firstInstantOutsidePermittedPeriod : Nat
  stateLawEstablishedCertified : Bool
  stateLawTime : Nat
  viabilityStudiesPresentedAndPublishedUnderLawCertified : Bool
  studiesPublicationTime : Nat
  allInvolvedMunicipalityPopulationsConsultedCertified : Bool
  legallySufficientPlebisciteResultCertified : Bool
  plebisciteTime : Nat
  deriving DecidableEq, Repr

/-- § 4º: rito prospectivo ordinário, sem convalidações históricas do ADCT.
    Eventos e janela da LC federal são certificados; não se inventa período
    permitido nem se toma simples publicação de estudo como sua validade legal. -/
def MunicipalReorganizationProcedure.meetsSpecifiedArt18Paragraph4Conditions
    (procedure : MunicipalReorganizationProcedure) : Prop :=
  procedure.federalComplementaryLawPeriodEstablishedCertified = true ∧
  procedure.permittedPeriodStart ≤ procedure.stateLawTime ∧
  procedure.stateLawTime < procedure.firstInstantOutsidePermittedPeriod ∧
  procedure.stateLawEstablishedCertified = true ∧
  procedure.viabilityStudiesPresentedAndPublishedUnderLawCertified = true ∧
  procedure.allInvolvedMunicipalityPopulationsConsultedCertified = true ∧
  procedure.legallySufficientPlebisciteResultCertified = true ∧
  procedure.studiesPublicationTime < procedure.plebisciteTime ∧
  procedure.plebisciteTime < procedure.stateLawTime

instance (procedure : MunicipalReorganizationProcedure) :
    Decidable procedure.meetsSpecifiedArt18Paragraph4Conditions := by
  unfold MunicipalReorganizationProcedure.meetsSpecifiedArt18Paragraph4Conditions; infer_instance

theorem municipal_studies_publication_must_precede_plebiscite
    (procedure : MunicipalReorganizationProcedure)
    (h : procedure.meetsSpecifiedArt18Paragraph4Conditions) :
    procedure.studiesPublicationTime < procedure.plebisciteTime := h.2.2.2.2.2.2.2.1

theorem municipal_plebiscite_must_precede_state_law
    (procedure : MunicipalReorganizationProcedure)
    (h : procedure.meetsSpecifiedArt18Paragraph4Conditions) :
    procedure.plebisciteTime < procedure.stateLawTime := h.2.2.2.2.2.2.2.2

theorem municipal_reorganization_outside_federal_law_period_blocked
    (procedure : MunicipalReorganizationProcedure)
    (outside : procedure.firstInstantOutsidePermittedPeriod ≤ procedure.stateLawTime) :
    ¬ procedure.meetsSpecifiedArt18Paragraph4Conditions := by
  intro h
  have inside := h.2.2.1
  omega

structure PublicAuthorityReligionConduct where
  establishesCultOrChurch : Bool
  subsidizesReligiousWorshipAsSuchCertified : Bool
  forbiddenObstructionOfReligiousOperationCertified : Bool
  forbiddenDependenceOrAllianceCertified : Bool
  collaborationWithReligiousEntity : Bool
  collaborationPublicInterestCertified : Bool
  collaborationLegalFormCertified : Bool
  deriving DecidableEq, Repr

/-- Art. 19 I: colaboração qualificada não sana estabelecimento de culto estatal
    ou subvenção do culto como tal. Parceria para serviço público não é
    automaticamente classificada como subvenção religiosa proibida. -/
def PublicAuthorityReligionConduct.meetsArt19I (conduct : PublicAuthorityReligionConduct)
    (_entity : FederativeEntityClass) : Prop :=
  conduct.establishesCultOrChurch = false ∧
  conduct.subsidizesReligiousWorshipAsSuchCertified = false ∧
  conduct.forbiddenObstructionOfReligiousOperationCertified = false ∧
  conduct.forbiddenDependenceOrAllianceCertified = false ∧
  (conduct.collaborationWithReligiousEntity = true →
    conduct.collaborationPublicInterestCertified = true ∧ conduct.collaborationLegalFormCertified = true)

instance (conduct : PublicAuthorityReligionConduct) (entity : FederativeEntityClass) :
    Decidable (conduct.meetsArt19I entity) := by
  unfold PublicAuthorityReligionConduct.meetsArt19I; infer_instance

theorem public_interest_collaboration_does_not_allow_state_cult_establishment
    (entity : FederativeEntityClass) :
    ¬ (PublicAuthorityReligionConduct.mk true false false false true true true).meetsArt19I entity := by
  simp [PublicAuthorityReligionConduct.meetsArt19I]

def publicDocumentFaithTreatmentMeetsArt19II (_entity : FederativeEntityClass)
    (publicDocumentWithinConstitutionalGuaranteeCertified faithRefused : Bool) : Prop :=
  publicDocumentWithinConstitutionalGuaranteeCertified = true → faithRefused = false

instance (entity : FederativeEntityClass) (document refusal : Bool) :
    Decidable (publicDocumentFaithTreatmentMeetsArt19II entity document refusal) := by
  unfold publicDocumentFaithTreatmentMeetsArt19II; infer_instance

/-- III: distinções/preferências proibidas já qualificadas, sem classificar
    toda diferenciação constitucional ou política regional como infração. -/
def federativeEqualityTreatmentMeetsArt19III (_entity : FederativeEntityClass)
    (forbiddenDistinctionBetweenBraziliansCertified forbiddenFederativePreferenceCertified : Bool) : Prop :=
  forbiddenDistinctionBetweenBraziliansCertified = false ∧ forbiddenFederativePreferenceCertified = false

instance (entity : FederativeEntityClass) (distinction preference : Bool) :
    Decidable (federativeEqualityTreatmentMeetsArt19III entity distinction preference) := by
  unfold federativeEqualityTreatmentMeetsArt19III; infer_instance

theorem art19_public_document_faith_rule_applies_to_every_entity (entity : FederativeEntityClass) :
    ¬ publicDocumentFaithTreatmentMeetsArt19II entity true true := by
  simp [publicDocumentFaithTreatmentMeetsArt19II]

end Leis.Constitution
