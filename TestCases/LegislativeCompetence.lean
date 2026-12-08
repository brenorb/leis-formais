import Leis

namespace Leis.Tests.LegislativeCompetence
open Constitution

def fullBallot (members yes : Nat) (bound : yes ≤ members := by omega) : Ballot members :=
  ⟨members, yes, members - yes, 0, Nat.le_refl _, by omega⟩

-- Identidades hipotéticas de questões específicas, sem afirmar uma LC vigente.
def question : SpecificLegislativeQuestion := ⟨.labourLaw, "specific-question-A", true, true⟩
def law : Art22DelegationLaw 513 81 :=
  ⟨.federalComplementaryLaw, fullBallot 513 257, fullBallot 81 41, true, true, [question]⟩

example : specificLegislativeAuthorityEstablishedUnderArt22 law .state question := by decide
example : specificLegislativeAuthorityEstablishedUnderArt22 law .federalDistrict question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22 law .municipality question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with instrument := .federalOrdinaryLaw } .state question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with instrument := .provisionalMeasure } .state question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with senateApproval := fullBallot 81 40 } .state question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with chamberApproval := fullBallot 513 256 } .state question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with effectivenessAndOtherLawFormationRequirementsCertified := false } .state question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with scopeFaithfullyExtractedFromEffectiveLawCertified := false } .state question := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22 law .state
    { question with certifiedQuestionId := "specific-question-B" } := by decide
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22 law .state
    { question with matter := .civilLaw } := by decide

def broadTransfer : SpecificLegislativeQuestion := ⟨.labourLaw, "entire-matter", true, false⟩
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with authorizedQuestions := [broadTransfer] } .state broadTransfer := by decide
-- Mais votos não transformam lei ordinária em LC autorizadora.
example : ¬ specificLegislativeAuthorityEstablishedUnderArt22
    { law with
      instrument := .federalOrdinaryLaw
      chamberApproval := fullBallot 513 513
      senateApproval := fullBallot 81 81 } .state question := by decide

end Leis.Tests.LegislativeCompetence
