import Leis

namespace Leis.Tests.PublicServiceTransitions
open Constitution

example : comparableBranchWagesMeetArt37XII true 100 100 := by decide
example : ¬ comparableBranchWagesMeetArt37XII true 101 100 := by decide
example : ¬ comparableBranchWagesMeetArt37XII false 90 100 := by decide
def access : PrivilegedPublicInformationAccess := ⟨true, true, true, true, true⟩
example : access.meetsArt37Paragraph7Recut := by decide
example : ¬ ({ access with restrictionsDefinedByApplicableLawCertified := false }).meetsArt37Paragraph7Recut := by decide
example : ¬ ({ access with applicableRequirementsAndRestrictionsMetCertified := false }).meetsArt37Paragraph7Recut := by decide

def retirement : RetirementBondTerminationCase := ⟨.generalSocialSecurity, 110, 100, true, true,
  [⟨1, true, true⟩, ⟨2, true, false⟩, ⟨3, false, true⟩]⟩
example : retirement.terminationRequiredUnderArt37Paragraph14 1 := by decide
example : ¬ retirement.terminationRequiredUnderArt37Paragraph14 2 := by decide
example : ¬ retirement.terminationRequiredUnderArt37Paragraph14 3 := by decide
example : retirementBondResponseMeetsArt37Paragraph14 retirement [1] := by decide
example : ¬ retirementBondResponseMeetsArt37Paragraph14 retirement [] := by decide
example : ¬ retirementBondResponseMeetsArt37Paragraph14 retirement [1, 2] := by decide
example : ¬ retirementBondResponseMeetsArt37Paragraph14 retirement [1, 99] := by decide
example : ¬ retirementBondResponseMeetsArt37Paragraph14 retirement [1, 1] := by decide
example : retirementBondResponseMeetsArt37Paragraph14 { retirement with benefitGrantCivilOrderIndex := 100 } [] := by decide
example : ¬ retirementBondResponseMeetsArt37Paragraph14 { retirement with benefitGrantCivilOrderIndex := 100 } [1] := by decide
example : retirementBondResponseMeetsArt37Paragraph14 { retirement with contributionOrigins := [⟨3, false, true⟩] } [] := by decide
example : retirementBondResponseMeetsArt37Paragraph14 { retirement with paragraph14OtherTemporalIncidenceConditionsMetCertified := false } [] := by decide
example : ¬ retirementBondResponseMeetsArt37Paragraph14 { retirement with grantedBenefitOriginsAndTemporalFactsQualifiedCertified := false } [] := by decide

def supplement : PublicPensionSupplement := ⟨true, false, 110, 100, .article40Paragraphs14To16ComplementaryRegime, true, true⟩
example : supplement.meetsArt37Paragraph15AndEC103Article7Recut := by decide
example : ({ supplement with basis := .lawExtinguishingOwnPensionRegime }).meetsArt37Paragraph15AndEC103Article7Recut := by decide
example : ¬ ({ supplement with basis := .other }).meetsArt37Paragraph15AndEC103Article7Recut := by decide
example : ¬ ({ supplement with basisConcreteLegalConditionsMetCertified := false }).meetsArt37Paragraph15AndEC103Article7Recut := by decide
example : ({ supplement with
    supplementAlreadyGrantedCertified := true
    supplementGrantCivilOrderIndex := 100
    basis := .other
    basisConcreteLegalConditionsMetCertified := false }).meetsArt37Paragraph15AndEC103Article7Recut := by decide
example : ¬ ({ supplement with
    supplementAlreadyGrantedCertified := false
    supplementGrantCivilOrderIndex := 99
    basis := .other }).meetsArt37Paragraph15AndEC103Article7Recut := by decide
example : ¬ ({ supplement with
    supplementAlreadyGrantedCertified := true
    supplementGrantCivilOrderIndex := 101
    basis := .other }).meetsArt37Paragraph15AndEC103Article7Recut := by decide
example : ¬ ({ supplement with entitlementAndOtherApplicableConditionsLegallyEstablishedCertified := false }).meetsArt37Paragraph15AndEC103Article7Recut := by decide

end Leis.Tests.PublicServiceTransitions
