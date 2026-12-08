import Leis

namespace Leis.Tests.PoliticalParties

open Constitution

def operation : PartyOperationFacts :=
  ⟨true, true, true, true, true, false, false, true, true, true, false⟩

example : partyOperationMeetsModeledArt17 operation := by decide
example : ¬ partyOperationMeetsModeledArt17 { operation with foreignEntityOrGovernmentFunding := true } := by decide
example : ¬ partyOperationMeetsModeledArt17 { operation with usesParamilitaryOrganization := true } := by decide
example : ¬ partyOperationMeetsModeledArt17 { operation with accountsSubmittedToElectoralJustice := false } := by decide
example : partyRegistrationOrderMeetsArt17Paragraph2 (some 10) 11 := by decide
example : ¬ partyRegistrationOrderMeetsArt17Paragraph2 (some 10) 10 := by decide
example : ¬ partyRegistrationOrderMeetsArt17Paragraph2 none 11 := by decide
example : coalitionMeetsArt17Paragraph1AndEC97 2018 .proportional true := by decide
example : ¬ coalitionMeetsArt17Paragraph1AndEC97 2020 .proportional true := by decide
example : ¬ coalitionMeetsArt17Paragraph1AndEC97 2026 .proportional true := by decide
example : coalitionMeetsArt17Paragraph1AndEC97 2026 .majoritarian true := by decide

def unprotectedDeparture : PartyDepartureFacts := ⟨true, true, true, true, false, false⟩
def protectedDeparture : PartyDepartureFacts := ⟨true, true, false, true, false, false⟩

example : partyDepartureTriggersLossUnderArt17 .federalDeputy unprotectedDeparture := by decide
example : partyDepartureTriggersLossUnderArt17 .councilor unprotectedDeparture := by decide
example : ¬ partyDepartureTriggersLossUnderArt17 .senator unprotectedDeparture := by decide
example : ¬ partyDepartureTriggersLossUnderArt17 .federalDeputy protectedDeparture := by decide
example : ¬ partyDepartureTriggersLossUnderArt17 .federalDeputy
    { unprotectedDeparture with electingPartyConsent := true } := by decide
example : ¬ partyDepartureTriggersLossUnderArt17 .federalDeputy
    { unprotectedDeparture with otherJustCauseEstablishedUnderLaw := true } := by decide
example : (PartyMandateFundingReference.mk 1 2).electionBasedParty = 1 := by decide

end Leis.Tests.PoliticalParties
