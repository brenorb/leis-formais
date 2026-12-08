import Leis

namespace Leis.Tests.SocialCollectiveRights

open Constitution

example : socialRightsCatalogRecognizedUnderArt6 (fun _ => true) := by decide
example : ¬ socialRightsCatalogRecognizedUnderArt6 (fun right => right != .housing) := by decide
example : familyIncomeTargetScopeUnderArt6 true true := by decide
example : ¬ familyIncomeTargetScopeUnderArt6 true false := by decide
example : familyIncomeProgramMeetsArt6SoleParagraph ⟨true, true, true, true⟩ := by decide
example : ¬ familyIncomeProgramMeetsArt6SoleParagraph ⟨true, false, true, true⟩ := by decide
example : ¬ familyIncomeProgramMeetsArt6SoleParagraph ⟨true, true, false, true⟩ := by decide
example : unionInstitutionalRegimeMeetsArt8IAndII ⟨false, true, false, true, false⟩ := by decide
example : ¬ unionInstitutionalRegimeMeetsArt8IAndII ⟨true, true, false, true, false⟩ := by decide
example : ¬ unionInstitutionalRegimeMeetsArt8IAndII ⟨false, true, false, false, false⟩ := by decide
example : ¬ unionInstitutionalRegimeMeetsArt8IAndII ⟨false, true, false, true, true⟩ := by decide
example : unionCategoryDefenseScopeUnderArt8III ⟨true, false⟩ := by decide
example : unionMembershipRuleMeetsArt8V false false := by decide
example : ¬ unionMembershipRuleMeetsArt8V true false := by decide
example : ¬ unionMembershipRuleMeetsArt8V false true := by decide
example : retiredUnionMemberTreatmentMeetsArt8VII true true true true := by decide
example : ¬ retiredUnionMemberTreatmentMeetsArt8VII true true false true := by decide

def timeline : UnionProtectionTimeline := ⟨10, 20, 100, 200, by decide, by decide, by decide⟩

example : ¬ unionDismissalBarUnderArt8VIII timeline 9 .elected true false := by decide
example : unionDismissalBarUnderArt8VIII timeline 10 .notElected true false := by decide
example : unionDismissalBarUnderArt8VIII timeline 19 .notElected true false := by decide
example : ¬ unionDismissalBarUnderArt8VIII timeline 20 .notElected true false := by decide
example : unionDismissalBarUnderArt8VIII timeline 20 .elected true false := by decide
example : unionDismissalBarUnderArt8VIII timeline 200 .electedAlternate true false := by decide
example : ¬ unionDismissalBarUnderArt8VIII timeline 201 .electedAlternate true false := by decide
example : ¬ unionDismissalBarUnderArt8VIII timeline 100 .elected true true := by decide

example : strikeExerciseMeetsModeledArt9 ⟨true, true, false, false, false⟩ := by decide
example : ¬ strikeExerciseMeetsModeledArt9 ⟨true, true, true, false, true⟩ := by decide
example : strikeExerciseMeetsModeledArt9 ⟨true, true, true, true, false⟩ := by decide
example : ¬ strikeExerciseMeetsModeledArt9 ⟨false, true, false, true, true⟩ := by decide
example : ¬ strikeAbuseLiabilityPrerequisitesUnderArt9Paragraph2 true true false := by decide
example : publicCollegiateParticipationMeetsArt10 true true true true := by decide
example : ¬ publicCollegiateParticipationMeetsArt10 true true true false := by decide
example : ¬ publicCollegiateParticipationMeetsArt10 true true false true := by decide
example : companyRepresentationMeetsArt11 200 false false := by decide
example : ¬ companyRepresentationMeetsArt11 201 false true := by decide
example : companyRepresentationMeetsArt11 201 true true := by decide
example : ¬ companyRepresentationMeetsArt11 201 true false := by decide

end Leis.Tests.SocialCollectiveRights
