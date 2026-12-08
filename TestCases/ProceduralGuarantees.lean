import Leis

namespace Leis.Tests.ProceduralGuarantees
open Constitution

example : ¬ extraditionPassesArt5NationalityBars (.brazilian .native) true true false := by decide
example : extraditionPassesArt5NationalityBars (.brazilian .naturalized) true false false := by decide
example : extraditionPassesArt5NationalityBars (.brazilian .naturalized) false true false := by decide
example : ¬ extraditionPassesArt5NationalityBars (.brazilian .naturalized) false false false := by decide
example : ¬ extraditionPassesArt5NationalityBars .foreign false false true := by decide
example : ¬ extraditionPassesArt5NationalityBars .foreign true true true := by decide
example : extraditionPassesArt5NationalityBars .foreign false false false := by decide

def guarantees : Constitution.ProceduralGuarantees :=
  ⟨true, true, true, true, true, true, true, true, true, true, true⟩
example : guarantees.meetsArt5LIIIToLV := by decide
example : ¬ ({ guarantees with authorityCompetentCertified := false } : Constitution.ProceduralGuarantees).meetsArt5LIIIToLV := by decide
example : ¬ ({ guarantees with dueProcessSatisfiedCertified := false } : Constitution.ProceduralGuarantees).meetsArt5LIIIToLV := by decide
example : ¬ ({ guarantees with adversarialHearingAssured := false } : Constitution.ProceduralGuarantees).meetsArt5LIIIToLV := by decide
example : ¬ ({ guarantees with fullDefenseWithInherentMeansAndRemediesAssured := false } : Constitution.ProceduralGuarantees).meetsArt5LIIIToLV := by decide
-- A garantia não se limita a processos judiciais, nem só à privação de liberdade.
example : ¬ (Constitution.ProceduralGuarantees.mk false false false false true false
    false false false false false).meetsArt5LIIIToLV := by decide
example : ¬ (Constitution.ProceduralGuarantees.mk false false false false false false
    false true false true false).meetsArt5LIIIToLV := by decide
example : (Constitution.ProceduralGuarantees.mk false false false false false false
    false false true true true).meetsArt5LIIIToLV := by decide

example : ¬ evidenceAdmissionMeetsArt5LVI true true := by decide
example : evidenceAdmissionMeetsArt5LVI true false := by decide
example : evidenceAdmissionMeetsArt5LVI false false := by decide
example : ¬ guiltTreatmentMeetsArt5LVII true false := by decide
example : guiltTreatmentMeetsArt5LVII false false := by decide
example : guiltTreatmentMeetsArt5LVII true true := by decide
example : (ArrestGrounds.mk false true true true false false).meetsArt5LXI ∧
    ¬ guiltTreatmentMeetsArt5LVII true false := by decide

example : criminalIdentificationMeetsArt5LVIII true true true := by decide
example : ¬ criminalIdentificationMeetsArt5LVIII true true false := by decide
example : criminalIdentificationMeetsArt5LVIII true false false := by decide
example : subsidiaryPrivateProsecutionGroundUnderArt5LIX true true := by decide
example : ¬ subsidiaryPrivateProsecutionGroundUnderArt5LIX true false := by decide
example : ¬ subsidiaryPrivateProsecutionGroundUnderArt5LIX false true := by decide
example : proceduralPublicityRestrictionMeetsArt5LX true true true false := by decide
example : proceduralPublicityRestrictionMeetsArt5LX true true false true := by decide
example : ¬ proceduralPublicityRestrictionMeetsArt5LX true true false false := by decide
example : ¬ proceduralPublicityRestrictionMeetsArt5LX true false true true := by decide
example : proceduralPublicityRestrictionMeetsArt5LX false false false false := by decide
example : ¬ legislativeJudicialAccessMeetsArt5XXXV true true := by decide
example : legislativeJudicialAccessMeetsArt5XXXV true false := by decide
example : ¬ tribunalArrangementMeetsArt5XXXVII true := by decide
example : tribunalArrangementMeetsArt5XXXVII false := by decide
example : processDurationGuaranteesMeetArt5LXXVIII true true true := by decide
example : ¬ processDurationGuaranteesMeetArt5LXXVIII true true false := by decide
example : ¬ processDurationGuaranteesMeetArt5LXXVIII true false true := by decide

end Leis.Tests.ProceduralGuarantees
