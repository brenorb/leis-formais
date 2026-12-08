import Leis

namespace Leis.Tests.PublicServiceCollectiveRights
open Constitution

def ordinary : PublicServiceCollectiveCase := ⟨.ordinaryCivilServant, true⟩
def security : PublicServiceCollectiveCase := ⟨.civilServantDirectlyInPublicSecurity, true⟩
def military : PublicServiceCollectiveCase := ⟨.armedForcesMilitary, true⟩
def strike : PublicServiceStrikeAssessment := ⟨ordinary, .legallyQualifiedJudicialApplicationOfLaw7783, true, true⟩
example : civilServantUnionAssociationMeetsArt37VI ordinary true false false := by decide
example : civilServantUnionAssociationMeetsArt37VI security true false false := by decide
example : ¬ civilServantUnionAssociationMeetsArt37VI ordinary true true false := by decide
example : ¬ civilServantUnionAssociationMeetsArt37VI ordinary true false true := by decide
example : ¬ civilServantUnionAssociationMeetsArt37VI military true false false := by decide
example : strike.meetsModeledArt37VII := by decide
example : ({ strike with regime := .specificPublicServiceLaw }).meetsModeledArt37VII := by decide
example : ¬ ({ strike with regime := .unqualifiedPrivateSectorLawApplication }).meetsModeledArt37VII := by decide
example : ¬ ({ strike with regime := .noneEstablished }).meetsModeledArt37VII := by decide
example : ¬ ({ strike with context := security }).meetsModeledArt37VII := by decide
example : ¬ ({ strike with context := military }).meetsModeledArt37VII := by decide
example : ¬ ({ strike with applicableTermsAndLimitsMetCertified := false }).meetsModeledArt37VII := by decide
example : ¬ ({ strike with applicableServiceContinuityAndEssentialNeedsConditionsMetCertified := false }).meetsModeledArt37VII := by decide
example : publicSecurityMediationParticipationMeetsTema541 security true true := by decide
example : ¬ publicSecurityMediationParticipationMeetsTema541 security true false := by decide
example : militaryCollectiveConductMeetsArt142Paragraph3IV military false false := by decide
example : ¬ militaryCollectiveConductMeetsArt142Paragraph3IV military true false := by decide
example : ¬ militaryCollectiveConductMeetsArt142Paragraph3IV military false true := by decide

def wage : PublicStrikeWageAssessment := ⟨true, 100, 100, 0, false, false⟩
example : wage.meetsTema531Recut := by decide
example : ¬ ({ wage with deductedAmount := 0 }).meetsTema531Recut := by decide
example : ({ wage with
    deductedAmount := 60
    compensationPayEquivalentAmount := 40
    compensationUnderAgreementLegallyValidatedCertified := true }).meetsTema531Recut := by decide
example : ¬ ({ wage with deductedAmount := 60, compensationPayEquivalentAmount := 40 }).meetsTema531Recut := by decide
example : ¬ ({ wage with
    deductedAmount := 101
    compensationUnderAgreementLegallyValidatedCertified := true }).meetsTema531Recut := by decide
example : ¬ ({ wage with
    deductedAmount := 0
    compensationPayEquivalentAmount := 101
    compensationUnderAgreementLegallyValidatedCertified := true }).meetsTema531Recut := by decide
example : ({ wage with
    deductedAmount := 0
    strikeCausedByUnlawfulPublicPowerConductDemonstratedCertified := true }).meetsTema531Recut := by decide
example : ¬ ({ wage with strikeCausedByUnlawfulPublicPowerConductDemonstratedCertified := true }).meetsTema531Recut := by decide
example : ¬ ({ wage with civilServiceUnworkedStrikePayScopeAndAmountsQualifiedCertified := false }).meetsTema531Recut := by decide

end Leis.Tests.PublicServiceCollectiveRights
