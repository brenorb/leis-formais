import Leis

namespace Leis.Tests.PropertyGuarantees
open Constitution

example : propertyInstitutionalGuaranteesMeetArt5XXIIAndXXIII true true := by decide
example : ¬ propertyInstitutionalGuaranteesMeetArt5XXIIAndXXIII true false := by decide
example : ¬ propertyInstitutionalGuaranteesMeetArt5XXIIAndXXIII false true := by decide

def taking : GeneralExpropriationTransaction :=
  ⟨true, .publicNecessity, true, true, 500, 500, .money, 9, 10⟩
example : taking.meetsGeneralArt5XXIV := by decide
example : ({ taking with purpose := .socialInterest } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ({ taking with purpose := .publicUtility } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with purpose := .other } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with generalArt5XXIVRegimeCertified := false } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with lawfulProcedureCertified := false } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with justCompensationAmountCertified := false } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with paidAmount := 499 } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with paidAmount := 501 } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with medium := .bonds } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with paymentTime := 10 } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide
example : ¬ ({ taking with paymentTime := 11 } : GeneralExpropriationTransaction).meetsGeneralArt5XXIV := by decide

example : (PublicDangerRequisition.mk true true true).meetsArt5XXVUseGround := by decide
example : ¬ (PublicDangerRequisition.mk false true true).meetsArt5XXVUseGround := by decide
example : ¬ (PublicDangerRequisition.mk true false true).meetsArt5XXVUseGround := by decide
example : ¬ (PublicDangerRequisition.mk true true false).meetsArt5XXVUseGround := by decide
example : requisitionCompensationGuaranteeMeetsArt5XXV true true := by decide
example : ¬ requisitionCompensationGuaranteeMeetsArt5XXV true false := by decide
example : requisitionCompensationGuaranteeMeetsArt5XXV false false := by decide

def rural : SmallRuralPropertyExecution := ⟨true, true, true, false, false⟩
example : rural.withinArt5XXVIProtectionScope := by decide
example : rural.meetsArt5XXVISeizureBar := by decide
example : ({ rural with familyResidesOnProperty := true } : SmallRuralPropertyExecution).withinArt5XXVIProtectionScope := by decide
example : ¬ ({ rural with judicialSeizureForDebt := true } : SmallRuralPropertyExecution).meetsArt5XXVISeizureBar := by decide
example : ¬ ({ rural with workedByFamilyCertified := false } : SmallRuralPropertyExecution).withinArt5XXVIProtectionScope := by decide
example : ¬ ({ rural with smallRuralPropertyUnderLawCertified := false } : SmallRuralPropertyExecution).withinArt5XXVIProtectionScope := by decide
-- Fora do recorte de dívida produtiva, outras fontes podem manter proteção.
example : ¬ ({ rural with debtFromProductiveActivityCertified := false } : SmallRuralPropertyExecution).withinArt5XXVIProtectionScope := by decide

example : inheritanceGuaranteeMeetsArt5XXX true := by decide
example : ¬ inheritanceGuaranteeMeetsArt5XXX false := by decide

def spouseScope : ForeignDecedentSuccessionScope := ⟨true, true, true, .spouse⟩
def childScope : ForeignDecedentSuccessionScope := ⟨true, true, true, .child⟩
example : spouseScope.withinArt5XXXI := by decide
example : childScope.withinArt5XXXI := by decide
example : ¬ (ForeignDecedentSuccessionScope.mk false true true .spouse).withinArt5XXXI := by decide
example : ¬ (ForeignDecedentSuccessionScope.mk true false true .spouse).withinArt5XXXI := by decide
example : ¬ (ForeignDecedentSuccessionScope.mk true true false .spouse).withinArt5XXXI := by decide
example : ¬ (ForeignDecedentSuccessionScope.mk true true true .other).withinArt5XXXI := by decide
example : successionLawChoiceEstablishedUnderArt5XXXI spouseScope .brazilianAtLeastAsFavorableCertified .brazilian := by decide
example : successionLawChoiceEstablishedUnderArt5XXXI childScope .decedentPersonalStrictlyMoreFavorableCertified .decedentPersonal := by decide
example : ¬ successionLawChoiceEstablishedUnderArt5XXXI spouseScope .decedentPersonalStrictlyMoreFavorableCertified .brazilian := by decide
example : ¬ successionLawChoiceEstablishedUnderArt5XXXI childScope .brazilianAtLeastAsFavorableCertified .decedentPersonal := by decide
example : ¬ successionLawChoiceEstablishedUnderArt5XXXI spouseScope .unassessed .brazilian := by decide
example : ¬ successionLawChoiceEstablishedUnderArt5XXXI spouseScope .unassessed .decedentPersonal := by decide

end Leis.Tests.PropertyGuarantees
