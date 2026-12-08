import Leis

namespace Leis.Tests.InformationPrivacy
open Constitution

example : thoughtExpressionGuaranteeMeetsArt5IV true false := by decide
example : ¬ thoughtExpressionGuaranteeMeetsArt5IV true true := by decide
example : ¬ thoughtExpressionGuaranteeMeetsArt5IV false false := by decide
example : (ReplyAndCompensationGuarantees.mk true true true true).meetsArt5V := by decide
example : ¬ (ReplyAndCompensationGuarantees.mk true true true false).meetsArt5V := by decide
example : ¬ (ReplyAndCompensationGuarantees.mk true false true true).meetsArt5V := by decide
example : (ReplyAndCompensationGuarantees.mk true true false false).meetsArt5V := by decide

def personality : PersonalityProtectionGuarantees := ⟨true, true, true, true, true⟩
example : personality.meetsArt5X := by decide
example : ¬ ({ personality with intimacyProtected := false } : PersonalityProtectionGuarantees).meetsArt5X := by decide
example : ¬ ({ personality with privateLifeProtected := false } : PersonalityProtectionGuarantees).meetsArt5X := by decide
example : ¬ ({ personality with honorProtected := false } : PersonalityProtectionGuarantees).meetsArt5X := by decide
example : ¬ ({ personality with imageProtected := false } : PersonalityProtectionGuarantees).meetsArt5X := by decide
example : ¬ ({ personality with compensationRightForResultingMaterialOrMoralDamageRecognized := false } : PersonalityProtectionGuarantees).meetsArt5X := by decide

def interception : CommunicationsInterceptionContext :=
  ⟨true, true, true, true, true, .criminalInvestigation⟩
example : interception.meetsSpecifiedArt5XIIConditions := by decide
example : ({ interception with purpose := .criminalProceedingInstruction } : CommunicationsInterceptionContext).meetsSpecifiedArt5XIIConditions := by decide
example : ¬ ({ interception with purpose := .other } : CommunicationsInterceptionContext).meetsSpecifiedArt5XIIConditions := by decide
example : ¬ ({ interception with judicialOrder := false } : CommunicationsInterceptionContext).meetsSpecifiedArt5XIIConditions := by decide
example : ¬ ({ interception with competentJudgeCertified := false } : CommunicationsInterceptionContext).meetsSpecifiedArt5XIIConditions := by decide
example : ¬ ({ interception with statutoryCasesSatisfiedCertified := false } : CommunicationsInterceptionContext).meetsSpecifiedArt5XIIConditions := by decide
example : ¬ ({ interception with statutoryExecutionFormSatisfiedCertified := false } : CommunicationsInterceptionContext).meetsSpecifiedArt5XIIConditions := by decide
-- Resultado fora do regime de interceptação não decide a legalidade de busca.
example : ¬ ({ interception with withinApplicableArt5XIIInterceptionRegimeCertified := false } : CommunicationsInterceptionContext).meetsSpecifiedArt5XIIConditions := by decide

example : informationAndSourceGuaranteesMeetArt5XIV true true true := by decide
example : ¬ informationAndSourceGuaranteesMeetArt5XIV true true false := by decide
example : ¬ informationAndSourceGuaranteesMeetArt5XIV false true true := by decide
example : informationAndSourceGuaranteesMeetArt5XIV true false false := by decide
example : thoughtExpressionGuaranteeMeetsArt5IV true false ∧
    informationAndSourceGuaranteesMeetArt5XIV true true true := by decide

def request : PublicInformationRequest := ⟨true, .collective, false, true, 10, 30, by decide⟩
example : request.disclosureDutyEstablishedUnderArt5XXXIII := by decide
example : ({ request with interest := .personal } : PublicInformationRequest).disclosureDutyEstablishedUnderArt5XXXIII := by decide
example : ({ request with interest := .general } : PublicInformationRequest).disclosureDutyEstablishedUnderArt5XXXIII := by decide
example : ¬ ({ request with heldByPublicBodyCertified := false } : PublicInformationRequest).disclosureDutyEstablishedUnderArt5XXXIII := by decide
example : ¬ ({ request with secrecyIndispensableToSocietyAndStateSecurityCertified := true } : PublicInformationRequest).disclosureDutyEstablishedUnderArt5XXXIII := by decide
example : ¬ ({ request with otherConstitutionalDisclosureGuardsSatisfiedCertified := false } : PublicInformationRequest).disclosureDutyEstablishedUnderArt5XXXIII := by decide
example : request.responseWithinLegalClock 10 := by decide
example : request.responseWithinLegalClock 30 := by decide
example : ¬ request.responseWithinLegalClock 31 := by decide
example : ¬ request.responseWithinLegalClock 9 := by decide

example : petitionFeeIndependenceGuaranteedByArt5XXXIV .defenseOfRights true := by decide
example : petitionFeeIndependenceGuaranteedByArt5XXXIV .againstIllegality true := by decide
example : petitionFeeIndependenceGuaranteedByArt5XXXIV .againstAbuseOfPower true := by decide
example : ¬ petitionFeeIndependenceGuaranteedByArt5XXXIV .other true := by decide
example : ¬ petitionFeeIndependenceGuaranteedByArt5XXXIV .defenseOfRights false := by decide
example : certificateFeeIndependenceGuaranteedByArt5XXXIV true true false := by decide
example : certificateFeeIndependenceGuaranteedByArt5XXXIV true false true := by decide
example : ¬ certificateFeeIndependenceGuaranteedByArt5XXXIV true false false := by decide
example : ¬ certificateFeeIndependenceGuaranteedByArt5XXXIV false true true := by decide
example : personalDataProtectionGuaranteeMeetsArt5LXXIX true true := by decide
example : ¬ personalDataProtectionGuaranteeMeetsArt5LXXIX true false := by decide
example : ¬ personalDataProtectionGuaranteeMeetsArt5LXXIX false true := by decide

end Leis.Tests.InformationPrivacy
