import Leis

namespace Leis.Tests.PublicAccumulation
open Constitution

def teacher : PublicAccumulationBond := ⟨1, .position, .directAdministration, true, false, false, 40, 50, true⟩
def administrator : PublicAccumulationBond := ⟨2, .employment, .publicEnterprise, false, false, false, 40, 50, true⟩
def physician : PublicAccumulationBond := ⟨3, .employment, .foundation, false, true, true, 35, 50, true⟩
def nurse : PublicAccumulationBond := ⟨4, .position, .autarchy, false, true, true, 30, 50, true⟩

example : accumulationMeetsArt37XVIAndXVII [teacher, administrator] true := by decide
example : accumulationMeetsArt37XVIAndXVII [administrator, teacher] true := by decide
example : accumulationMeetsArt37XVIAndXVII [teacher, { teacher with identity := 5 }] true := by decide
example : accumulationMeetsArt37XVIAndXVII [physician, nurse] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [physician, { nurse with healthProfessionRegulatedCertified := false }] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [physician, { nurse with privativeHealthPositionOrEmploymentCertified := false }] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [administrator, { administrator with identity := 5 }] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [teacher, administrator] false := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [teacher, teacher] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [teacher, physician, nurse] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [teacher] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [teacher, { administrator with amountSubjectToCeiling := 51 }] true := by decide
example : ¬ accumulationMeetsArt37XVIAndXVII [teacher, { administrator with ceilingAndTaxableBaseLegallyQualifiedCertified := false }] true := by decide
/-- An admissible pair may exceed either ceiling when its two amounts are added. -/
example : accumulationMeetsArt37XVIAndXVII [teacher, administrator] true ∧
    teacher.amountSubjectToCeiling + administrator.amountSubjectToCeiling > teacher.applicableCeiling := by decide
example : accumulationMeetsArt37XVIAndXVII [teacher,
    { administrator with employmentForm := .function, employerClass := .directlyOrIndirectlyPubliclyControlledCompany }] true := by decide
example : accumulationMeetsArt37XVIAndXVII [teacher,
    { administrator with employerClass := .mixedEconomyCompany }] true := by decide

example : ¬ retiredPublicPayMeetsArt37Paragraph10 .article40 true .ordinary false true := by decide
example : ¬ retiredPublicPayMeetsArt37Paragraph10 .article42 true .ordinary false true := by decide
example : ¬ retiredPublicPayMeetsArt37Paragraph10 .article142 true .ordinary false true := by decide
example : retiredPublicPayMeetsArt37Paragraph10 .article40 true .ordinary true false := by decide
example : retiredPublicPayMeetsArt37Paragraph10 .article40 true .elective false true := by decide
example : retiredPublicPayMeetsArt37Paragraph10 .article142 true .commissionDeclaredInLawFreeAppointmentAndDismissal false true := by decide
example : ¬ retiredPublicPayMeetsArt37Paragraph10 .article40 true .commissionDeclaredInLawFreeAppointmentAndDismissal false false := by decide
example : retiredPublicPayMeetsArt37Paragraph10 .otherIncludingGeneralRegime true .ordinary false false := by decide
example : retiredPublicPayMeetsArt37Paragraph10 .article40 false .ordinary false false := by decide

example : article38RequiredOutcome .federal true = ⟨true, .notDeterminedByThisProvision⟩ := by decide
example : article38RequiredOutcome .state false = ⟨true, .notDeterminedByThisProvision⟩ := by decide
example : article38RequiredOutcome .district true = ⟨true, .notDeterminedByThisProvision⟩ := by decide
example : article38RequiredOutcome .mayor true = ⟨true, .choiceBetweenRemunerations⟩ := by decide
example : article38RequiredOutcome .councilor false = ⟨true, .choiceBetweenRemunerations⟩ := by decide
example : article38RequiredOutcome .councilor true = ⟨false, .publicJobAdvantagesAndElectiveRemuneration⟩ := by decide
example : mandateLeaveTimeCountsUnderArt38IV true .otherLegalEffect := by decide
example : ¬ mandateLeaveTimeCountsUnderArt38IV true .meritPromotion := by decide
example : ¬ mandateLeaveTimeCountsUnderArt38IV false .otherLegalEffect := by decide
example : mandatePensionAffiliationMeetsArt38V true true := by decide
example : ¬ mandatePensionAffiliationMeetsArt38V true false := by decide

end Leis.Tests.PublicAccumulation
