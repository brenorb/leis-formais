import Std

/-!
Art. 37 VIII e recortes da ADI 6476. Percentual, unidade de cálculo,
arredondamento, critérios de admissão e adaptações devidas exigem qualificação
legal externa. Nenhum percentual infraconstitucional é atribuído à CF.
-/
namespace Leis.Constitution

structure DisabilityReservationPolicy where
  percentageNumerator : Nat
  percentageDenominator : Nat
  percentageEstablishedByApplicableLawCertified : Bool
  admissionCriteriaDefinedByApplicableLawCertified : Bool
  deriving DecidableEq, Repr

def DisabilityReservationPolicy.meetsArt37VIIIFramework (policy : DisabilityReservationPolicy) : Prop :=
  policy.percentageEstablishedByApplicableLawCertified = true ∧ policy.admissionCriteriaDefinedByApplicableLawCertified = true ∧
  0 < policy.percentageNumerator ∧ policy.percentageNumerator ≤ policy.percentageDenominator

instance (policy : DisabilityReservationPolicy) : Decidable policy.meetsArt37VIIIFramework := by
  unfold DisabilityReservationPolicy.meetsArt37VIIIFramework; infer_instance

structure DisabilityQuotaAllocation where
  policy : DisabilityReservationPolicy
  allPositionOrEmploymentIdentities : List Nat
  reservedPositionOrEmploymentIdentities : List Nat
  minimumReservedSlotsUnderLaw : Nat
  maximumReservedSlotsUnderLaw : Nat
  calculationUnitBoundsAndRoundingFaithfullyDerivedUnderLawCertified : Bool
  deriving DecidableEq, Repr

def DisabilityQuotaAllocation.meetsQualifiedArt37VIIIAllocationRecut (allocation : DisabilityQuotaAllocation) : Prop :=
  allocation.policy.meetsArt37VIIIFramework ∧
  allocation.calculationUnitBoundsAndRoundingFaithfullyDerivedUnderLawCertified = true ∧
  allocation.allPositionOrEmploymentIdentities.Nodup ∧ allocation.reservedPositionOrEmploymentIdentities.Nodup ∧
  (∀ identity ∈ allocation.reservedPositionOrEmploymentIdentities, identity ∈ allocation.allPositionOrEmploymentIdentities) ∧
  allocation.minimumReservedSlotsUnderLaw ≤ allocation.reservedPositionOrEmploymentIdentities.length ∧
  allocation.reservedPositionOrEmploymentIdentities.length ≤ allocation.maximumReservedSlotsUnderLaw ∧
  allocation.maximumReservedSlotsUnderLaw ≤ allocation.allPositionOrEmploymentIdentities.length

instance (allocation : DisabilityQuotaAllocation) : Decidable allocation.meetsQualifiedArt37VIIIAllocationRecut := by
  unfold DisabilityQuotaAllocation.meetsQualifiedArt37VIIIAllocationRecut; infer_instance

theorem reserved_disability_slot_must_belong_to_calculation_unit
    (allocation : DisabilityQuotaAllocation) (identity : Nat)
    (reserved : identity ∈ allocation.reservedPositionOrEmploymentIdentities)
    (h : allocation.meetsQualifiedArt37VIIIAllocationRecut) : identity ∈ allocation.allPositionOrEmploymentIdentities :=
  h.2.2.2.2.1 identity reserved

theorem disability_reserved_count_cannot_exceed_qualified_total
    (allocation : DisabilityQuotaAllocation) (h : allocation.meetsQualifiedArt37VIIIAllocationRecut) :
    allocation.reservedPositionOrEmploymentIdentities.length ≤ allocation.allPositionOrEmploymentIdentities.length :=
  Nat.le_trans h.2.2.2.2.2.2.1 h.2.2.2.2.2.2.2

theorem positive_legal_reservation_minimum_cannot_be_met_by_empty_reserved_list
    (allocation : DisabilityQuotaAllocation) (positive : 0 < allocation.minimumReservedSlotsUnderLaw)
    (empty : allocation.reservedPositionOrEmploymentIdentities = []) :
    ¬ allocation.meetsQualifiedArt37VIIIAllocationRecut := by
  intro h
  have minimum := h.2.2.2.2.2.1
  simp [empty] at minimum
  omega

structure DisabledCandidatePhysicalTestAssessment where
  candidatePostAndAdi6476ScopeQualifiedCertified : Bool
  reasonableAccommodationLegallyDueCertified : Bool
  reasonableAccommodationAssured : Bool
  ownAssistiveTechnologyOptionPreservedCertified : Bool
  samePhysicalApprovalCriteriaImposed : Bool
  identicalCriteriaIndispensableForSpecificPostFunctionsCertified : Bool
  deriving DecidableEq, Repr

def DisabledCandidatePhysicalTestAssessment.meetsModeledAdi6476
    (assessment : DisabledCandidatePhysicalTestAssessment) : Prop :=
  assessment.candidatePostAndAdi6476ScopeQualifiedCertified = true ∧
  (assessment.reasonableAccommodationLegallyDueCertified = true → assessment.reasonableAccommodationAssured = true) ∧
  assessment.ownAssistiveTechnologyOptionPreservedCertified = true ∧
  (assessment.samePhysicalApprovalCriteriaImposed = true →
    assessment.identicalCriteriaIndispensableForSpecificPostFunctionsCertified = true)

instance (assessment : DisabledCandidatePhysicalTestAssessment) : Decidable assessment.meetsModeledAdi6476 := by
  unfold DisabledCandidatePhysicalTestAssessment.meetsModeledAdi6476; infer_instance

theorem own_assistive_technology_does_not_waive_due_reasonable_accommodation
    (assessment : DisabledCandidatePhysicalTestAssessment)
    (due : assessment.reasonableAccommodationLegallyDueCertified = true)
    (h : assessment.meetsModeledAdi6476) : assessment.reasonableAccommodationAssured = true := h.2.1 due

theorem identical_physical_criteria_need_specific_functional_indispensability
    (assessment : DisabledCandidatePhysicalTestAssessment) (same : assessment.samePhysicalApprovalCriteriaImposed = true)
    (h : assessment.meetsModeledAdi6476) : assessment.identicalCriteriaIndispensableForSpecificPostFunctionsCertified = true :=
  h.2.2.2 same

end Leis.Constitution
