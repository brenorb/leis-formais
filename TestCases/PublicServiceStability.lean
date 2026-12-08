import Leis

namespace Leis.Tests.PublicServiceStability
open Constitution

def acquisition : PublicServiceStabilityAcquisition := ⟨true, 3, true, true, true⟩
example : acquisition.meetsArt41CaputAndParagraph4 := by decide
example : ¬ ({ acquisition with completeCivilYearsOfEffectiveExercise := 2 }).meetsArt41CaputAndParagraph4 := by decide
example : ¬ ({ acquisition with specialPerformanceAssessmentSatisfiedCertified := false }).meetsArt41CaputAndParagraph4 := by decide
example : ¬ ({ acquisition with assessmentByCommissionInstitutedForThatPurposeCertified := false }).meetsArt41CaputAndParagraph4 := by decide
example : ¬ ({ acquisition with appointedToEffectivePositionThroughCompetitionCertified := false }).meetsArt41CaputAndParagraph4 := by decide
example : ¬ ({ acquisition with effectiveExerciseComputationLegallyQualifiedCertified := false }).meetsArt41CaputAndParagraph4 := by decide
example : ({ acquisition with completeCivilYearsOfEffectiveExercise := 4 }).meetsArt41CaputAndParagraph4 := by decide

def judicialLoss : StablePublicPositionLoss := ⟨.finalJudicialJudgment, true, true, false, false, false, false⟩
def administrativeLoss : StablePublicPositionLoss := ⟨.administrativeProceeding, true, false, true, true, false, false⟩
def periodicLoss : StablePublicPositionLoss := ⟨.periodicPerformanceAssessment, true, false, false, true, true, false⟩
example : judicialLoss.meetsModeledConstitutionalRoute := by decide
example : ¬ ({ judicialLoss with judgmentFinalCertified := false }).meetsModeledConstitutionalRoute := by decide
example : administrativeLoss.meetsModeledConstitutionalRoute := by decide
example : ¬ ({ administrativeLoss with fullDefenseAssuredCertified := false }).meetsModeledConstitutionalRoute := by decide
example : ¬ ({ administrativeLoss with administrativeProceedingCertified := false }).meetsModeledConstitutionalRoute := by decide
example : periodicLoss.meetsModeledConstitutionalRoute := by decide
example : ¬ ({ periodicLoss with periodicAssessmentUnderComplementaryLawCertified := false }).meetsModeledConstitutionalRoute := by decide
example : ¬ ({ periodicLoss with fullDefenseAssuredCertified := false }).meetsModeledConstitutionalRoute := by decide
example : ¬ ({ periodicLoss with lossGroundAndProcedureLegallyQualifiedCertified := false }).meetsModeledConstitutionalRoute := by decide
example : (StablePublicPositionLoss.mk .separateArticle169ExpenditureRoute true false false false false true).meetsModeledConstitutionalRoute := by decide
example : ¬ (StablePublicPositionLoss.mk .separateArticle169ExpenditureRoute true false false false false false).meetsModeledConstitutionalRoute := by decide

def reinstatement : JudicialReinstatementResponse := ⟨true, true, true, .stable, .reconductToOriginalPosition, true, false⟩
example : reinstatement.meetsArt41Paragraph2 := by decide
example : ({ reinstatement with stableOccupantDisposition := .adequateOtherPosition }).meetsArt41Paragraph2 := by decide
example : ({ reinstatement with stableOccupantDisposition := .availabilityWithServiceTimeProportionalPay }).meetsArt41Paragraph2 := by decide
example : ¬ ({ reinstatement with stableOccupantDisposition := .unresolved }).meetsArt41Paragraph2 := by decide
example : ¬ ({ reinstatement with dismissedServantReinstated := false }).meetsArt41Paragraph2 := by decide
example : ¬ ({ reinstatement with stableOccupantIndemnityMerelyForDisplacementClaimed := true }).meetsArt41Paragraph2 := by decide
example : ¬ ({ reinstatement with dispositionLegallyQualifiedCertified := false }).meetsArt41Paragraph2 := by decide
example : (JudicialReinstatementResponse.mk true true true .absent .unresolved false false).meetsArt41Paragraph2 := by decide
example : stablePositionAvailabilityMeetsArt41Paragraph3 true true false true true true := by decide
example : stablePositionAvailabilityMeetsArt41Paragraph3 true false true true true true := by decide
example : ¬ stablePositionAvailabilityMeetsArt41Paragraph3 true true false true false true := by decide
example : ¬ stablePositionAvailabilityMeetsArt41Paragraph3 true true false true true false := by decide

def readaptation : PublicServiceReadaptation := ⟨true, true, true, true, true, 100, 100, true⟩
example : readaptation.meetsArt37Paragraph13 := by decide
example : ¬ ({ readaptation with remunerationMaintainedForReadaptation := 90 }).meetsArt37Paragraph13 := by decide
example : ¬ ({ readaptation with requiredSchoolingLevelHeldCertified := false }).meetsArt37Paragraph13 := by decide
example : ¬ ({ readaptation with requiredProfessionalQualificationHeldCertified := false }).meetsArt37Paragraph13 := by decide
example : ¬ ({ readaptation with destinationDutiesAndResponsibilitiesCompatibleCertified := false }).meetsArt37Paragraph13 := by decide
example : ¬ ({ readaptation with effectivePositionHolderCertified := false }).meetsArt37Paragraph13 := by decide
example : ¬ ({ readaptation with physicalOrMentalLimitationPersistsCertified := false }).meetsArt37Paragraph13 := by decide
example : ¬ ({ readaptation with remunerationComparisonLegallyQualifiedCertified := false }).meetsArt37Paragraph13 := by decide

end Leis.Tests.PublicServiceStability
