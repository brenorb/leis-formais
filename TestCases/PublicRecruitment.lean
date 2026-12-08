import Leis

namespace Leis.Tests.PublicRecruitment
open Constitution

example : administrationPrinciplesMeetArt37Caput .union .executive .direct (fun _ => true) := by decide
example : ¬ administrationPrinciplesMeetArt37Caput .union .judiciary .indirect
    (fun principle => principle != .legality) := by decide
example : publicPositionAccessMeetsArt37I .foreign true true := by decide
example : ¬ publicPositionAccessMeetsArt37I .foreign true false := by decide
example : ¬ publicPositionAccessMeetsArt37I .brazilian false false := by decide
example : ordinaryPublicInvestitureMeetsArt37II .examinationsAndQualifications true true := by decide
example : ¬ ordinaryPublicInvestitureMeetsArt37II .qualificationsOnly true true := by decide
example : ¬ ordinaryPublicInvestitureMeetsArt37II .examinations false true := by decide

def twoYears : CompetitionCivilTerm := ⟨2, false, true⟩
def lessThanOneYear : CompetitionCivilTerm := ⟨0, true, true⟩
example : (PublicCompetitionValidityPlan.mk twoYears [⟨true, true⟩]).meetsArt37III := by decide
example : ¬ (CompetitionCivilTerm.mk 2 true true).withinArt37IIITwoYearLimit := by decide
example : ¬ (PublicCompetitionValidityPlan.mk twoYears [⟨true, true⟩, ⟨true, true⟩]).meetsArt37III := by decide
example : (PublicCompetitionValidityPlan.mk lessThanOneYear [⟨true, true⟩]).meetsArt37III := by decide
example : ¬ (PublicCompetitionValidityPlan.mk lessThanOneYear [⟨false, true⟩]).meetsArt37III := by decide
example : ¬ priorCompetitionCallPriorityMeetsArt37IV true true true false := by decide

example : confidenceFunctionMeetsArt37V .advising true true := by decide
example : ¬ confidenceFunctionMeetsArt37V .advising false true := by decide
example : commissionedAppointmentMeetsArt37IIAndV .direction true true := by decide
example : ¬ commissionedAppointmentMeetsArt37IIAndV .other true true := by decide
example : ¬ commissionedAppointmentMeetsArt37IIAndV .management false true := by decide
example : (TemporaryPublicContract.mk true true true true).meetsArt37IX := by decide
example : ¬ (TemporaryPublicContract.mk true true false true).meetsArt37IX := by decide
example : ¬ (TemporaryPublicContract.mk false true true true).meetsArt37IX := by decide
example : ¬ recruitmentViolationResponseMeetsArt37Paragraph2 true false true := by decide
example : ¬ recruitmentViolationResponseMeetsArt37Paragraph2 true true false := by decide

end Leis.Tests.PublicRecruitment
