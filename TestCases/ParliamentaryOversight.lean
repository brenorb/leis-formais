import Leis

namespace Leis.Tests.ParliamentaryOversight
open Constitution

def summons : ParliamentarySummons := ⟨.houseCommittee .chamber, .ministerOfState, true, true, true⟩
def absent : ParliamentarySummonsOutcome := ⟨.absent, true, false, true⟩
example : summons.meetsArt50CaputRecut := by decide
example : ({ summons with target := .presidentOfIBSManagementCommittee }).meetsArt50CaputRecut := by decide
example : ({ summons with target := .headOfBodyDirectlySubordinateToPresidency }).meetsArt50CaputRecut := by decide
example : ¬ ({ summons with target := .outsideArt50Catalogue }).meetsArt50CaputRecut := by decide
example : ¬ ({ summons with issuer := .memberActingAlone .chamber }).meetsArt50CaputRecut := by decide
example : ¬ ({ summons with issuer := .houseBoard .senate }).meetsArt50CaputRecut := by decide
example : ({ summons with issuer := .jointCommittee }).meetsArt50CaputRecut := by decide
example : ¬ ({ summons with bodyTargetAndProcedureLegallyQualifiedCertified := false }).meetsArt50CaputRecut := by decide
example : ¬ ({ summons with previouslyDeterminedSubjectWithinAttributionsCertified := false }).meetsArt50CaputRecut := by decide
example : ¬ ({ summons with dulyIssuedAndServedCertified := false }).meetsArt50CaputRecut := by decide
example : absent.unjustifiedAbsenceGround summons := by decide
example : ¬ absent.meetsAttendanceRecut summons := by decide
example : ({ absent with appearance := .personallyAppeared }).meetsAttendanceRecut summons := by decide
example : ({ absent with adequateAbsenceJustificationCertified := true }).meetsAttendanceRecut summons := by decide
example : ¬ ({ absent with adequateAbsenceJustificationCertified := true }).unjustifiedAbsenceGround summons := by decide
example : ({ absent with appearance := .representativeOnly }).unjustifiedAbsenceGround summons := by decide
example : ¬ ({ absent with attendanceDueUnderLawfulSummonsCertified := false }).unjustifiedAbsenceGround summons := by decide
example : ¬ ({ absent with outcomeFactsLegallyQualifiedCertified := false }).unjustifiedAbsenceGround summons := by decide

def voluntary : VoluntaryMinisterAppearance := ⟨.ministerOfState, .house .senate, true, true, true, true⟩
example : voluntary.meetsArt50Paragraph1 := by decide
example : ¬ ({ voluntary with agreementWithRespectiveBoardCertified := false }).meetsArt50Paragraph1 := by decide
example : ¬ ({ voluntary with ministryRelevantSubjectCertified := false }).meetsArt50Paragraph1 := by decide
example : ¬ ({ voluntary with ministerInitiativeCertified := false }).meetsArt50Paragraph1 := by decide
example : ¬ ({ voluntary with target := .presidentOfIBSManagementCommittee }).meetsArt50Paragraph1 := by decide

def request : ParliamentaryWrittenInformationRequest := ⟨.houseBoard .senate, .ministerOfState, true, true⟩
def timely : WrittenInformationResponse := ⟨⟨30⟩, some ⟨30⟩, true, false, .truthfulQualified, true⟩
def pending : WrittenInformationResponse := ⟨⟨30⟩, none, false, false, .notAssessed, true⟩
example : request.meetsArt50Paragraph2Route := by decide
example : ¬ ({ request with issuer := .houseCommittee .senate }).meetsArt50Paragraph2Route := by decide
example : ¬ ({ request with issuer := .memberActingAlone .senate }).meetsArt50Paragraph2Route := by decide
example : ({ request with target := .presidentOfIBSManagementCommittee }).meetsArt50Paragraph2Route := by decide
example : ¬ ({ request with writtenAndDulyServedCertified := false }).meetsArt50Paragraph2Route := by decide
example : timely.fulfillsArt50Paragraph2Recut request := by decide
example : ¬ timely.groundUnderArt50Paragraph2Recut request := by decide
example : ({ timely with elapsed := ⟨40⟩ }).fulfillsArt50Paragraph2Recut request := by decide
example : ¬ pending.groundUnderArt50Paragraph2Recut request := by decide
example : ¬ pending.fulfillsArt50Paragraph2Recut request := by decide
example : ({ pending with elapsed := ⟨31⟩ }).groundUnderArt50Paragraph2Recut request := by decide
example : ({ timely with elapsed := ⟨31⟩, replyDay := some ⟨31⟩ }).groundUnderArt50Paragraph2Recut request := by decide
example : ¬ ({ timely with elapsed := ⟨31⟩, replyDay := some ⟨31⟩ }).fulfillsArt50Paragraph2Recut request := by decide
example : ({ pending with elapsed := ⟨1⟩, expressRefusalLegallyQualifiedCertified := true }).groundUnderArt50Paragraph2Recut request := by decide
example : ({ timely with informationTruth := .falseQualified }).groundUnderArt50Paragraph2Recut request := by decide
example : ¬ ({ timely with informationTruth := .notAssessed }).fulfillsArt50Paragraph2Recut request := by decide
example : ¬ ({ timely with informationTruth := .notAssessed }).groundUnderArt50Paragraph2Recut request := by decide
example : ({ timely with adequateInformationProvidedCertified := false, elapsed := ⟨31⟩ }).groundUnderArt50Paragraph2Recut request := by decide
example : ¬ ({ timely with elapsed := ⟨29⟩ }).chronologyConsistent := by decide
example : ¬ ({ timely with elapsed := ⟨29⟩ }).fulfillsArt50Paragraph2Recut request := by decide
example : ¬ ({ timely with responseFactsAndApplicableDeadlineClockQualifiedCertified := false }).fulfillsArt50Paragraph2Recut request := by decide
example : ¬ ({ pending with elapsed := ⟨31⟩, responseFactsAndApplicableDeadlineClockQualifiedCertified := false }).groundUnderArt50Paragraph2Recut request := by decide

end Leis.Tests.ParliamentaryOversight
