import Leis

namespace Leis.Tests.RightsFramework
open Constitution

def guarantees : Art5InstitutionalProtection := ⟨true, false, fun _ => true⟩
def noLifeProtection : Art5InstitutionalProtection :=
  ⟨true, false, fun right => right != .life⟩

example : art5PersonProtectionEstablished ⟨true, false, false⟩ guarantees := by decide
example : art5PersonProtectionEstablished ⟨false, true, false⟩ guarantees := by decide
example : art5PersonProtectionEstablished ⟨false, false, true⟩ guarantees := by decide
example : ¬ art5PersonProtectionEstablished ⟨true, false, false⟩ noLifeProtection := by decide
example : ¬ art5PersonProtectionEstablished ⟨false, false, false⟩ guarantees := by decide
example : ¬ (Art5InstitutionalProtection.mk true true (fun _ => true)).meetsCaput := by decide

-- A distinção depende de justificação constitucional, não de seu rótulo legal.
example : (SexEqualityTreatment.mk true false true false).meetsArt5I := by decide
example : ¬ (SexEqualityTreatment.mk true false false false).meetsArt5I := by decide
example : ¬ (SexEqualityTreatment.mk false true false false).meetsArt5I := by decide
example : (FundamentalNormApplication.mk true true true).meetsArt5Paragraph1 := by decide
example : ¬ (FundamentalNormApplication.mk true false true).meetsArt5Paragraph1 := by decide

example : openCatalogueTreatmentMeetsArt5Paragraph2 ⟨.constitutionalRegime, true⟩ false := by decide
example : ¬ openCatalogueTreatmentMeetsArt5Paragraph2 ⟨.constitutionalPrinciples, true⟩ true := by decide
example : ¬ openCatalogueTreatmentMeetsArt5Paragraph2 ⟨.internationalTreaty true, true⟩ true := by decide
example : ¬ (OpenCatalogueRightClaim.mk (.internationalTreaty false) true).qualifiedForArt5Paragraph2 := by decide
example : ¬ (OpenCatalogueRightClaim.mk .constitutionalPrinciples false).qualifiedForArt5Paragraph2 := by decide

example : ¬ (InternationalCriminalCourtRecognition.mk true true false).meetsArt5Paragraph4 := by decide
example : (InternationalCriminalCourtRecognition.mk true true true).meetsArt5Paragraph4 ∧
    ¬ extraditionPassesArt5NationalityBars (.brazilian .native) true true false := by decide

end Leis.Tests.RightsFramework
