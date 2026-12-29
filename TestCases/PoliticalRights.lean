import Leis

namespace Leis.Tests.PoliticalRights

open Constitution

def person (age : Nat) : ElectoralPerson := ⟨.brazilianNative, age, true, false, true⟩
def candidate (age : Nat) : CandidateConditions := ⟨person age, true, true, true, true⟩

example : votingDutyUnderArt14 (person 15) = .unavailableUnderModeledConditions := by decide
example : votingDutyUnderArt14 (person 16) = .optional := by decide
example : votingDutyUnderArt14 (person 17) = .optional := by decide
example : votingDutyUnderArt14 (person 18) = .mandatory := by decide
example : votingDutyUnderArt14 (person 69) = .mandatory := by decide
example : votingDutyUnderArt14 (person 70) = .optional := by decide
example : votingDutyUnderArt14 { person 30 with literate := false } = .optional := by decide
example : votingDutyUnderArt14 { person 30 with conscriptDuringMandatoryService := true } =
    .unavailableUnderModeledConditions := by decide
example : votingDutyUnderArt14 { person 30 with nationality := .foreignWithoutParity } =
    .unavailableUnderModeledConditions := by decide
example : votingDutyUnderArt14 { person 30 with nationality := .portuguesePoliticalParityCertified } =
    .mandatory := by decide

example : ¬ candidateEligibilityMeetsModeledConditions .president (candidate 34) := by decide
example : candidateEligibilityMeetsModeledConditions .president (candidate 35) := by decide
example : ¬ candidateEligibilityMeetsModeledConditions .governor (candidate 29) := by decide
example : candidateEligibilityMeetsModeledConditions .governor (candidate 30) := by decide
example : ¬ candidateEligibilityMeetsModeledConditions .federalDeputy (candidate 20) := by decide
example : candidateEligibilityMeetsModeledConditions .federalDeputy (candidate 21) := by decide
example : ¬ candidateEligibilityMeetsModeledConditions .councilor (candidate 17) := by decide
example : candidateEligibilityMeetsModeledConditions .councilor (candidate 18) := by decide
example : ¬ candidateEligibilityMeetsModeledConditions .president
    { candidate 35 with person := { person 35 with nationality := .brazilianNaturalized } } := by decide
example : candidateEligibilityMeetsModeledConditions .senator
    { candidate 35 with person := { person 35 with nationality := .brazilianNaturalized } } := by decide
example : ¬ candidateEligibilityMeetsModeledConditions .federalDeputy
    { candidate 35 with electorallyEnrolled := false } := by decide
example : ¬ candidateEligibilityMeetsModeledConditions .federalDeputy
    { candidate 35 with person := { person 35 with literate := false } } := by decide

example : executiveHeadNextTermMeetsArt14Paragraph5 1 := by decide
example : ¬ executiveHeadNextTermMeetsArt14Paragraph5 2 := by decide
example : ¬ executiveResignationMeetsArt14Paragraph6 true true true 5 := by decide
example : executiveResignationMeetsArt14Paragraph6 true true true 6 := by decide
example : ¬ executiveResignationMeetsArt14Paragraph6 true true false 12 := by decide
example : executiveResignationMeetsArt14Paragraph6 true false false 0 := by decide
example : familyIneligibilityTriggeredUnderArt14Paragraph7 ⟨.spouse, true, true, false, false⟩ := by decide
example : ¬ familyIneligibilityTriggeredUnderArt14Paragraph7 ⟨.spouse, true, true, true, true⟩ := by decide
example : familyIneligibilityTriggeredUnderArt14Paragraph7 ⟨.relative 2, true, true, false, false⟩ := by decide
example : ¬ familyIneligibilityTriggeredUnderArt14Paragraph7 ⟨.relative 3, true, true, false, false⟩ := by decide
example : ¬ familyIneligibilityTriggeredUnderArt14Paragraph7 ⟨.spouse, false, true, false, false⟩ := by decide
example : electoralMandateChallengeMeetsArt14Paragraph10 ⟨15⟩ false true false := by decide
example : ¬ electoralMandateChallengeMeetsArt14Paragraph10 ⟨16⟩ false true false := by decide
example : ¬ electoralMandateChallengeMeetsArt14Paragraph10 ⟨15⟩ false false false := by decide

example : ¬ politicalRightsRestrictionMeetsModeledArt15 .cassation
    ⟨true, true, true, true, true, true, true⟩ := by decide
example : politicalRightsRestrictionMeetsModeledArt15 .suspension
    ⟨false, false, true, true, false, false, false⟩ := by decide
example : ¬ politicalRightsRestrictionMeetsModeledArt15 .suspension
    ⟨false, false, false, true, false, false, false⟩ := by decide
example : ¬ politicalRightsRestrictionMeetsModeledArt15 .suspension
    ⟨false, false, true, false, false, false, false⟩ := by decide
example : ¬ politicalRightsRestrictionMeetsModeledArt15 .loss
    ⟨false, false, false, false, false, false, true⟩ := by decide

example : electoralProcessLawInForceUnderArt16 ⟨10, 20, true⟩ 10 := by decide
example : ¬ electoralProcessLawApplicationMeetsArt16 ⟨10, 20, true⟩ := by decide
example : electoralProcessLawApplicationMeetsArt16 ⟨10, 500, false⟩ := by decide
example : ¬ electoralProcessLawApplicationMeetsArt16 ⟨10, 9, false⟩ := by decide

private def noOtherGround : PoliticalRightsRestrictionFacts :=
  ⟨false, false, false, false, false, false, false⟩

example : politicalRightsRestrictionAfterEC142 .suspension noOtherGround true true := by decide
example : ¬ politicalRightsRestrictionAfterEC142 .suspension noOtherGround true false := by decide
example : ¬ politicalRightsRestrictionAfterEC142 .suspension noOtherGround false true := by decide
example : ¬ politicalRightsRestrictionAfterEC142 .loss noOtherGround true true := by decide
example : ¬ politicalRightsRestrictionAfterEC142 .cassation noOtherGround true true := by decide
example : politicalRightsRestrictionAfterEC142 .suspension
    ⟨false, false, true, true, false, false, false⟩ true false := by decide

end Leis.Tests.PoliticalRights
