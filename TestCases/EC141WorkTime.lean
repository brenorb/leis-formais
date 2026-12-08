import Leis

namespace Leis.Tests.EC141WorkTime

open Constitution

-- Instantes de teste, não datas civis calculadas pelo módulo.
def timeline : EC141Timeline := ⟨0, 60, 360, 420, by decide, by decide, by decide⟩
def privateEmployee (salary : Nat) : EC141EmployeeFacts :=
  ⟨false, salary, 1000, by decide, false, false, false⟩
def ordinaryContract : EC141PublicContractFacts timeline := ⟨false, none, by simp⟩
def delayedContract : EC141PublicContractFacts timeline := ⟨true, none, by simp⟩
def earlyAddendum : EC141PublicContractFacts timeline := ⟨true, some 30, by simp [timeline]⟩
def laterAddendum : EC141PublicContractFacts timeline := ⟨true, some 200, by simp [timeline]⟩

example : ec141GeneralWeeklyMaximumMinutes timeline 59 = 2640 := by decide
example : ec141GeneralWeeklyMaximumMinutes timeline 60 = 2520 := by decide
example : ec141GeneralWeeklyMaximumMinutes timeline 419 = 2520 := by decide
example : ec141GeneralWeeklyMaximumMinutes timeline 420 = 2400 := by decide
example : ec141WeeklyMaximumForContractMinutes timeline 200 delayedContract = 2640 := by decide
example : ec141WeeklyMaximumForContractMinutes timeline 360 delayedContract = 2520 := by decide
example : ec141WeeklyMaximumForContractMinutes timeline 30 earlyAddendum = 2640 := by decide
example : ec141WeeklyMaximumForContractMinutes timeline 60 earlyAddendum = 2520 := by decide
example : ec141WeeklyMaximumForContractMinutes timeline 199 laterAddendum = 2640 := by decide
example : ec141WeeklyMaximumForContractMinutes timeline 200 laterAddendum = 2520 := by decide
example : ec141ApplicableWeeklyLimit timeline 420 (privateEmployee 2000) ordinaryContract = .bounded 2400 := by decide
example : ec141Article8TimeExemption timeline 0
    { privateEmployee 2500 with higherEducationDiploma := true } := by decide
example : ¬ ec141Article8TimeExemption timeline 0
    { privateEmployee 2499 with higherEducationDiploma := true } := by decide
example : ¬ ec141Article8TimeExemption timeline 0
    { privateEmployee 2500 with higherEducationDiploma := true, publicEmployee := true } := by decide
example : ¬ ec141Article8TimeExemption timeline 0
    { privateEmployee 2500 with higherEducationDiploma := true, employerVoluntarilyAppliesTimeRules := true } := by decide
example : ec141ApplicableWeeklyLimit timeline 420
    { privateEmployee 2500 with higherEducationDiploma := true } ordinaryContract = .timeRulesExcludedUnderArticle8 := by decide
example : ec141PreservedContractUpperBound (36 * 60) (40 * 60) = 36 * 60 := by decide
example : ¬ ec141ImplementationPreservesSalary 3000 2999 := by decide
example : ec141ImplementationPreservesSalary 3000 3000 := by decide
example : ¬ ec141ImplementationPreservesSalaryAndFloor 3000 3000 2000 1999 := by decide
example : ec141ImplementationPreservesSalaryAndFloor 3000 3000 2000 2000 := by decide

def oldRest : EC141RestFacts := ⟨true, false, false, false, false⟩
def averagedRest : EC141RestFacts := ⟨true, false, true, true, true⟩
example : ec141WeeklyRestMeetsModeledConditions timeline 59 oldRest := by decide
example : ¬ ec141WeeklyRestMeetsModeledConditions timeline 60 oldRest := by decide
example : ec141WeeklyRestMeetsModeledConditions timeline 60 averagedRest := by decide
example : ¬ ec141WeeklyRestMeetsModeledConditions timeline 60
    { averagedRest with paidRestWithinMaximumOneWorkWeekCertified := false } := by decide
example : ¬ ec141WeeklyRestMeetsModeledConditions timeline 60
    { averagedRest with compensatoryCollectiveInstrumentCertified := false } := by decide
-- A exclusão de duração no art. 8º não é usada como dispensa do repouso.
example : ec141Article8TimeExemption timeline 420
    { privateEmployee 2500 with higherEducationDiploma := true } ∧
    ¬ ec141WeeklyRestMeetsModeledConditions timeline 420 oldRest := by decide

end Leis.Tests.EC141WorkTime
