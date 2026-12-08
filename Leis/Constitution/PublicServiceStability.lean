import Std.Tactic

/-!
Art. 41 na via de aquisição pós-EC 19/1998 e art. 37 § 13.
Tempo de efetivo exercício, decisões e enquadramentos são certificados;
não se confunde estabilidade com vitaliciedade ou toda proteção trabalhista.
-/
namespace Leis.Constitution

structure PublicServiceStabilityAcquisition where
  appointedToEffectivePositionThroughCompetitionCertified : Bool
  completeCivilYearsOfEffectiveExercise : Nat
  effectiveExerciseComputationLegallyQualifiedCertified : Bool
  specialPerformanceAssessmentSatisfiedCertified : Bool
  assessmentByCommissionInstitutedForThatPurposeCertified : Bool
  deriving DecidableEq, Repr

def PublicServiceStabilityAcquisition.meetsArt41CaputAndParagraph4
    (assessment : PublicServiceStabilityAcquisition) : Prop :=
  assessment.appointedToEffectivePositionThroughCompetitionCertified = true ∧
  3 ≤ assessment.completeCivilYearsOfEffectiveExercise ∧
  assessment.effectiveExerciseComputationLegallyQualifiedCertified = true ∧
  assessment.specialPerformanceAssessmentSatisfiedCertified = true ∧
  assessment.assessmentByCommissionInstitutedForThatPurposeCertified = true

instance (assessment : PublicServiceStabilityAcquisition) : Decidable assessment.meetsArt41CaputAndParagraph4 := by
  unfold PublicServiceStabilityAcquisition.meetsArt41CaputAndParagraph4; infer_instance

theorem stability_acquisition_requires_three_effective_civil_years
    (assessment : PublicServiceStabilityAcquisition) (h : assessment.meetsArt41CaputAndParagraph4) :
    3 ≤ assessment.completeCivilYearsOfEffectiveExercise := h.2.1

theorem three_years_alone_do_not_substitute_special_assessment
    (assessment : PublicServiceStabilityAcquisition) :
    ¬ ({ assessment with specialPerformanceAssessmentSatisfiedCertified := false }).meetsArt41CaputAndParagraph4 := by
  simp [PublicServiceStabilityAcquisition.meetsArt41CaputAndParagraph4]

theorem generic_assessment_without_purpose_specific_commission_insufficient
    (assessment : PublicServiceStabilityAcquisition) :
    ¬ ({ assessment with assessmentByCommissionInstitutedForThatPurposeCertified := false }).meetsArt41CaputAndParagraph4 := by
  simp [PublicServiceStabilityAcquisition.meetsArt41CaputAndParagraph4]

inductive StablePublicPositionLossRoute where
  | finalJudicialJudgment
  | administrativeProceeding
  | periodicPerformanceAssessment
  | separateArticle169ExpenditureRoute
  | other
  deriving DecidableEq, Repr

structure StablePublicPositionLoss where
  route : StablePublicPositionLossRoute
  lossGroundAndProcedureLegallyQualifiedCertified : Bool
  judgmentFinalCertified : Bool
  administrativeProceedingCertified : Bool
  fullDefenseAssuredCertified : Bool
  periodicAssessmentUnderComplementaryLawCertified : Bool
  article169SpecificConditionsMetCertified : Bool
  deriving DecidableEq, Repr

/-- Imposed loss of a qualified stable effective position. Voluntary departures,
    retirement and transition regimes are outside this route classifier. -/
def StablePublicPositionLoss.meetsModeledConstitutionalRoute (loss : StablePublicPositionLoss) : Prop :=
  loss.lossGroundAndProcedureLegallyQualifiedCertified = true ∧
  match loss.route with
  | .finalJudicialJudgment => loss.judgmentFinalCertified = true
  | .administrativeProceeding => loss.administrativeProceedingCertified = true ∧ loss.fullDefenseAssuredCertified = true
  | .periodicPerformanceAssessment => loss.periodicAssessmentUnderComplementaryLawCertified = true ∧
      loss.fullDefenseAssuredCertified = true
  | .separateArticle169ExpenditureRoute => loss.article169SpecificConditionsMetCertified = true
  | .other => False

instance (loss : StablePublicPositionLoss) : Decidable loss.meetsModeledConstitutionalRoute := by
  unfold StablePublicPositionLoss.meetsModeledConstitutionalRoute
  split <;> infer_instance

theorem stable_position_judicial_loss_requires_final_judgment
    (loss : StablePublicPositionLoss) (route : loss.route = .finalJudicialJudgment)
    (h : loss.meetsModeledConstitutionalRoute) : loss.judgmentFinalCertified = true := by
  simpa [StablePublicPositionLoss.meetsModeledConstitutionalRoute, route] using h.2

theorem administrative_stable_position_loss_requires_full_defense
    (loss : StablePublicPositionLoss) (route : loss.route = .administrativeProceeding)
    (h : loss.meetsModeledConstitutionalRoute) : loss.fullDefenseAssuredCertified = true := by
  have conditions : loss.administrativeProceedingCertified = true ∧ loss.fullDefenseAssuredCertified = true := by
    simpa [route] using h.2
  exact conditions.2

theorem performance_stable_position_loss_requires_complementary_law_and_defense
    (loss : StablePublicPositionLoss) (route : loss.route = .periodicPerformanceAssessment)
    (h : loss.meetsModeledConstitutionalRoute) :
    loss.periodicAssessmentUnderComplementaryLawCertified = true ∧ loss.fullDefenseAssuredCertified = true := by
  simpa [route] using h.2

inductive ReturnedPostOccupant where
  | absent
  | notStable
  | stable
  deriving DecidableEq, Repr

inductive StableOccupantDisposition where
  | reconductToOriginalPosition
  | adequateOtherPosition
  | availabilityWithServiceTimeProportionalPay
  | unresolved
  deriving DecidableEq, Repr

structure JudicialReinstatementResponse where
  previouslyStableDismissedServantCertified : Bool
  judicialDismissalInvalidationOperativeCertified : Bool
  dismissedServantReinstated : Bool
  currentOccupant : ReturnedPostOccupant
  stableOccupantDisposition : StableOccupantDisposition
  dispositionLegallyQualifiedCertified : Bool
  stableOccupantIndemnityMerelyForDisplacementClaimed : Bool
  deriving DecidableEq, Repr

def JudicialReinstatementResponse.meetsArt41Paragraph2 (response : JudicialReinstatementResponse) : Prop :=
  (response.previouslyStableDismissedServantCertified = true ∧ response.judicialDismissalInvalidationOperativeCertified = true) →
    response.dismissedServantReinstated = true ∧
      (response.currentOccupant = .stable → response.stableOccupantDisposition ≠ .unresolved ∧
        response.dispositionLegallyQualifiedCertified = true ∧
        response.stableOccupantIndemnityMerelyForDisplacementClaimed = false)

instance (response : JudicialReinstatementResponse) : Decidable response.meetsArt41Paragraph2 := by
  unfold JudicialReinstatementResponse.meetsArt41Paragraph2; infer_instance

theorem qualified_judicial_dismissal_invalidation_requires_reinstatement
    (response : JudicialReinstatementResponse)
    (stable : response.previouslyStableDismissedServantCertified = true)
    (invalidated : response.judicialDismissalInvalidationOperativeCertified = true)
    (h : response.meetsArt41Paragraph2) : response.dismissedServantReinstated = true :=
  (h ⟨stable, invalidated⟩).1

theorem stable_current_occupant_does_not_block_reinstatement
    (response : JudicialReinstatementResponse)
    (stable : response.previouslyStableDismissedServantCertified = true)
    (invalidated : response.judicialDismissalInvalidationOperativeCertified = true)
    (occupant : response.currentOccupant = .stable)
    (h : response.meetsArt41Paragraph2) :
    response.dismissedServantReinstated = true ∧ response.stableOccupantDisposition ≠ .unresolved :=
  ⟨(h ⟨stable, invalidated⟩).1, ((h ⟨stable, invalidated⟩).2 occupant).1⟩

def stablePositionAvailabilityMeetsArt41Paragraph3
    (stableHolderCertified positionExtinguishedCertified positionUnnecessaryDeclaredCertified
      adequateOtherPositionReusePendingCertified placedInAvailability serviceTimeProportionalRemunerationUnderLawCertified : Bool) : Prop :=
  (stableHolderCertified = true ∧ (positionExtinguishedCertified = true ∨ positionUnnecessaryDeclaredCertified = true) ∧
    adequateOtherPositionReusePendingCertified = true) →
      placedInAvailability = true ∧ serviceTimeProportionalRemunerationUnderLawCertified = true

instance (stable abolished unnecessary pending available pay : Bool) :
    Decidable (stablePositionAvailabilityMeetsArt41Paragraph3 stable abolished unnecessary pending available pay) := by
  unfold stablePositionAvailabilityMeetsArt41Paragraph3; infer_instance

theorem abolished_stable_position_awaiting_reuse_requires_paid_availability :
    ¬ stablePositionAvailabilityMeetsArt41Paragraph3 true true false true false true := by decide

structure PublicServiceReadaptation where
  effectivePositionHolderCertified : Bool
  physicalOrMentalLimitationPersistsCertified : Bool
  destinationDutiesAndResponsibilitiesCompatibleCertified : Bool
  requiredProfessionalQualificationHeldCertified : Bool
  requiredSchoolingLevelHeldCertified : Bool
  originalPositionRemuneration : Nat
  remunerationMaintainedForReadaptation : Nat
  remunerationComparisonLegallyQualifiedCertified : Bool
  deriving DecidableEq, Repr

def PublicServiceReadaptation.meetsArt37Paragraph13 (readaptation : PublicServiceReadaptation) : Prop :=
  readaptation.effectivePositionHolderCertified = true ∧ readaptation.physicalOrMentalLimitationPersistsCertified = true ∧
  readaptation.destinationDutiesAndResponsibilitiesCompatibleCertified = true ∧
  readaptation.requiredProfessionalQualificationHeldCertified = true ∧ readaptation.requiredSchoolingLevelHeldCertified = true ∧
  readaptation.remunerationComparisonLegallyQualifiedCertified = true ∧
  readaptation.remunerationMaintainedForReadaptation = readaptation.originalPositionRemuneration

instance (readaptation : PublicServiceReadaptation) : Decidable readaptation.meetsArt37Paragraph13 := by
  unfold PublicServiceReadaptation.meetsArt37Paragraph13; infer_instance

theorem compatible_readaptation_does_not_waive_destination_schooling
    (readaptation : PublicServiceReadaptation) :
    ¬ ({ readaptation with requiredSchoolingLevelHeldCertified := false }).meetsArt37Paragraph13 := by
  simp [PublicServiceReadaptation.meetsArt37Paragraph13]

theorem readaptation_preserves_original_position_remuneration
    (readaptation : PublicServiceReadaptation) (h : readaptation.meetsArt37Paragraph13) :
    readaptation.remunerationMaintainedForReadaptation = readaptation.originalPositionRemuneration := h.2.2.2.2.2.2

end Leis.Constitution
