import Leis

namespace Leis.Tests.PublicServicePersonnel
open Constitution

example : personnelPayStandardsMeetArt39Paragraph1 true true true := by decide
example : ¬ personnelPayStandardsMeetArt39Paragraph1 true true false := by decide
example : governmentSchoolMaintenanceMeetsArt39Paragraph2 .union true := by decide
example : ¬ governmentSchoolMaintenanceMeetsArt39Paragraph2 .federalDistrict false := by decide
example : ¬ governmentSchoolMaintenanceMeetsArt39Paragraph2 .state false := by decide
example : governmentSchoolCoursePromotionMeetsArt39Paragraph2 true true true := by decide
example : ¬ governmentSchoolCoursePromotionMeetsArt39Paragraph2 true true false := by decide
example : ¬ governmentSchoolCoursePromotionMeetsArt39Paragraph2 true false true := by decide
example : art7ClauseExpresslyExtendedByArt39Paragraph3 16 := by decide
example : art7ClauseExpresslyExtendedByArt39Paragraph3 30 := by decide
example : ¬ art7ClauseExpresslyExtendedByArt39Paragraph3 6 := by decide
example : ¬ art7ClauseExpresslyExtendedByArt39Paragraph3 21 := by decide
example : publicServantOvertimeMeetsArt39Paragraph3 true 100 150 := by decide
example : ¬ publicServantOvertimeMeetsArt39Paragraph3 true 100 149 := by decide
example : publicServantVacationPayMeetsArt39Paragraph3 true 300 400 := by decide
example : ¬ publicServantVacationPayMeetsArt39Paragraph3 true 300 399 := by decide
example : publicServantMaternityMeetsArt39Paragraph3 true 120 true true := by decide
example : ¬ publicServantMaternityMeetsArt39Paragraph3 true 119 true true := by decide
example : ¬ publicServantMaternityMeetsArt39Paragraph3 true 120 true false := by decide
example : differentiatedPublicAdmissionMeetsArt39Paragraph3 true true true := by decide
example : ¬ differentiatedPublicAdmissionMeetsArt39Paragraph3 true true false := by decide
example : ¬ differentiatedPublicAdmissionMeetsArt39Paragraph3 true false true := by decide
example : (MonthlyPublicSubsidy.mk true [] true).meetsArt39Paragraph4MonthlyRecut := by decide
example : ¬ (MonthlyPublicSubsidy.mk true [10] true).meetsArt39Paragraph4MonthlyRecut := by decide
example : ¬ (MonthlyPublicSubsidy.mk true [] false).meetsArt39Paragraph4MonthlyRecut := by decide
example : annualPaymentMeetsModeledTema484CompatibilityRoute .thirteenthSalary true true := by decide
example : annualPaymentMeetsModeledTema484CompatibilityRoute .vacationThird true true := by decide
example : ¬ annualPaymentMeetsModeledTema484CompatibilityRoute .thirteenthSalary false true := by decide
example : ¬ annualPaymentMeetsModeledTema484CompatibilityRoute .other true true := by decide

def publication : AnnualPublicPayValuesPublication := ⟨true, [1, 2], [2, 1], true, true⟩
example : publication.meetsArt39Paragraph6 := by decide
example : ¬ ({ publication with publishedPostOrEmploymentIdentities := [1] }).meetsArt39Paragraph6 := by decide
example : ¬ ({ publication with valuesFaithfullyPublishedCertified := false }).meetsArt39Paragraph6 := by decide
example : ¬ ({ publication with publicationWithinApplicableCivilAnnualCycleCertified := false }).meetsArt39Paragraph6 := by decide

def oldIncorporation : PublicPayAdvantageIncorporation := ⟨true, true, false, false, 99, 100, true, true⟩
example : oldIncorporation.meetsArt39Paragraph9AndEC103Article13Recut := by decide
example : ({ oldIncorporation with incorporationEffectiveCivilOrderIndex := 100 }).meetsArt39Paragraph9AndEC103Article13Recut := by decide
example : ¬ ({ oldIncorporation with incorporationEffectiveCivilOrderIndex := 101 }).meetsArt39Paragraph9AndEC103Article13Recut := by decide
example : ¬ ({ oldIncorporation with priorIncorporationLegallyEstablishedCertified := false }).meetsArt39Paragraph9AndEC103Article13Recut := by decide
example : ¬ ({ oldIncorporation with
    temporaryAdvantageQualifiedCertified := false
    confidenceFunctionLinkedAdvantageQualifiedCertified := true
    incorporationEffectiveCivilOrderIndex := 101 }).meetsArt39Paragraph9AndEC103Article13Recut := by decide
example : ¬ ({ oldIncorporation with
    temporaryAdvantageQualifiedCertified := false
    commissionedPositionLinkedAdvantageQualifiedCertified := true
    incorporationEffectiveCivilOrderIndex := 101 }).meetsArt39Paragraph9AndEC103Article13Recut := by decide
example : ({ oldIncorporation with
    incorporationIntoEffectivePositionPayOccurs := false
    incorporationEffectiveCivilOrderIndex := 101 }).meetsArt39Paragraph9AndEC103Article13Recut := by decide
example : ¬ ({ oldIncorporation with temporalAndMaterialFactsLegallyQualifiedCertified := false }).meetsArt39Paragraph9AndEC103Article13Recut := by decide

end Leis.Tests.PublicServicePersonnel
