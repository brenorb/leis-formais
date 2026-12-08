import Std

/-!
Art. 37 §§ 4º–5º e art. 15 V. Recortes da LIA, na edição fixada, e dos
Temas 666/897/899/1199. Tipicidade, dolo, regime temporal e condições judiciais
são qualificados externamente. Não há condenação automática por ilegalidade.
-/
namespace Leis.Constitution

inductive ImprobityActClass where
  | illicitEnrichmentArticle9
  | treasuryLossArticle10
  | principlesArticle11
  deriving DecidableEq, Repr

inductive ImprobitySubjectiveState where
  | dolusToUnlawfulResultEstablished
  | negligenceOnly
  | mereVoluntaryConduct
  | notEstablished
  deriving DecidableEq, Repr

structure CurrentImprobityFinding where
  actClass : ImprobityActClass
  subjectiveState : ImprobitySubjectiveState
  currentRegimeAndOtherApplicableConditionsQualifiedCertified : Bool
  publicAgentOrCoveredPrivateParticipantQualifiedCertified : Bool
  allObjectiveStatutoryConductAndResultElementsEstablishedCertified : Bool
  effectiveTreasuryDamageProvedCertified : Bool
  deriving DecidableEq, Repr

def CurrentImprobityFinding.meetsModeledCurrentLiaLiability (finding : CurrentImprobityFinding) : Prop :=
  finding.currentRegimeAndOtherApplicableConditionsQualifiedCertified = true ∧
  finding.publicAgentOrCoveredPrivateParticipantQualifiedCertified = true ∧
  finding.allObjectiveStatutoryConductAndResultElementsEstablishedCertified = true ∧
  finding.subjectiveState = .dolusToUnlawfulResultEstablished ∧
  (finding.actClass = .treasuryLossArticle10 → finding.effectiveTreasuryDamageProvedCertified = true)

instance (finding : CurrentImprobityFinding) : Decidable finding.meetsModeledCurrentLiaLiability := by
  unfold CurrentImprobityFinding.meetsModeledCurrentLiaLiability; infer_instance

theorem mere_voluntary_illegal_conduct_does_not_establish_current_improbity
    (finding : CurrentImprobityFinding) :
    ¬ ({ finding with subjectiveState := .mereVoluntaryConduct }).meetsModeledCurrentLiaLiability := by
  simp [CurrentImprobityFinding.meetsModeledCurrentLiaLiability]

theorem article10_improbity_requires_proved_actual_treasury_damage
    (finding : CurrentImprobityFinding) (article10 : finding.actClass = .treasuryLossArticle10)
    (h : finding.meetsModeledCurrentLiaLiability) : finding.effectiveTreasuryDamageProvedCertified = true := h.2.2.2.2 article10

inductive ImprobityPoliticalOrFunctionSanction where
  | politicalRightsSuspension
  | publicFunctionLoss
  deriving DecidableEq, Repr

structure ImprobitySanctionExecution where
  finding : CurrentImprobityFinding
  sanction : ImprobityPoliticalOrFunctionSanction
  judgmentSpecificallyImposesSelectedSanctionCertified : Bool
  individualizedLegalGradingAndScopeQualifiedCertified : Bool
  condemnatoryJudgmentFinalCertified : Bool
  deriving DecidableEq, Repr

/-- Current ordinary LIA route: art. 12 III does not itself provide these two sanctions. -/
def ImprobitySanctionExecution.meetsModeledEffectiveConsequence (execution : ImprobitySanctionExecution) : Prop :=
  execution.finding.meetsModeledCurrentLiaLiability ∧
  execution.judgmentSpecificallyImposesSelectedSanctionCertified = true ∧
  execution.individualizedLegalGradingAndScopeQualifiedCertified = true ∧ execution.condemnatoryJudgmentFinalCertified = true ∧
  execution.finding.actClass ≠ .principlesArticle11

instance (execution : ImprobitySanctionExecution) : Decidable execution.meetsModeledEffectiveConsequence := by
  unfold ImprobitySanctionExecution.meetsModeledEffectiveConsequence; infer_instance

theorem effective_improbity_political_or_function_sanction_requires_final_judgment
    (execution : ImprobitySanctionExecution) (h : execution.meetsModeledEffectiveConsequence) :
    execution.condemnatoryJudgmentFinalCertified = true := h.2.2.2.1

theorem article11_finding_does_not_itself_supply_current_political_suspension_or_function_loss
    (execution : ImprobitySanctionExecution) (principles : execution.finding.actClass = .principlesArticle11) :
    ¬ execution.meetsModeledEffectiveConsequence := by
  simp [ImprobitySanctionExecution.meetsModeledEffectiveConsequence, principles]

def applicableCriminalActionPreservedUnderArt37Paragraph4
    (criminalActionIndependentlyApplicableCertified barredSolelyBecauseImprobityConsequencesAlreadyApplied : Bool) : Prop :=
  criminalActionIndependentlyApplicableCertified = true → barredSolelyBecauseImprobityConsequencesAlreadyApplied = false

instance (applicable barred : Bool) : Decidable (applicableCriminalActionPreservedUnderArt37Paragraph4 applicable barred) := by
  unfold applicableCriminalActionPreservedUnderArt37Paragraph4; infer_instance

theorem improbity_consequences_do_not_alone_bar_independently_applicable_criminal_action :
    ¬ applicableCriminalActionPreservedUnderArt37Paragraph4 true true := by decide

structure ImprobityFrozenOwnerAmount where
  ownerIdentity : Nat
  amount : Nat
  ownerAndPropertyLegallyEligibleCertified : Bool
  deriving DecidableEq, Repr

structure ImprobityProvisionalAssetMeasure where
  probabilityOfAllegedStatutoryActSupportedCertified : Bool
  concreteDangerOrRiskToUsefulResultDemonstratedCertified : Bool
  adversarialGuaranteesOrQualifiedStatutoryExceptionMetCertified : Bool
  completeOwnersAndMeasuresOfSameCaseAndLegalMaximumQualifiedCertified : Bool
  otherApplicableLegalAndJudicialConditionsMetCertified : Bool
  legallyQualifiedRestitutionOrIllicitGainMaximum : Nat
  prospectiveCivilFine : Nat
  frozenOwnerAmounts : List ImprobityFrozenOwnerAmount
  deriving DecidableEq, Repr

def ImprobityProvisionalAssetMeasure.totalFrozen (measure : ImprobityProvisionalAssetMeasure) : Nat :=
  (measure.frozenOwnerAmounts.map (·.amount)).sum

def ImprobityProvisionalAssetMeasure.meetsModeledArt37Paragraph4AssetRecut
    (measure : ImprobityProvisionalAssetMeasure) : Prop :=
  measure.probabilityOfAllegedStatutoryActSupportedCertified = true ∧
  measure.concreteDangerOrRiskToUsefulResultDemonstratedCertified = true ∧
  measure.adversarialGuaranteesOrQualifiedStatutoryExceptionMetCertified = true ∧
  measure.completeOwnersAndMeasuresOfSameCaseAndLegalMaximumQualifiedCertified = true ∧
  measure.otherApplicableLegalAndJudicialConditionsMetCertified = true ∧
  (measure.frozenOwnerAmounts.map (·.ownerIdentity)).Nodup ∧
  (∀ owner ∈ measure.frozenOwnerAmounts, owner.ownerAndPropertyLegallyEligibleCertified = true) ∧
  measure.totalFrozen ≤ measure.legallyQualifiedRestitutionOrIllicitGainMaximum

instance (measure : ImprobityProvisionalAssetMeasure) : Decidable measure.meetsModeledArt37Paragraph4AssetRecut := by
  unfold ImprobityProvisionalAssetMeasure.meetsModeledArt37Paragraph4AssetRecut; infer_instance

theorem aggregated_improbity_asset_measures_respect_same_case_maximum
    (measure : ImprobityProvisionalAssetMeasure) (h : measure.meetsModeledArt37Paragraph4AssetRecut) :
    measure.totalFrozen ≤ measure.legallyQualifiedRestitutionOrIllicitGainMaximum := h.2.2.2.2.2.2.2

theorem prospective_civil_fine_does_not_increase_modeled_asset_freeze_maximum
    (measure : ImprobityProvisionalAssetMeasure) (fine : Nat) :
    ({ measure with prospectiveCivilFine := fine }).meetsModeledArt37Paragraph4AssetRecut ↔
      measure.meetsModeledArt37Paragraph4AssetRecut := Iff.rfl

structure SameFactsTreasuryRestitutionAccounting where
  sameFactsDamageAndCreditsLegallyQualifiedCertified : Bool
  damageAmount : Nat
  criminalSphereRestitutionCredit : Nat
  civilSphereRestitutionCredit : Nat
  administrativeSphereRestitutionCredit : Nat
  additionalDemand : Nat
  deriving DecidableEq, Repr

def SameFactsTreasuryRestitutionAccounting.creditedRestitution (accounting : SameFactsTreasuryRestitutionAccounting) : Nat :=
  accounting.criminalSphereRestitutionCredit + accounting.civilSphereRestitutionCredit + accounting.administrativeSphereRestitutionCredit

def SameFactsTreasuryRestitutionAccounting.meetsLiaArticle12Paragraph6Recut
    (accounting : SameFactsTreasuryRestitutionAccounting) : Prop :=
  accounting.sameFactsDamageAndCreditsLegallyQualifiedCertified = true ∧
  accounting.additionalDemand = accounting.damageAmount - accounting.creditedRestitution

instance (accounting : SameFactsTreasuryRestitutionAccounting) : Decidable accounting.meetsLiaArticle12Paragraph6Recut := by
  unfold SameFactsTreasuryRestitutionAccounting.meetsLiaArticle12Paragraph6Recut; infer_instance

theorem no_additional_same_facts_restitution_after_full_reimbursement
    (accounting : SameFactsTreasuryRestitutionAccounting)
    (full : accounting.damageAmount ≤ accounting.creditedRestitution)
    (h : accounting.meetsLiaArticle12Paragraph6Recut) : accounting.additionalDemand = 0 := by
  rw [h.2]
  exact Nat.sub_eq_zero_of_le full

inductive PublicTreasuryClaimKind where
  | restitutionFoundedOnDolusTypifiedInLia
  | ordinaryCivilTortRestitutionUnderTema666
  | debtExecutionOfAccountsCourtTitleUnderTema899
  | ordinaryImprobityPunitiveSanctions
  | other
  deriving DecidableEq, Repr

inductive PublicTreasuryPrescriptionClass where
  | imprescriptibleUnderTema897
  | subjectToApplicableLimitationRules
  | notEstablishedByThisModel
  deriving DecidableEq, Repr

structure PublicTreasuryPrescriptionAssessment where
  kind : PublicTreasuryClaimKind
  claimNatureAndTemporalCaseLegallyQualifiedCertified : Bool
  dolusAndLiaTypificationFoundationEstablishedCertified : Bool
  priorFinalImprobityConvictionExists : Bool
  deriving DecidableEq, Repr

def PublicTreasuryPrescriptionAssessment.classification (assessment : PublicTreasuryPrescriptionAssessment) : PublicTreasuryPrescriptionClass :=
  if assessment.claimNatureAndTemporalCaseLegallyQualifiedCertified then
    match assessment.kind with
    | .restitutionFoundedOnDolusTypifiedInLia =>
        if assessment.dolusAndLiaTypificationFoundationEstablishedCertified then .imprescriptibleUnderTema897
        else .notEstablishedByThisModel
    | .ordinaryCivilTortRestitutionUnderTema666 | .debtExecutionOfAccountsCourtTitleUnderTema899
    | .ordinaryImprobityPunitiveSanctions => .subjectToApplicableLimitationRules
    | .other => .notEstablishedByThisModel
  else .notEstablishedByThisModel

theorem accounts_court_title_not_automatically_imprescriptible_under_tema897
    (dolus priorFinal : Bool) :
    (PublicTreasuryPrescriptionAssessment.mk .debtExecutionOfAccountsCourtTitleUnderTema899 true dolus priorFinal).classification =
      .subjectToApplicableLimitationRules := by rfl

theorem tema897_restitution_classification_does_not_require_prior_final_improbity_conviction
    (assessment : PublicTreasuryPrescriptionAssessment) (priorFinal : Bool) :
    ({ assessment with priorFinalImprobityConvictionExists := priorFinal }).classification = assessment.classification := rfl

inductive ImprobityReformCaseStage where
  | oldNegligentActWithProtectedFinalJudgmentOrExecution
  | oldNegligentActPendingWithoutProtectedFinalJudgment
  | actUnderNewRegime
  deriving DecidableEq, Repr

inductive ImprobityReformTreatment where
  | preserveJudgmentAgainstAutomaticUndoByCulpaRepealAlone
  | judiciallyReassessPossibleDolusInPendingCase
  | applyNewDolusRegime
  | automaticallyUndoJudgmentSolelyByCulpaRepeal
  deriving DecidableEq, Repr

def requiredImprobityReformTreatment : ImprobityReformCaseStage → ImprobityReformTreatment
  | .oldNegligentActWithProtectedFinalJudgmentOrExecution => .preserveJudgmentAgainstAutomaticUndoByCulpaRepealAlone
  | .oldNegligentActPendingWithoutProtectedFinalJudgment => .judiciallyReassessPossibleDolusInPendingCase
  | .actUnderNewRegime => .applyNewDolusRegime

def improbityReformTreatmentMeetsTema1199 (stage : ImprobityReformCaseStage) (treatment : ImprobityReformTreatment)
    (caseStageAndTransitionLegallyQualifiedCertified : Bool) : Prop :=
  caseStageAndTransitionLegallyQualifiedCertified = true ∧ treatment = requiredImprobityReformTreatment stage

instance (stage : ImprobityReformCaseStage) (treatment : ImprobityReformTreatment) (qualified : Bool) :
    Decidable (improbityReformTreatmentMeetsTema1199 stage treatment qualified) := by
  unfold improbityReformTreatmentMeetsTema1199; infer_instance

theorem culpa_repeal_alone_does_not_automatically_undo_protected_final_improbity_judgment :
    ¬ improbityReformTreatmentMeetsTema1199 .oldNegligentActWithProtectedFinalJudgmentOrExecution
      .automaticallyUndoJudgmentSolelyByCulpaRepeal true := by decide

def newImprobityPrescriptionMarkerMeetsTema1199 (newRegimeAppliedAndClockQualifiedCertified : Bool)
    (reformPublicationMarker newRegimeMarker : Nat) : Prop :=
  newRegimeAppliedAndClockQualifiedCertified = true → reformPublicationMarker ≤ newRegimeMarker

instance (qualified : Bool) (publication marker : Nat) : Decidable (newImprobityPrescriptionMarkerMeetsTema1199 qualified publication marker) := by
  unfold newImprobityPrescriptionMarkerMeetsTema1199; infer_instance

theorem new_improbity_prescription_marker_cannot_predate_reform_publication
    (publication marker : Nat) (earlier : marker < publication) :
    ¬ newImprobityPrescriptionMarkerMeetsTema1199 true publication marker := by
  simp [newImprobityPrescriptionMarkerMeetsTema1199]
  omega

end Leis.Constitution
