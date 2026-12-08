import Leis

namespace Leis.Tests.ConstitutionalRemedies
open Constitution

example : (HabeasCorpusIssue.mk true false true true false).meetsArt5LXVIII := by decide
example : (HabeasCorpusIssue.mk true true false false true).meetsArt5LXVIII := by decide
example : ¬ (HabeasCorpusIssue.mk true false false true true).meetsArt5LXVIII := by decide
example : ¬ (HabeasCorpusIssue.mk true true true false false).meetsArt5LXVIII := by decide
example : ¬ (HabeasCorpusIssue.mk false true true true true).meetsArt5LXVIII := by decide

example : (HabeasDataIssue.mk .knowledge true false true true).meetsArt5LXXII := by decide
example : (HabeasDataIssue.mk .rectification true true false false).meetsArt5LXXII := by decide
example : ¬ (HabeasDataIssue.mk .rectification true true false true).meetsArt5LXXII := by decide
example : ¬ (HabeasDataIssue.mk .knowledge false true true false).meetsArt5LXXII := by decide
example : ¬ (HabeasDataIssue.mk .knowledge true false false false).meetsArt5LXXII := by decide

def issue : SecurityWritIssue := ⟨true, false, false, true, false, .publicAuthority⟩
example : issue.meetsArt5LXIX := by decide
example : ({ issue with legallyCoveredByHabeasCorpus := true } : SecurityWritIssue).meetsArt5LXIX
    → False := by decide
example : ¬ ({ issue with legallyCoveredByHabeasData := true } : SecurityWritIssue).meetsArt5LXIX := by decide
example : ¬ ({ issue with respondent := .other } : SecurityWritIssue).meetsArt5LXIX := by decide
example : ({ issue with respondent := .legalEntityAgentExercisingPublicFunctions } :
    SecurityWritIssue).meetsArt5LXIX := by decide
example : ¬ ({ issue with clearAndCertainRightCertified := false } : SecurityWritIssue).meetsArt5LXIX := by decide
example : ¬ ({ issue with illegality := false } : SecurityWritIssue).meetsArt5LXIX := by decide

example : collectiveSecurityWritMeetsModeledConditions (.classEntity true) issue true true false false := by decide
example : ¬ generalAssociationalRepresentationMeetsArt5XXI true false := by decide
example : collectiveSecurityWritMeetsModeledConditions (.association true true) issue true true false false := by decide
example : ¬ collectiveSecurityWritMeetsModeledConditions (.association true false) issue true true true true := by decide
example : ¬ collectiveSecurityWritMeetsModeledConditions (.association false true) issue true true true true := by decide
example : collectiveSecurityWritMeetsModeledConditions (.politicalParty true false) issue false true false false := by decide
example : collectiveSecurityWritMeetsModeledConditions (.politicalParty false true) issue false true false false := by decide
example : ¬ collectiveSecurityWritMeetsModeledConditions (.politicalParty false false) issue true true true true := by decide
example : ¬ collectiveSecurityWritMeetsModeledConditions (.union true) issue false true true true := by decide
example : ¬ collectiveSecurityWritMeetsModeledConditions (.classEntity true) issue true false true true := by decide

example : injunctionWritMeetsArt5LXXI .citizenshipPrerogative true true := by decide
example : ¬ injunctionWritMeetsArt5LXXI .constitutionalRightOrLiberty true false := by decide
example : ¬ injunctionWritMeetsArt5LXXI .sovereigntyPrerogative false true := by decide
example : ¬ injunctionWritMeetsArt5LXXI .other true true := by decide

def popularIssue : PopularActionIssue := ⟨true, true, true, .environment⟩
example : popularIssue.meetsArt5LXXIII := by decide
example : ({ popularIssue with interest := .administrativeMorality } : PopularActionIssue).meetsArt5LXXIII := by decide
example : ¬ ({ popularIssue with citizenStandingCertified := false } : PopularActionIssue).meetsArt5LXXIII := by decide
example : ¬ ({ popularIssue with harmfulActCertified := false } : PopularActionIssue).meetsArt5LXXIII := by decide
example : ¬ ({ popularIssue with seeksAnnulment := false } : PopularActionIssue).meetsArt5LXXIII := by decide
example : ¬ ({ popularIssue with interest := .other } : PopularActionIssue).meetsArt5LXXIII := by decide

example : feeExemptionGuaranteedByArt5 .habeasCorpus false false false := by decide
example : feeExemptionGuaranteedByArt5 .habeasData false false false := by decide
example : feeExemptionGuaranteedByArt5 .popularAction false false false := by decide
example : ¬ feeExemptionGuaranteedByArt5 .popularAction true true true := by decide
example : feeExemptionGuaranteedByArt5 .birthRegistration true false false := by decide
example : feeExemptionGuaranteedByArt5 .deathCertificate true false false := by decide
example : ¬ feeExemptionGuaranteedByArt5 .birthRegistration false false false := by decide
example : feeExemptionGuaranteedByArt5 .necessaryCitizenshipAct false false true := by decide
example : ¬ feeExemptionGuaranteedByArt5 .necessaryCitizenshipAct true false false := by decide
example : integralFreeLegalAssistanceGuaranteedByArt5LXXIV true := by decide
example : ¬ integralFreeLegalAssistanceGuaranteedByArt5LXXIV false := by decide

end Leis.Tests.ConstitutionalRemedies
