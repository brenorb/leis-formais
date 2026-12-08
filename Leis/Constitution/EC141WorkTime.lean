import Std

/-!
CF art. 7º XIII, XV e § 2º, com transições da EC 141/2026 preservada em
sources/support/emc141.htm. Datas civis e enquadramento contratual são entradas
certificadas; instantes pertencem a uma linha temporal comum e ordenada.
Trata de duração normal, não do total incluindo horas extraordinárias.
-/

namespace Leis.Constitution

structure EC141Timeline where
  publication : Nat
  twoMonthsAfterPublication : Nat
  oneYearAfterPublication : Nat
  oneYearAfterTwoMonthDeadline : Nat
  publicationBeforeFirst : publication < twoMonthsAfterPublication
  firstBeforeYear : twoMonthsAfterPublication < oneYearAfterPublication
  yearBeforeFinal : oneYearAfterPublication < oneYearAfterTwoMonthDeadline

inductive EC141WorkTimePhase where
  | beforeFirstReduction
  | intermediate42Hours
  | final40Hours
  deriving DecidableEq, Repr

def ec141WorkTimePhase (timeline : EC141Timeline) (time : Nat) : EC141WorkTimePhase :=
  if time < timeline.twoMonthsAfterPublication then .beforeFirstReduction
  else if time < timeline.oneYearAfterTwoMonthDeadline then .intermediate42Hours
  else .final40Hours

/-- Patamar anterior de 44 horas; redução a 42 e depois a 40 horas normais. -/
def ec141GeneralWeeklyMaximumMinutes (timeline : EC141Timeline) (time : Nat) : Nat :=
  match ec141WorkTimePhase timeline time with
  | .beforeFirstReduction => 44 * 60
  | .intermediate42Hours => 42 * 60
  | .final40Hours => 40 * 60

theorem ec141_final_limit_starts_at_final_deadline (timeline : EC141Timeline) :
    ec141GeneralWeeklyMaximumMinutes timeline timeline.oneYearAfterTwoMonthDeadline = 2400 := by
  have := timeline.firstBeforeYear
  have := timeline.yearBeforeFinal
  simp [ec141GeneralWeeklyMaximumMinutes, ec141WorkTimePhase, show
    ¬ timeline.oneYearAfterTwoMonthDeadline < timeline.twoMonthsAfterPublication by omega]

theorem ec141_weekly_limits_do_not_increase (timeline : EC141Timeline) (first second : Nat)
    (ordered : first ≤ second) :
    ec141GeneralWeeklyMaximumMinutes timeline second ≤ ec141GeneralWeeklyMaximumMinutes timeline first := by
  by_cases secondFirst : second < timeline.twoMonthsAfterPublication
  · have firstFirst : first < timeline.twoMonthsAfterPublication := by omega
    simp [ec141GeneralWeeklyMaximumMinutes, ec141WorkTimePhase, secondFirst, firstFirst]
  · by_cases secondFinal : second < timeline.oneYearAfterTwoMonthDeadline
    · by_cases firstFirst : first < timeline.twoMonthsAfterPublication
      · simp [ec141GeneralWeeklyMaximumMinutes, ec141WorkTimePhase, secondFirst, secondFinal, firstFirst]
      · have firstNotFinal : first < timeline.oneYearAfterTwoMonthDeadline := by omega
        simp [ec141GeneralWeeklyMaximumMinutes, ec141WorkTimePhase, secondFirst, secondFinal, firstFirst, firstNotFinal]
    · by_cases firstFirst : first < timeline.twoMonthsAfterPublication
      · simp [ec141GeneralWeeklyMaximumMinutes, ec141WorkTimePhase, secondFirst, secondFinal, firstFirst]
      · by_cases firstFinal : first < timeline.oneYearAfterTwoMonthDeadline <;>
          simp [ec141GeneralWeeklyMaximumMinutes, ec141WorkTimePhase, secondFirst, secondFinal, firstFirst, firstFinal]

structure EC141EmployeeFacts where
  higherEducationDiploma : Bool
  monthlyRemuneration : Nat
  rgpsBenefitCeiling : Nat
  rgpsCeilingPositive : 0 < rgpsBenefitCeiling
  publicEmployee : Bool
  employerVoluntarilyAppliesTimeRules : Bool
  collectiveInstrumentAppliesTimeRules : Bool

/-- Art. 8º: limiar de 2,5 vezes o teto, preservando as ressalvas legais. -/
def ec141Article8TimeExemption (timeline : EC141Timeline) (time : Nat) (facts : EC141EmployeeFacts) : Prop :=
  timeline.publication ≤ time ∧ facts.higherEducationDiploma = true ∧
  5 * facts.rgpsBenefitCeiling ≤ 2 * facts.monthlyRemuneration ∧ facts.publicEmployee = false ∧
  facts.employerVoluntarilyAppliesTimeRules = false ∧ facts.collectiveInstrumentAppliesTimeRules = false

instance (timeline : EC141Timeline) (time : Nat) (facts : EC141EmployeeFacts) :
    Decidable (ec141Article8TimeExemption timeline time facts) := by
  unfold ec141Article8TimeExemption
  infer_instance

theorem public_employee_not_exempt_under_ec141_article8 (timeline : EC141Timeline) (time : Nat)
    (facts : EC141EmployeeFacts) (publicEmployment : facts.publicEmployee = true) :
    ¬ ec141Article8TimeExemption timeline time facts := by
  simp [ec141Article8TimeExemption, publicEmployment]

theorem collective_time_rule_prevents_ec141_exemption (timeline : EC141Timeline) (time : Nat)
    (facts : EC141EmployeeFacts) (collectiveRule : facts.collectiveInstrumentAppliesTimeRules = true) :
    ¬ ec141Article8TimeExemption timeline time facts := by
  simp [ec141Article8TimeExemption, collectiveRule]

structure EC141PublicContractFacts (timeline : EC141Timeline) where
  coveredExistingPublicContract : Bool
  addendumFormalizedAt : Option Nat
  addendumAfterPublication : ∀ time ∈ addendumFormalizedAt, timeline.publication ≤ time

/-- Art. 9º: aditamento ou fim do prazo de um ano, o que ocorrer primeiro.
    Antes do primeiro patamar geral, aditamento não antecipa a redução. -/
def ec141PublicContractReductionDeferred (timeline : EC141Timeline) (time : Nat)
    (contract : EC141PublicContractFacts timeline) : Prop :=
  contract.coveredExistingPublicContract = true ∧ time < timeline.oneYearAfterPublication ∧
    match contract.addendumFormalizedAt with
    | none => True
    | some formalized => time < formalized

instance (timeline : EC141Timeline) (time : Nat) (contract : EC141PublicContractFacts timeline) :
    Decidable (ec141PublicContractReductionDeferred timeline time contract) := by
  unfold ec141PublicContractReductionDeferred
  cases contract.addendumFormalizedAt <;> infer_instance

def ec141WeeklyMaximumForContractMinutes (timeline : EC141Timeline) (time : Nat)
    (contract : EC141PublicContractFacts timeline) : Nat :=
  if ec141PublicContractReductionDeferred timeline time contract then 44 * 60
  else ec141GeneralWeeklyMaximumMinutes timeline time

theorem ec141_public_contract_cannot_defer_beyond_year (timeline : EC141Timeline) (time : Nat)
    (contract : EC141PublicContractFacts timeline) (deadline : timeline.oneYearAfterPublication ≤ time) :
    ¬ ec141PublicContractReductionDeferred timeline time contract := by
  intro deferred
  have := deferred.2.1
  omega

theorem ec141_addendum_stops_contract_deferral (timeline : EC141Timeline) (time formalized : Nat)
    (contract : EC141PublicContractFacts timeline) (recorded : contract.addendumFormalizedAt = some formalized)
    (alreadyFormalized : formalized ≤ time) : ¬ ec141PublicContractReductionDeferred timeline time contract := by
  intro deferred
  have later := deferred.2.2
  simp only [recorded] at later
  omega

inductive EC141WeeklyLimitResult where
  | bounded (maximumNormalMinutes : Nat)
  | timeRulesExcludedUnderArticle8
  deriving DecidableEq, Repr

def ec141ApplicableWeeklyLimit (timeline : EC141Timeline) (time : Nat)
    (employee : EC141EmployeeFacts) (contract : EC141PublicContractFacts timeline) : EC141WeeklyLimitResult :=
  if ec141Article8TimeExemption timeline time employee then .timeRulesExcludedUnderArticle8
  else .bounded (ec141WeeklyMaximumForContractMinutes timeline time contract)

/-- Art. 4º: jornada contratada já inferior a 40 h não é reduzida proporcionalmente
    pela emenda. A função indica teto preservado; não proíbe redução voluntária. -/
def ec141PreservedContractUpperBound (priorContractedWeeklyMinutes applicableMaximum : Nat) : Nat :=
  min priorContractedWeeklyMinutes applicableMaximum

theorem already_shorter_schedule_has_no_proportional_reduction (prior maximum : Nat)
    (alreadyShorter : prior ≤ 2400) (constitutionalFloor : 2400 ≤ maximum) :
    ec141PreservedContractUpperBound prior maximum = prior := by
  unfold ec141PreservedContractUpperBound
  exact Nat.min_eq_left (by omega)

/-- Art. 2º: teste sobre uma base remuneratória certificada, sem usar uma
    exceção geral de negociação coletiva para a implementação da emenda. -/
def ec141ImplementationPreservesSalary (before after : Nat) : Prop := before ≤ after

instance (before after : Nat) : Decidable (ec141ImplementationPreservesSalary before after) := by
  unfold ec141ImplementationPreservesSalary
  infer_instance

theorem ec141_reduction_cannot_lower_salary (before after : Nat) (reduced : after < before) :
    ¬ ec141ImplementationPreservesSalary before after := by
  unfold ec141ImplementationPreservesSalary
  omega

def ec141ImplementationPreservesSalaryAndFloor (salaryBefore salaryAfter floorBefore floorAfter : Nat) : Prop :=
  ec141ImplementationPreservesSalary salaryBefore salaryAfter ∧
  ec141ImplementationPreservesSalary floorBefore floorAfter

instance (salaryBefore salaryAfter floorBefore floorAfter : Nat) :
    Decidable (ec141ImplementationPreservesSalaryAndFloor salaryBefore salaryAfter floorBefore floorAfter) := by
  unfold ec141ImplementationPreservesSalaryAndFloor
  infer_instance

theorem ec141_unchanged_total_does_not_authorize_lower_floor
    (salary floorBefore floorAfter : Nat) (floorReduced : floorAfter < floorBefore) :
    ¬ ec141ImplementationPreservesSalaryAndFloor salary salary floorBefore floorAfter := by
  intro preserved
  exact ec141_reduction_cannot_lower_salary floorBefore floorAfter floorReduced preserved.2

structure EC141RestFacts where
  priorWeeklyPaidRestCompliant : Bool
  twoPaidRestDaysProvided : Bool
  compensatoryCollectiveInstrumentCertified : Bool
  monthlyAverageAtLeastTwoCertified : Bool
  paidRestWithinMaximumOneWorkWeekCertified : Bool
  deriving DecidableEq, Repr

/-- Vigência diferida do XV e exceção do § 2º. Média mensal e janela máxima são
    certificadas, sem substituir mês civil por quatro semanas ou por 30 dias. -/
def ec141WeeklyRestMeetsModeledConditions (timeline : EC141Timeline) (time : Nat) (facts : EC141RestFacts) : Prop :=
  if time < timeline.twoMonthsAfterPublication then facts.priorWeeklyPaidRestCompliant = true
  else facts.twoPaidRestDaysProvided = true ∨
    (facts.compensatoryCollectiveInstrumentCertified = true ∧ facts.monthlyAverageAtLeastTwoCertified = true ∧
      facts.paidRestWithinMaximumOneWorkWeekCertified = true)

instance (timeline : EC141Timeline) (time : Nat) (facts : EC141RestFacts) :
    Decidable (ec141WeeklyRestMeetsModeledConditions timeline time facts) := by
  unfold ec141WeeklyRestMeetsModeledConditions
  split <;> infer_instance

theorem ec141_averaging_exception_needs_maximum_work_week_rest
    (timeline : EC141Timeline) (time : Nat) (facts : EC141RestFacts)
    (afterFirstDeadline : timeline.twoMonthsAfterPublication ≤ time)
    (notOrdinaryTwoDays : facts.twoPaidRestDaysProvided = false)
    (met : ec141WeeklyRestMeetsModeledConditions timeline time facts) :
    facts.paidRestWithinMaximumOneWorkWeekCertified = true := by
  have notBefore : ¬ time < timeline.twoMonthsAfterPublication := by omega
  simp only [ec141WeeklyRestMeetsModeledConditions, notBefore, ↓reduceIte,
    notOrdinaryTwoDays, Bool.false_eq_true, false_or] at met
  exact met.2.2

end Leis.Constitution
