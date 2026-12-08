import Leis

namespace Leis.Tests.AdministrativeImprobity
open Constitution

def finding : CurrentImprobityFinding := ⟨.treasuryLossArticle10, .dolusToUnlawfulResultEstablished, true, true, true, true⟩
def execution : ImprobitySanctionExecution := ⟨finding, .politicalRightsSuspension, true, true, true⟩
example : finding.meetsModeledCurrentLiaLiability := by decide
example : ¬ ({ finding with subjectiveState := .negligenceOnly }).meetsModeledCurrentLiaLiability := by decide
example : ¬ ({ finding with subjectiveState := .mereVoluntaryConduct }).meetsModeledCurrentLiaLiability := by decide
example : ¬ ({ finding with allObjectiveStatutoryConductAndResultElementsEstablishedCertified := false }).meetsModeledCurrentLiaLiability := by decide
example : ¬ ({ finding with effectiveTreasuryDamageProvedCertified := false }).meetsModeledCurrentLiaLiability := by decide
example : ({ finding with
    actClass := .principlesArticle11
    effectiveTreasuryDamageProvedCertified := false }).meetsModeledCurrentLiaLiability := by decide
example : execution.meetsModeledEffectiveConsequence := by decide
example : ({ execution with sanction := .publicFunctionLoss }).meetsModeledEffectiveConsequence := by decide
example : ¬ ({ execution with condemnatoryJudgmentFinalCertified := false }).meetsModeledEffectiveConsequence := by decide
example : ¬ ({ execution with individualizedLegalGradingAndScopeQualifiedCertified := false }).meetsModeledEffectiveConsequence := by decide
example : ¬ ({ execution with finding := { finding with actClass := .principlesArticle11 } }).meetsModeledEffectiveConsequence := by decide
example : applicableCriminalActionPreservedUnderArt37Paragraph4 true false := by decide
example : ¬ applicableCriminalActionPreservedUnderArt37Paragraph4 true true := by decide

def measure : ImprobityProvisionalAssetMeasure := ⟨true, true, true, true, true, 100, 200, [⟨1, 40, true⟩, ⟨2, 60, true⟩]⟩
example : measure.meetsModeledArt37Paragraph4AssetRecut := by decide
example : ¬ ({ measure with frozenOwnerAmounts := [⟨1, 80, true⟩, ⟨2, 80, true⟩] }).meetsModeledArt37Paragraph4AssetRecut := by decide
example : ¬ ({ measure with frozenOwnerAmounts := [⟨1, 40, true⟩, ⟨1, 60, true⟩] }).meetsModeledArt37Paragraph4AssetRecut := by decide
example : ¬ ({ measure with frozenOwnerAmounts := [⟨1, 40, false⟩] }).meetsModeledArt37Paragraph4AssetRecut := by decide
example : ¬ ({ measure with concreteDangerOrRiskToUsefulResultDemonstratedCertified := false }).meetsModeledArt37Paragraph4AssetRecut := by decide
example : ¬ ({ measure with adversarialGuaranteesOrQualifiedStatutoryExceptionMetCertified := false }).meetsModeledArt37Paragraph4AssetRecut := by decide
example : ¬ ({ measure with completeOwnersAndMeasuresOfSameCaseAndLegalMaximumQualifiedCertified := false }).meetsModeledArt37Paragraph4AssetRecut := by decide
example : ({ measure with prospectiveCivilFine := 10000 }).meetsModeledArt37Paragraph4AssetRecut := by decide

example : (SameFactsTreasuryRestitutionAccounting.mk true 100 20 30 10 40).meetsLiaArticle12Paragraph6Recut := by decide
example : ¬ (SameFactsTreasuryRestitutionAccounting.mk true 100 20 30 10 100).meetsLiaArticle12Paragraph6Recut := by decide
example : (SameFactsTreasuryRestitutionAccounting.mk true 100 20 30 50 0).meetsLiaArticle12Paragraph6Recut := by decide
example : (SameFactsTreasuryRestitutionAccounting.mk true 100 100 30 10 0).meetsLiaArticle12Paragraph6Recut := by decide

def claim : PublicTreasuryPrescriptionAssessment := ⟨.restitutionFoundedOnDolusTypifiedInLia, true, true, false⟩
example : claim.classification = .imprescriptibleUnderTema897 := by decide
example : ({ claim with priorFinalImprobityConvictionExists := true }).classification = .imprescriptibleUnderTema897 := by decide
example : ({ claim with dolusAndLiaTypificationFoundationEstablishedCertified := false }).classification = .notEstablishedByThisModel := by decide
example : ({ claim with kind := .ordinaryCivilTortRestitutionUnderTema666 }).classification = .subjectToApplicableLimitationRules := by decide
example : ({ claim with kind := .debtExecutionOfAccountsCourtTitleUnderTema899 }).classification = .subjectToApplicableLimitationRules := by decide
example : ({ claim with kind := .ordinaryImprobityPunitiveSanctions }).classification = .subjectToApplicableLimitationRules := by decide
example : ({ claim with kind := .other }).classification = .notEstablishedByThisModel := by decide
example : ({ claim with claimNatureAndTemporalCaseLegallyQualifiedCertified := false }).classification = .notEstablishedByThisModel := by decide

example : improbityReformTreatmentMeetsTema1199 .oldNegligentActWithProtectedFinalJudgmentOrExecution
    .preserveJudgmentAgainstAutomaticUndoByCulpaRepealAlone true := by decide
example : ¬ improbityReformTreatmentMeetsTema1199 .oldNegligentActWithProtectedFinalJudgmentOrExecution
    .automaticallyUndoJudgmentSolelyByCulpaRepeal true := by decide
example : improbityReformTreatmentMeetsTema1199 .oldNegligentActPendingWithoutProtectedFinalJudgment
    .judiciallyReassessPossibleDolusInPendingCase true := by decide
example : improbityReformTreatmentMeetsTema1199 .actUnderNewRegime .applyNewDolusRegime true := by decide
example : newImprobityPrescriptionMarkerMeetsTema1199 true 100 100 := by decide
example : ¬ newImprobityPrescriptionMarkerMeetsTema1199 true 100 99 := by decide

end Leis.Tests.AdministrativeImprobity
