import Leis

namespace Leis.Tests.CriminalGuarantees
open Constitution

def jury : JuryInstitutionGuarantees := ⟨true, true, true, true, true⟩
example : jury.meetsArt5XXXVIII := by decide
example : ¬ ({ jury with organizedUnderLawCertified := false } : JuryInstitutionGuarantees).meetsArt5XXXVIII := by decide
example : ¬ ({ jury with plenitudeOfDefenseAssured := false } : JuryInstitutionGuarantees).meetsArt5XXXVIII := by decide
example : ¬ ({ jury with ballotSecrecyAssured := false } : JuryInstitutionGuarantees).meetsArt5XXXVIII := by decide
example : ¬ ({ jury with verdictSovereigntyRespectedCertified := false } : JuryInstitutionGuarantees).meetsArt5XXXVIII := by decide
example : ¬ ({ jury with intentionalCrimesAgainstLifeJurisdictionRespectedCertified := false } : JuryInstitutionGuarantees).meetsArt5XXXVIII := by decide
example : discriminationLegislativeTreatmentMeetsArt5XLI true true := by decide
example : ¬ discriminationLegislativeTreatmentMeetsArt5XLI true false := by decide

def treatment : SpecialCrimeTreatment := ⟨false, false, false, false, true⟩
example : specialCrimeTreatmentMeetsArt5XLIIToXLIV [.racism] treatment := by decide
example : specialCrimeTreatmentMeetsArt5XLIIToXLIV
    [.torture, .drugTrafficking, .terrorism, .heinousUnderLaw] treatment := by decide
example : specialCrimeTreatmentMeetsArt5XLIIToXLIV [.armedGroupAgainstConstitutionAndDemocraticState] treatment := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.racism]
    { treatment with bailGranted := true } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.racism]
    { treatment with prescriptionApplied := true } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.racism]
    { treatment with legalReclusionPenaltyProvided := false } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.armedGroupAgainstConstitutionAndDemocraticState]
    { treatment with prescriptionApplied := true } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.torture]
    { treatment with graceGranted := true } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.drugTrafficking]
    { treatment with amnestyGranted := true } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.terrorism]
    { treatment with bailGranted := true } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.heinousUnderLaw]
    { treatment with amnestyGranted := true } := by decide
-- Apenas a ausência de vedação expressa à prescrição no XLIII, sem declarar
-- prescrição concreta ou afastar restrições decorrentes de outras normas.
example : SpecialConstitutionalCrimeClass.drugTrafficking.expressRestrictions.noPrescription = false := by decide
example : SpecialConstitutionalCrimeClass.racism.expressRestrictions.noGraceOrAmnesty = false := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.racism, .terrorism]
    { treatment with graceGranted := true } := by decide
example : ¬ specialCrimeTreatmentMeetsArt5XLIIToXLIV [.terrorism, .racism]
    { treatment with prescriptionApplied := true } := by decide
example : specialCrimeTreatmentMeetsArt5XLIIToXLIV [.drugTrafficking] treatment ∧
    provisionalFreedomTreatmentMeetsArt5LXVI true false false := by decide

example : (SeriousCrimeResponsibilityRole.mk true false false false).withinArt5XLIIIRoleScope := by decide
example : (SeriousCrimeResponsibilityRole.mk false true false false).withinArt5XLIIIRoleScope := by decide
example : (SeriousCrimeResponsibilityRole.mk false false true true).withinArt5XLIIIRoleScope := by decide
example : ¬ (SeriousCrimeResponsibilityRole.mk false false true false).withinArt5XLIIIRoleScope := by decide
example : ¬ (SeriousCrimeResponsibilityRole.mk false false false true).withinArt5XLIIIRoleScope := by decide

example : personalPenaltyApplicationMeetsArt5XLV 10 10 := by decide
example : ¬ personalPenaltyApplicationMeetsArt5XLV 10 11 := by decide
example : (SuccessorEnforcementBudget.mk 100 60 40 true true).meetsArt5XLV := by decide
example : ¬ (SuccessorEnforcementBudget.mk 100 60 41 true true).meetsArt5XLV := by decide
-- Cada parcela isolada cabe na herança; a soma não pode reutilizar o patrimônio.
example : 80 ≤ 100 ∧ 80 ≤ 100 ∧
    ¬ (SuccessorEnforcementBudget.mk 100 80 80 true true).meetsArt5XLV := by decide
example : ¬ (SuccessorEnforcementBudget.mk 100 60 0 false false).meetsArt5XLV := by decide
example : ¬ (SuccessorEnforcementBudget.mk 100 0 60 false false).meetsArt5XLV := by decide
example : (SuccessorEnforcementBudget.mk 0 0 0 false false).meetsArt5XLV := by decide
example : ¬ (SuccessorEnforcementBudget.mk 0 1 0 true true).meetsArt5XLV := by decide
example : penaltyIndividualizationMeetsArt5XLVI true true := by decide
example : ¬ penaltyIndividualizationMeetsArt5XLVI true false := by decide
example : ¬ penaltyIndividualizationMeetsArt5XLVI false true := by decide

end Leis.Tests.CriminalGuarantees
