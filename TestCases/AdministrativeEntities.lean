import Leis

namespace Leis.Tests.AdministrativeEntities
open Constitution

def cfg : BillConfiguration := ⟨.ordinary, 513, 81, .chamber⟩
def draft : BillState := initialBillState "lei administrativa: edição certificada"
def first : BillState := ({ draft with stage := .firstHouseApproved }.markApproval .chamber)
def both : BillState := ({ first with stage := .bothHousesApproved }.markApproval .senate)
def sent : BillState := { both with stage := .sentToPresident }
def sanctioned : BillState := { sent with stage := .expresslySanctioned }
def promulgated : BillState := { sanctioned with stage := .promulgated }
def chamber : Ballot 513 := ⟨513, 257, 256, 0, by decide, by decide⟩
def senate : Ballot 81 := ⟨81, 41, 40, 0, by decide, by decide⟩

theorem lawTrace : BillReachable cfg draft.text promulgated := by
  have h1 : BillReachable cfg draft.text first :=
    .next .initial (.firstApproval draft rfl chamber (by change ordinaryApproved chamber; decide))
  have h2 : BillReachable cfg draft.text both :=
    .next h1 (.reviewApproval first rfl senate (by change ordinaryApproved senate; decide))
  have h3 : BillReachable cfg draft.text sent := .next h2 (.sendToPresident both rfl)
  have h4 : BillReachable cfg draft.text sanctioned := .next h3 (.expressSanction sent rfl)
  exact .next h4 (.promulgateExpressly sanctioned rfl)

def law : FederalAdministrativeStatute := {
  configuration := cfg
  originalText := draft.text
  promulgatedState := promulgated
  history := ⟨⟨.creationOrExtinctionOfMinistriesAndPublicBodies, .president, none, by decide⟩, lawTrace⟩
  promulgated := rfl
  effectivenessAndOtherFormationRequirementsCertified := true
  effectsFaithfullyExtractedFromPromulgatedTextCertified := true
  specificLawForEntityInstitutionCertified := true
  effects := [.createAutarchy 1, .authorizeInstitution 2 .publicEnterprise,
    .authorizeInstitution 3 .privateLawPublicFoundation, .authorizeSubsidiariesOf 2,
    .authorizePrivateParticipationOf 2]
}

example : law.specificInstitutionAuthority := by decide
example : law.promulgatedState.sameTextApprovedByBoth := federal_administrative_statute_text_approved_by_both_houses law
example : ¬ ({ law with effectivenessAndOtherFormationRequirementsCertified := false }).effectiveAuthority := by decide
example : ¬ ({ law with effectsFaithfullyExtractedFromPromulgatedTextCertified := false }).effectiveAuthority := by decide
example : ¬ ({ law with specificLawForEntityInstitutionCertified := false }).specificInstitutionAuthority := by decide
example : law.supportsEntityInstitution .autarchyIncludingAutarchicFoundation 1 := by decide
example : ¬ law.supportsEntityInstitution .autarchyIncludingAutarchicFoundation 2 := by decide
example : law.supportsEntityInstitution .publicEnterprise 2 := by decide
example : ¬ law.supportsEntityInstitution .mixedEconomyCompany 2 := by decide
example : (FoundationActivityAreaFramework.mk .complementaryLaw true true).meetsArt37XIXAreaRequirement := by decide
example : (FoundationActivityAreaFramework.mk .preconstitutionalLegislationReceivedWithComplementaryForce true true).meetsArt37XIXAreaRequirement := by decide
example : ¬ (FoundationActivityAreaFramework.mk .ordinaryLawWithoutComplementaryForce true true).meetsArt37XIXAreaRequirement := by decide
example : ¬ foundationAreaRequirementForInstitution .privateLawPublicFoundation none := by decide
example : ¬ foundationAreaRequirementForInstitution .privateLawPublicFoundation (some ⟨.complementaryLaw, true, false⟩) := by decide

example : AdministrativeEntityCreationReachable .autarchyIncludingAutarchicFoundation 1 .legalPersonConstituted :=
  .advance .initial (.createAutarchy law rfl (by decide) (by decide))
example : AdministrativeEntityCreationReachable .publicEnterprise 2 .institutionAuthorized :=
  .advance .initial (.authorizePrivateInstitution law (by decide) (by decide) (by decide))
example : AdministrativeEntityCreationReachable .publicEnterprise 2 .legalPersonConstituted :=
  .advance (.advance .initial (.authorizePrivateInstitution law (by decide) (by decide) (by decide)))
    (.constituteAuthorizedPrivateEntity (by decide) true rfl none (by decide))
example : AdministrativeEntityCreationReachable .privateLawPublicFoundation 3 .legalPersonConstituted :=
  .advance (.advance .initial (.authorizePrivateInstitution law (by decide) (by decide) (by decide)))
    (.constituteAuthorizedPrivateEntity (by decide) true rfl
      (some ⟨.preconstitutionalLegislationReceivedWithComplementaryForce, true, true⟩) (by decide))
example : ¬ AdministrativeEntityCreationStep .publicEnterprise 2 .absent .legalPersonConstituted :=
  private_entity_authorization_not_direct_constitution _ _ (by decide)

example : expansionAuthorityMeetsArt37XX law .subsidiaryCreation 2 true true := by decide
example : expansionAuthorityMeetsArt37XX law .privateCompanyParticipation 2 true true := by decide
example : ¬ expansionAuthorityMeetsArt37XX law .subsidiaryCreation 1 true true := by decide
example : ¬ expansionAuthorityMeetsArt37XX law .subsidiaryCreation 2 true false := by decide
example : ¬ expansionAuthorityMeetsArt37XX law .subsidiaryCreation 2 false true := by decide
example : expansionAuthorityMeetsArt37XX { law with specificLawForEntityInstitutionCertified := false }
    .subsidiaryCreation 2 true true := by decide
example : ¬ expansionAuthorityMeetsArt37XX { law with effects := [.authorizeInstitution 2 .publicEnterprise] }
    .subsidiaryCreation 2 true true := by decide

end Leis.Tests.AdministrativeEntities
