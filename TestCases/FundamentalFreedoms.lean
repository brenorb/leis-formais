import Leis

namespace Leis.Tests.FundamentalFreedoms
open Constitution

example : compelledConductMeetsArt5II true true := by decide
example : ¬ compelledConductMeetsArt5II true false := by decide
example : compelledConductMeetsArt5II false false := by decide
example : personalTreatmentMeetsArt5III false false false := by decide
example : ¬ personalTreatmentMeetsArt5III true false false := by decide
example : ¬ personalTreatmentMeetsArt5III false true false := by decide
example : ¬ personalTreatmentMeetsArt5III false false true := by decide

def religion : ReligiousFreedomGuarantees := ⟨true, true, true, true, true⟩
example : religion.meetsArt5VI := by decide
example : ¬ ({ religion with freedomOfConscienceAssured := false } : ReligiousFreedomGuarantees).meetsArt5VI := by decide
example : ¬ ({ religion with freedomOfBeliefAssured := false } : ReligiousFreedomGuarantees).meetsArt5VI := by decide
example : ¬ ({ religion with freeExerciseOfWorshipAssured := false } : ReligiousFreedomGuarantees).meetsArt5VI := by decide
example : ¬ ({ religion with worshipPlacesProtectedUnderLawCertified := false } : ReligiousFreedomGuarantees).meetsArt5VI := by decide
example : ¬ ({ religion with liturgiesProtectedUnderLawCertified := false } : ReligiousFreedomGuarantees).meetsArt5VI := by decide
example : collectiveInternmentReligiousAssistanceMeetsArt5VII true true := by decide
example : ¬ collectiveInternmentReligiousAssistanceMeetsArt5VII true false := by decide

example : conscienceBasedRightsDeprivationMeetsArt5VIII ⟨true, true, true, true⟩ true := by decide
example : ¬ conscienceBasedRightsDeprivationMeetsArt5VIII ⟨false, true, true, true⟩ true := by decide
example : ¬ conscienceBasedRightsDeprivationMeetsArt5VIII ⟨true, false, true, true⟩ true := by decide
example : ¬ conscienceBasedRightsDeprivationMeetsArt5VIII ⟨true, true, false, true⟩ true := by decide
example : ¬ conscienceBasedRightsDeprivationMeetsArt5VIII ⟨true, true, true, false⟩ true := by decide
example : conscienceBasedRightsDeprivationMeetsArt5VIII ⟨false, false, false, false⟩ false := by decide

example : expressiveActivityGuaranteeMeetsArt5IX .intellectual true false false := by decide
example : expressiveActivityGuaranteeMeetsArt5IX .artistic true false false := by decide
example : expressiveActivityGuaranteeMeetsArt5IX .scientific true false false := by decide
example : expressiveActivityGuaranteeMeetsArt5IX .communication true false false := by decide
example : ¬ expressiveActivityGuaranteeMeetsArt5IX .scientific true true false := by decide
example : ¬ expressiveActivityGuaranteeMeetsArt5IX .artistic true false true := by decide
example : ¬ expressiveActivityGuaranteeMeetsArt5IX .communication false false false := by decide
example : professionalExerciseMeetsArt5XIII true true := by decide
example : ¬ professionalExerciseMeetsArt5XIII true false := by decide
example : professionalExerciseMeetsArt5XIII false false := by decide
example : movementWithinArt5XVScope .enter true true := by decide
example : movementWithinArt5XVScope .remain true true := by decide
example : movementWithinArt5XVScope .leaveWithOwnProperty true true := by decide
example : ¬ movementWithinArt5XVScope .enter true false := by decide
example : ¬ movementWithinArt5XVScope .leaveWithOwnProperty false true := by decide

example : (AssociationPurposeFacts.mk true false).withinArt5XVIIProtectedScope := by decide
example : ¬ (AssociationPurposeFacts.mk false false).withinArt5XVIIProtectedScope := by decide
example : ¬ (AssociationPurposeFacts.mk true true).withinArt5XVIIProtectedScope := by decide
example : associativeCreationMeetsArt5XVIII .association false false := by decide
example : associativeCreationMeetsArt5XVIII .cooperative false true := by decide
example : ¬ associativeCreationMeetsArt5XVIII .cooperative false false := by decide
example : ¬ associativeCreationMeetsArt5XVIII .association true true := by decide
example : ¬ associativeCreationMeetsArt5XVIII .cooperative true true := by decide
example : associativeOperationMeetsArt5XVIII false := by decide
example : ¬ associativeOperationMeetsArt5XVIII true := by decide
example : associationMembershipFreedomMeetsArt5XX false false := by decide
example : ¬ associationMembershipFreedomMeetsArt5XX true false := by decide
example : ¬ associationMembershipFreedomMeetsArt5XX false true := by decide

end Leis.Tests.FundamentalFreedoms
