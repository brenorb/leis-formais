import Leis

namespace Leis.Tests.PublicRemunerationRules
open Constitution

def law : PublicPayLawAssessment := ⟨.specificLaw, true, true, true, true⟩
def first : PublicAnnualReviewEntry := ⟨1, "marco civil qualificado", ⟨1, 10, by decide⟩⟩
def second : PublicAnnualReviewEntry := ⟨2, "marco civil qualificado", ⟨2, 20, by decide⟩⟩
def batch : PublicAnnualReviewBatch := ⟨law, true, true, [first, second]⟩
example : law.meetsOrdinaryArt37XLawRoute := by decide
example : ¬ ({ law with instrument := .administrativeAct }).meetsOrdinaryArt37XLawRoute := by decide
example : ¬ ({ law with instrument := .budgetLawAlone }).meetsOrdinaryArt37XLawRoute := by decide
example : ¬ ({ law with instrument := .judicialIsonomyIncrease }).meetsOrdinaryArt37XLawRoute := by decide
example : ¬ ({ law with applicableReservedInitiativePreservedCertified := false }).meetsOrdinaryArt37XLawRoute := by decide
example : ¬ ({ law with otherConstitutionalAndBudgetConditionsMetCertified := false }).meetsOrdinaryArt37XLawRoute := by decide
example : batch.meetsArt37XReviewRecut := by decide
example : first.rate.sameRate second.rate := by decide
example : ¬ ({ batch with entries := [first, { second with rate := ⟨3, 20, by decide⟩ }] }).meetsArt37XReviewRecut := by decide
example : ¬ ({ batch with entries := [first, { second with effectiveCivilDateIdentity := "outro marco" }] }).meetsArt37XReviewRecut := by decide
example : ¬ ({ batch with entries := [first, { second with recipientIdentity := 1 }] }).meetsArt37XReviewRecut := by decide
example : ¬ ({ batch with completeRecipientsAndCivilDatesFaithfullyRepresentedCertified := false }).meetsArt37XReviewRecut := by decide
example : ¬ ({ batch with entries := [] }).meetsArt37XReviewRecut := by decide
example : ({ batch with entries := [{ first with rate := ⟨0, 1, by decide⟩ }] }).uniformDateAndRate := by decide
example : ¬ annualReviewJudicialActionMeetsThemes19And624 true .compensationSolelyForMissingProposal := by decide
example : ¬ annualReviewJudicialActionMeetsThemes19And624 true .compelExecutiveToIntroduceProposal := by decide
example : ¬ annualReviewJudicialActionMeetsThemes19And624 true .judiciallySetReviewIndex := by decide
example : annualReviewJudicialActionMeetsThemes19And624 true .enforceExistingLegalEntitlement := by decide
example : annualReviewOmissionResponseMeetsTema19 true true := by decide
example : ¬ annualReviewOmissionResponseMeetsTema19 true false := by decide
example : publicPayLinkMeetsArt37XIII false false := by decide
example : ¬ publicPayLinkMeetsArt37XIII true false := by decide
example : publicPayLinkMeetsArt37XIII true true := by decide
example : (NonCascadingPublicIncrement.mk 100 20 100 true).meetsArt37XIV := by decide
example : ¬ (NonCascadingPublicIncrement.mk 100 20 120 true).meetsArt37XIV := by decide
example : publicPayAmountMeetsArt37XV 100 100 true none := by decide
example : publicPayAmountMeetsArt37XV 100 110 true none := by decide
example : ¬ publicPayAmountMeetsArt37XV 100 99 true none := by decide
example : publicPayAmountMeetsArt37XV 110 100 true (some ⟨.article37XI, true⟩) := by decide
example : ¬ publicPayAmountMeetsArt37XV 110 100 true (some ⟨.article37XI, false⟩) := by decide
example : ¬ publicPayAmountMeetsArt37XV 100 100 false none := by decide

end Leis.Tests.PublicRemunerationRules
