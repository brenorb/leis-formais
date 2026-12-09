import Leis

namespace Leis.Tests.ParliamentaryCommittees
open Constitution

example : atLeastOneThird 513 171 := by decide
example : ¬ atLeastOneThird 513 170 := by decide
example : atLeastOneThird 81 27 := by decide
example : ¬ atLeastOneThird 81 26 := by decide
example : atLeastOneThird 514 172 := by decide
example : ¬ atLeastOneThird 514 171 := by decide
example : atLeastOneTenth 513 52 := by decide
example : ¬ atLeastOneTenth 513 51 := by decide
example : atLeastOneTenth 81 9 := by decide
example : ¬ atLeastOneTenth 81 8 := by decide

def chamberSupport : ParliamentarySignatures 12 := ⟨[0, 1, 2, 3], true⟩
def senateSupport : ParliamentarySignatures 6 := ⟨[0, 1], true⟩
def inquiry : ParliamentaryInquiryRequest 12 6 := ⟨.joint, chamberSupport, senateSupport, true, true, 10, 20, 30⟩

example : chamberSupport.supportsCPI := by decide
example : ¬ (ParliamentarySignatures.mk (members := 12) [0, 1, 2, 2] true).supportsCPI := by decide
example : ¬ ({ chamberSupport with rosterMembershipAndSignaturesLegallyQualifiedCertified := false }).supportsCPI := by decide
example : ¬ (ParliamentarySignatures.mk (members := 0) [] true).supportsCPI := by decide
example : inquiry.meetsCreationRecut := by decide
example : ¬ ({ inquiry with senateSignatures := (⟨[0], true⟩ : ParliamentarySignatures 6) }).meetsCreationRecut := by decide
-- Mais assinaturas na Câmara não suprem a falta no Senado, mesmo superando um terço agregado.
example : atLeastOneThird (12 + 6) (6 + 1) := by decide
example : ¬ ({ inquiry with
    chamberSignatures := (⟨[0, 1, 2, 3, 4, 5], true⟩ : ParliamentarySignatures 12)
    senateSignatures := (⟨[0], true⟩ : ParliamentarySignatures 6) }).meetsCreationRecut := by decide
example : ({ inquiry with scope := .chamberOnly, senateSignatures := (⟨[], false⟩ : ParliamentarySignatures 6) }).meetsCreationRecut := by decide
example : ({ inquiry with scope := .senateOnly, chamberSignatures := (⟨[], false⟩ : ParliamentarySignatures 12) }).meetsCreationRecut := by decide
example : ¬ ({ inquiry with determinedFactAndFederalInvestigativeCompetenceQualifiedCertified := false }).meetsCreationRecut := by decide
example : ¬ ({ inquiry with commonCivilClockAndApplicableTimeLimitsQualifiedCertified := false }).meetsCreationRecut := by decide
example : ¬ ({ inquiry with fixedEndCivilOrder := 10 }).meetsCreationRecut := by decide
example : ¬ ({ inquiry with fixedEndCivilOrder := 31 }).meetsCreationRecut := by decide

def appeal : CommitteePlenaryAppeal 12 := ⟨⟨[0, 1], true⟩, true⟩
def commissionDecision : CommitteeConclusiveBillDecision 12 5 :=
  ⟨true, true, ⟨3, 2, 1, 0, by decide, by decide⟩, [], true⟩
example : commissionDecision.meetsArt58Paragraph2IRecut := by decide
example : ¬ ({ commissionDecision with appeals := [appeal] }).meetsArt58Paragraph2IRecut := by decide
example : ({ commissionDecision with appeals := [{ appeal with filedInApplicableTimeAndFormCertified := false }] }).meetsArt58Paragraph2IRecut := by decide
example : ({ commissionDecision with appeals := [{ appeal with signatures := (⟨[0], true⟩ : ParliamentarySignatures 12) }] }).meetsArt58Paragraph2IRecut := by decide
example : ¬ ({ commissionDecision with appealWindowClosedAndRegisterCompleteCertified := false }).meetsArt58Paragraph2IRecut := by decide
example : ¬ ({ commissionDecision with subjectWithinCompetenceAndRegimentalPlenaryWaiverCertified := false }).meetsArt58Paragraph2IRecut := by decide
example : ¬ ({ commissionDecision with committeeBallot := (⟨2, 2, 0, 0, by decide, by decide⟩ : Ballot 5) }).meetsArt58Paragraph2IRecut := by decide
example : ¬ ({ commissionDecision with committeeBallot := (⟨4, 2, 2, 0, by decide, by decide⟩ : Ballot 5) }).meetsArt58Paragraph2IRecut := by decide

def recordsAct : CPIInvestigativeAct := ⟨.accessBankTaxOrPastTelephoneRecords, 19, true, true, true, true⟩
example : recordsAct.meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with lawfullyInstalledAndOperatingCertified := false }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with civilOrder := 20 }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with civilOrder := 9 }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with materialNexusNecessityAndMotivationQualifiedCertified := false }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with competentCollegiateDecisionAndApplicableProcedureCertified := false }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with fundamentalRightsAndApplicableSecrecyRespectedCertified := false }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with measure := .orderTelephoneInterception }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with measure := .orderUnconsentedHomeSearch }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with measure := .decreePreventiveArrest }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with measure := .freezeAssets }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with measure := .imposeTravelBan }).meetsOwnAuthorityRecut inquiry := by decide
example : ¬ ({ recordsAct with measure := .imposeCivilOrCriminalSentence }).meetsOwnAuthorityRecut inquiry := by decide
example : ({ recordsAct with measure := .hearQualifiedWitness }).meetsOwnAuthorityRecut inquiry := by decide
example : (CPIConclusionHandling.mk true true true).meetsArt58Paragraph3ReferralRecut := by decide
example : ¬ (CPIConclusionHandling.mk true true false).meetsArt58Paragraph3ReferralRecut := by decide
example : (CPIConclusionHandling.mk true false false).meetsArt58Paragraph3ReferralRecut := by decide

-- Denominadores derivados do cadastro hipotético, não informados separadamente.
def composition : FederalCongressComposition :=
  ⟨[.chamber, .senate], [⟨0, .state, 8, 3, .proportional, some .majoritarian⟩,
    ⟨1, .federalDistrict, 8, 3, .proportional, some .majoritarian⟩], true, ⟨.complementaryLaw, true, true⟩⟩
def coupled : CompositionCheckedInquiry composition := {
  compositionQualified := by decide
  request := by
    change ParliamentaryInquiryRequest 16 6
    exact ⟨.joint, ⟨[0, 1, 2, 3, 4, 5], true⟩, ⟨[0, 1], true⟩, true, true, 10, 20, 30⟩
  creationQualified := by decide
}
example : atLeastOneThird composition.chamberMembers coupled.request.chamberSignatures.identities.length ∧
    atLeastOneThird composition.senateMembers coupled.request.senateSignatures.identities.length :=
  composition_checked_joint_cpi_preserves_each_house_threshold composition coupled rfl

end Leis.Tests.ParliamentaryCommittees
