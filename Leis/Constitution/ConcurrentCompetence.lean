import Leis.Constitution.LegislativeCompetence

/-!
Arts. 23 e 24. Competências materiais comuns, bases legislativas concorrentes
e efeito temporal restrito de norma geral federal superveniente. Classificação
material, peculiaridades, existência de norma geral e conflitos são certificados.
Não são importadas leis estaduais/municipais nem inferidos conflitos por palavras.
-/
namespace Leis.Constitution

inductive CommonMaterialTask where
  | constitutionalInstitutionsAndPublicAssets
  | healthAssistanceAndDisabilityProtection
  | historicalCulturalLandscapeArchaeologicalProtection
  | preventCulturalAssetEvasionDestructionDistortion
  | accessToCultureEducationScienceTechnologyResearchInnovation
  | environmentAndPollutionControl
  | forestsFaunaFloraPreservation
  | agriculturalProductionAndFoodSupply
  | housingAndSanitationPrograms
  | povertyMarginalizationAndSocialIntegration
  | waterAndMineralResearchExploitationConcessionMonitoring
  | trafficSafetyEducationPolicy
  deriving DecidableEq, Repr

/-- Art. 23: atribuição constitucional comum. Não determina que todos os entes
    devam executar pessoalmente todo ato administrativo do mesmo processo. -/
def commonMaterialCompetenceUnderArt23 (_entity : FederativeEntityClass)
    (_task : CommonMaterialTask) : Prop := True

instance (entity : FederativeEntityClass) (task : CommonMaterialTask) :
    Decidable (commonMaterialCompetenceUnderArt23 entity task) := by
  unfold commonMaterialCompetenceUnderArt23; infer_instance

structure CommonCompetenceCooperationFramework where
  cooperationRulesFixedByApplicableComplementaryLawsCertified : Bool
  balancedNationalDevelopmentPursuedCertified : Bool
  balancedNationalWellbeingPursuedCertified : Bool
  deriving DecidableEq, Repr

def CommonCompetenceCooperationFramework.meetsArt23SoleParagraph
    (framework : CommonCompetenceCooperationFramework) : Prop :=
  framework.cooperationRulesFixedByApplicableComplementaryLawsCertified = true ∧
  framework.balancedNationalDevelopmentPursuedCertified = true ∧
  framework.balancedNationalWellbeingPursuedCertified = true

instance (framework : CommonCompetenceCooperationFramework) : Decidable framework.meetsArt23SoleParagraph := by
  unfold CommonCompetenceCooperationFramework.meetsArt23SoleParagraph; infer_instance

theorem common_municipal_task_does_not_supply_art22_state_authorization_capacity :
    commonMaterialCompetenceUnderArt23 .municipality .healthAssistanceAndDisabilityProtection ∧
    ¬ hasStateLegislativeCapacityForArt22 .municipality := by decide

theorem absence_of_cooperation_framework_does_not_remove_common_competence
    (entity : FederativeEntityClass) (task : CommonMaterialTask) :
    commonMaterialCompetenceUnderArt23 entity task ∧
    ¬ (CommonCompetenceCooperationFramework.mk false false false).meetsArt23SoleParagraph := by
  simp [commonMaterialCompetenceUnderArt23, CommonCompetenceCooperationFramework.meetsArt23SoleParagraph]

inductive ConcurrentLegislativeMatter where
  | taxFinancialPenitentiaryEconomicUrbanLaw
  | budget
  | commercialBoards
  | courtServiceFees
  | productionAndConsumption
  | naturalResourcesEnvironmentAndPollution
  | historicalCulturalArtisticTouristicLandscapeHeritage
  | environmentalConsumerAndHeritageDamageLiability
  | educationCultureTeachingSportsScienceTechnologyResearchDevelopmentInnovation
  | smallClaimsCourtsCreationOperationAndProcess
  | proceduralMattersProcedures
  | socialInsuranceAndHealthProtection
  | legalAssistanceAndPublicDefender
  | disabilityProtectionAndIntegration
  | childhoodAndYouthProtection
  | civilPoliceOrganizationGuaranteesRightsDuties
  deriving DecidableEq, Repr

inductive RegionalConcurrentLegislationRoute where
  | supplementary (supplementaryScopeCertified : Bool)
  | fullForPeculiarities (noApplicableFederalGeneralLawCertified peculiaritiesPurposeCertified : Bool)
  deriving DecidableEq, Repr

def federalGeneralLegislativeBasisUnderArt24 (_matter : ConcurrentLegislativeMatter)
    (actor : FederativeEntityClass) (materialScopeCertified generalNormScopeCertified : Bool) : Prop :=
  actor = .union ∧ materialScopeCertified = true ∧ generalNormScopeCertified = true

instance (matter : ConcurrentLegislativeMatter) (actor : FederativeEntityClass) (scope generalScope : Bool) :
    Decidable (federalGeneralLegislativeBasisUnderArt24 matter actor scope generalScope) := by
  unfold federalGeneralLegislativeBasisUnderArt24; infer_instance

def regionalConcurrentLegislativeBasisUnderArt24 (_matter : ConcurrentLegislativeMatter)
    (actor : FederativeEntityClass) (materialScopeCertified : Bool)
    (route : RegionalConcurrentLegislationRoute) : Prop :=
  (actor = .state ∨ actor = .federalDistrict) ∧ materialScopeCertified = true ∧
  match route with
  | .supplementary qualified => qualified = true
  | .fullForPeculiarities noGeneral peculiarities => noGeneral = true ∧ peculiarities = true

instance (matter : ConcurrentLegislativeMatter) (actor : FederativeEntityClass) (scope : Bool)
    (route : RegionalConcurrentLegislationRoute) :
    Decidable (regionalConcurrentLegislativeBasisUnderArt24 matter actor scope route) := by
  unfold regionalConcurrentLegislativeBasisUnderArt24
  cases route <;> infer_instance

theorem full_regional_route_requires_absence_of_federal_general_law
    (matter : ConcurrentLegislativeMatter) (actor : FederativeEntityClass) (scope peculiarities : Bool) :
    ¬ regionalConcurrentLegislativeBasisUnderArt24 matter actor scope
      (.fullForPeculiarities false peculiarities) := by
  simp [regionalConcurrentLegislativeBasisUnderArt24]

theorem federal_concurrent_route_cannot_be_only_particular_norms
    (matter : ConcurrentLegislativeMatter) (scope : Bool) :
    ¬ federalGeneralLegislativeBasisUnderArt24 matter .union scope false := by
  simp [federalGeneralLegislativeBasisUnderArt24]

structure ConcurrentStateProvision where
  certifiedProvisionId : String
  otherwiseEffectiveCertified : Bool
  contraryToQualifiedFederalGeneralNormCertified : Bool
  deriving DecidableEq, Repr

structure ConcurrentLawSupervenienceCase where
  originalStateLawText : String
  stateLawStartsProducingEffectsAt : Nat
  federalGeneralNormRelevantEffectStartsAt : Nat
  federalEffectIsLater : stateLawStartsProducingEffectsAt < federalGeneralNormRelevantEffectStartsAt
  originallyValidFullRegionalEnactmentCertified : Bool
  federalGeneralNormAndConflictAssessmentQualifiedCertified : Bool
  otherwiseFormalExistenceCertified : Bool
  provisions : List ConcurrentStateProvision
  distinctProvisionIds : (provisions.map (·.certifiedProvisionId)).Nodup
  deriving DecidableEq, Repr

def ConcurrentLawSupervenienceCase.evaluationQualified (ctx : ConcurrentLawSupervenienceCase) : Prop :=
  ctx.originallyValidFullRegionalEnactmentCertified = true ∧
  ctx.federalGeneralNormAndConflictAssessmentQualifiedCertified = true ∧
  ctx.otherwiseFormalExistenceCertified = true

instance (ctx : ConcurrentLawSupervenienceCase) : Decidable ctx.evaluationQualified := by
  unfold ConcurrentLawSupervenienceCase.evaluationQualified; infer_instance

inductive ConcurrentProvisionEffect where
  | requiresOtherAssessment
  | notYetEffective
  | effective
  | efficacySuspendedByFederalGeneralNorm
  deriving DecidableEq, Repr

/-- § 4º: recorte de lei estadual originalmente válida do § 3º. Os marcos são
    efeitos jurídicos certificados, não automaticamente publicação ou votação. -/
def concurrentProvisionEffectAt (ctx : ConcurrentLawSupervenienceCase)
    (now : Nat) (provision : ConcurrentStateProvision) : ConcurrentProvisionEffect :=
  if ctx.evaluationQualified ∧ provision.otherwiseEffectiveCertified = true then
    if now < ctx.stateLawStartsProducingEffectsAt then .notYetEffective
    else if ctx.federalGeneralNormRelevantEffectStartsAt ≤ now ∧
      provision.contraryToQualifiedFederalGeneralNormCertified = true then
      .efficacySuspendedByFederalGeneralNorm
    else .effective
  else .requiresOtherAssessment

structure ConcurrentLawEffectSnapshot where
  originalStateLawText : String
  formalExistenceCertified : Bool
  provisionEffects : List (String × ConcurrentProvisionEffect)
  deriving DecidableEq, Repr

def ConcurrentLawSupervenienceCase.evaluateAt (ctx : ConcurrentLawSupervenienceCase)
    (now : Nat) : ConcurrentLawEffectSnapshot :=
  ⟨ctx.originalStateLawText, ctx.otherwiseFormalExistenceCertified,
    ctx.provisions.map (fun provision => (provision.certifiedProvisionId, concurrentProvisionEffectAt ctx now provision))⟩

theorem concurrent_suspension_evaluation_preserves_law_text
    (ctx : ConcurrentLawSupervenienceCase) (now : Nat) :
    (ctx.evaluateAt now).originalStateLawText = ctx.originalStateLawText := rfl

theorem concurrent_suspension_does_not_revoke_formal_existence
    (ctx : ConcurrentLawSupervenienceCase) (now : Nat) :
    (ctx.evaluateAt now).formalExistenceCertified = ctx.otherwiseFormalExistenceCertified := rfl

theorem suspended_concurrent_provision_must_be_certified_contrary
    (ctx : ConcurrentLawSupervenienceCase) (provision : ConcurrentStateProvision) (now : Nat)
    (h : concurrentProvisionEffectAt ctx now provision = .efficacySuspendedByFederalGeneralNorm) :
    provision.contraryToQualifiedFederalGeneralNormCertified = true := by
  unfold concurrentProvisionEffectAt at h
  split at h
  · split at h
    · cases h
    · split at h
      · rename_i reachedAndConflict
        exact reachedAndConflict.2
      · cases h
  · cases h

theorem qualified_state_provision_effective_before_federal_supervenience
    (ctx : ConcurrentLawSupervenienceCase) (provision : ConcurrentStateProvision) (now : Nat)
    (qualified : ctx.evaluationQualified) (otherwise : provision.otherwiseEffectiveCertified = true)
    (started : ctx.stateLawStartsProducingEffectsAt ≤ now)
    (notYetFederal : now < ctx.federalGeneralNormRelevantEffectStartsAt) :
    concurrentProvisionEffectAt ctx now provision = .effective := by
  simp [concurrentProvisionEffectAt, qualified, otherwise,
    Nat.not_lt.mpr started, Nat.not_le.mpr notYetFederal]

theorem compatible_state_provision_remains_effective_at_federal_start
    (ctx : ConcurrentLawSupervenienceCase) (provision : ConcurrentStateProvision)
    (qualified : ctx.evaluationQualified) (otherwise : provision.otherwiseEffectiveCertified = true)
    (compatible : provision.contraryToQualifiedFederalGeneralNormCertified = false) :
    concurrentProvisionEffectAt ctx ctx.federalGeneralNormRelevantEffectStartsAt provision = .effective := by
  simp [concurrentProvisionEffectAt, qualified, otherwise, compatible,
    Nat.not_lt.mpr (Nat.le_of_lt ctx.federalEffectIsLater)]

theorem conflicting_state_provision_suspended_at_federal_start
    (ctx : ConcurrentLawSupervenienceCase) (provision : ConcurrentStateProvision)
    (qualified : ctx.evaluationQualified) (otherwise : provision.otherwiseEffectiveCertified = true)
    (conflict : provision.contraryToQualifiedFederalGeneralNormCertified = true) :
    concurrentProvisionEffectAt ctx ctx.federalGeneralNormRelevantEffectStartsAt provision =
      .efficacySuspendedByFederalGeneralNorm := by
  simp [concurrentProvisionEffectAt, qualified, otherwise, conflict,
    Nat.not_lt.mpr (Nat.le_of_lt ctx.federalEffectIsLater)]

end Leis.Constitution
