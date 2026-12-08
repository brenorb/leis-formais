import Leis

namespace Leis.Tests.DisabilityPublicAccess
open Constitution

def policy : DisabilityReservationPolicy := ⟨1, 20, true, true⟩
def allocation : DisabilityQuotaAllocation := ⟨policy, List.range 20, [0], 1, 4, true⟩
example : policy.meetsArt37VIIIFramework := by decide
example : ¬ (DisabilityReservationPolicy.mk 0 20 true true).meetsArt37VIIIFramework := by decide
example : ¬ (DisabilityReservationPolicy.mk 21 20 true true).meetsArt37VIIIFramework := by decide
example : ¬ ({ policy with admissionCriteriaDefinedByApplicableLawCertified := false }).meetsArt37VIIIFramework := by decide
example : allocation.meetsQualifiedArt37VIIIAllocationRecut := by decide
example : ¬ ({ allocation with reservedPositionOrEmploymentIdentities := [] }).meetsQualifiedArt37VIIIAllocationRecut := by decide
example : ¬ ({ allocation with reservedPositionOrEmploymentIdentities := [0, 0] }).meetsQualifiedArt37VIIIAllocationRecut := by decide
example : ¬ ({ allocation with reservedPositionOrEmploymentIdentities := [20] }).meetsQualifiedArt37VIIIAllocationRecut := by decide
example : ¬ ({ allocation with reservedPositionOrEmploymentIdentities := [0, 1, 2, 3, 4] }).meetsQualifiedArt37VIIIAllocationRecut := by decide
example : ¬ ({ allocation with calculationUnitBoundsAndRoundingFaithfullyDerivedUnderLawCertified := false }).meetsQualifiedArt37VIIIAllocationRecut := by decide
example : (DisabilityQuotaAllocation.mk policy [0] [] 0 0 true).meetsQualifiedArt37VIIIAllocationRecut := by decide

def physicalTest : DisabledCandidatePhysicalTestAssessment := ⟨true, true, true, true, false, false⟩
example : physicalTest.meetsModeledAdi6476 := by decide
example : ¬ ({ physicalTest with reasonableAccommodationAssured := false }).meetsModeledAdi6476 := by decide
example : ¬ ({ physicalTest with ownAssistiveTechnologyOptionPreservedCertified := false }).meetsModeledAdi6476 := by decide
example : ¬ ({ physicalTest with samePhysicalApprovalCriteriaImposed := true }).meetsModeledAdi6476 := by decide
example : ({ physicalTest with
    samePhysicalApprovalCriteriaImposed := true
    identicalCriteriaIndispensableForSpecificPostFunctionsCertified := true }).meetsModeledAdi6476 := by decide
example : ¬ ({ physicalTest with candidatePostAndAdi6476ScopeQualifiedCertified := false }).meetsModeledAdi6476 := by decide

end Leis.Tests.DisabilityPublicAccess
