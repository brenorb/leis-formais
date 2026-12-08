import Leis.Constitution.EC141WorkTime

/-!
Recortes do art. 7º. Valores monetários comparam a mesma base temporal e
remuneratória, certificada; não há cálculo de folha, incidências ou reflexos.
As condições constitucionais são verificadas por inciso, sem declarar a
validade integral de contrato ou escala. Tempo de trabalho normal é distinto
do tempo total com horas extraordinárias.
-/

namespace Leis.Constitution

def salaryReductionMeetsArt7VI (before after : Nat) (collectiveReductionCertified : Bool) : Prop :=
  before ≤ after ∨ collectiveReductionCertified = true

instance (before after : Nat) (collective : Bool) : Decidable (salaryReductionMeetsArt7VI before after collective) := by
  unfold salaryReductionMeetsArt7VI
  infer_instance

theorem salary_cut_needs_collective_exception (before after : Nat) (collective : Bool)
    (cut : after < before) (met : salaryReductionMeetsArt7VI before after collective) : collective = true := by
  cases met with
  | inl h => omega
  | inr h => exact h

theorem general_collective_exception_does_not_waive_ec141_salary_guarantee (before after : Nat)
    (cut : after < before) : salaryReductionMeetsArt7VI before after true ∧
      ¬ ec141ImplementationPreservesSalary before after := by
  exact ⟨Or.inr rfl, ec141_reduction_cannot_lower_salary before after cut⟩

def variablePayMeetsArt7VII (applicableMinimum actualPay : Nat) : Prop := applicableMinimum ≤ actualPay

instance (minimum actual : Nat) : Decidable (variablePayMeetsArt7VII minimum actual) := by
  unfold variablePayMeetsArt7VII
  infer_instance

def nightPayMeetsArt7IX (ordinaryDayUnitPay nightUnitPay : Nat) : Prop := ordinaryDayUnitPay < nightUnitPay

instance (day night : Nat) : Decidable (nightPayMeetsArt7IX day night) := by
  unfold nightPayMeetsArt7IX
  infer_instance

/-- XIII, regra diária geral: compensação ou arranjo transitório devem ser
    juridicamente certificados; o módulo não presume validade de qualquer CBA. -/
def normalDailyWorkMeetsArt7XIII (normalMinutes : Nat) (qualifiedCollectiveArrangement : Bool) : Prop :=
  normalMinutes ≤ 8 * 60 ∨ qualifiedCollectiveArrangement = true

instance (minutes : Nat) (collective : Bool) : Decidable (normalDailyWorkMeetsArt7XIII minutes collective) := by
  unfold normalDailyWorkMeetsArt7XIII
  infer_instance

def rotatingShiftMeetsArt7XIV (continuousRotatingShift collectiveNegotiationCertified : Bool)
    (normalMinutes : Nat) : Prop :=
  continuousRotatingShift = false ∨ normalMinutes ≤ 6 * 60 ∨ collectiveNegotiationCertified = true

instance (rotating collective : Bool) (minutes : Nat) : Decidable (rotatingShiftMeetsArt7XIV rotating collective minutes) := by
  unfold rotatingShiftMeetsArt7XIV
  infer_instance

theorem rotating_shift_above_six_hours_needs_collective_exception (minutes : Nat) (collective : Bool)
    (above : 360 < minutes) (met : rotatingShiftMeetsArt7XIV true collective minutes) : collective = true := by
  simp only [rotatingShiftMeetsArt7XIV, Bool.true_eq_false, false_or] at met
  cases met with
  | inl h => omega
  | inr h => exact h

def overtimePayMeetsArt7XVI (ordinaryUnitPay extraordinaryUnitPay : Nat) : Prop :=
  3 * ordinaryUnitPay ≤ 2 * extraordinaryUnitPay

instance (ordinary extraordinary : Nat) : Decidable (overtimePayMeetsArt7XVI ordinary extraordinary) := by
  unfold overtimePayMeetsArt7XVI
  infer_instance

theorem overtime_minimum_strictly_above_positive_normal_pay (ordinary extraordinary : Nat)
    (positive : 0 < ordinary) (met : overtimePayMeetsArt7XVI ordinary extraordinary) : ordinary < extraordinary := by
  unfold overtimePayMeetsArt7XVI at met
  omega

def vacationPayMeetsArt7XVII (normalSalary vacationRemuneration : Nat) : Prop :=
  4 * normalSalary ≤ 3 * vacationRemuneration

instance (normal vacation : Nat) : Decidable (vacationPayMeetsArt7XVII normal vacation) := by
  unfold vacationPayMeetsArt7XVII
  infer_instance

theorem vacation_cannot_omit_constitutional_third (normal : Nat) (positive : 0 < normal) :
    ¬ vacationPayMeetsArt7XVII normal normal := by
  unfold vacationPayMeetsArt7XVII
  omega

def maternityLeaveMeetsArt7XVIII (days : Nat) (employmentPreserved salaryPreserved : Bool) : Prop :=
  120 ≤ days ∧ employmentPreserved = true ∧ salaryPreserved = true

instance (days : Nat) (employment salary : Bool) : Decidable (maternityLeaveMeetsArt7XVIII days employment salary) := by
  unfold maternityLeaveMeetsArt7XVIII
  infer_instance

def priorNoticeMeetsArt7XXI (days : Nat) (proportionalityToServiceCertified : Bool) : Prop :=
  30 ≤ days ∧ proportionalityToServiceCertified = true

instance (days : Nat) (proportionality : Bool) : Decidable (priorNoticeMeetsArt7XXI days proportionality) := by
  unfold priorNoticeMeetsArt7XXI
  infer_instance

def childAssistanceAgeMeetsArt7XXV (completedAgeYears : Nat) (workerChildOrDependent : Bool) : Prop :=
  completedAgeYears ≤ 5 ∧ workerChildOrDependent = true

instance (age : Nat) (dependent : Bool) : Decidable (childAssistanceAgeMeetsArt7XXV age dependent) := by
  unfold childAssistanceAgeMeetsArt7XXV
  infer_instance

/-- Seguro obrigatório e indenização no ramo de dolo/culpa do XXVIII.
    Não afasta responsabilidade objetiva reconhecida por outros fundamentos. -/
def accidentProtectionMeetsArt7XXVIII (employerInsuranceProvided employerIntentOrFaultEstablished
    civilIndemnityRecognized : Bool) : Prop :=
  employerInsuranceProvided = true ∧
    (employerIntentOrFaultEstablished = true → civilIndemnityRecognized = true)

instance (insurance fault indemnity : Bool) : Decidable (accidentProtectionMeetsArt7XXVIII insurance fault indemnity) := by
  unfold accidentProtectionMeetsArt7XXVIII
  infer_instance

theorem accident_insurance_does_not_replace_fault_indemnity :
    ¬ accidentProtectionMeetsArt7XXVIII true true false := by decide

structure MinorWorkFacts where
  completedAgeYears : Nat
  apprenticeshipCertified : Bool
  nightWork : Bool
  dangerousWork : Bool
  unhealthyWork : Bool
  deriving DecidableEq, Repr

def minorWorkMeetsArt7XXXIII (facts : MinorWorkFacts) : Prop :=
  (16 ≤ facts.completedAgeYears ∨ (14 ≤ facts.completedAgeYears ∧ facts.apprenticeshipCertified = true)) ∧
  (18 ≤ facts.completedAgeYears ∨ (facts.nightWork = false ∧ facts.dangerousWork = false ∧ facts.unhealthyWork = false))

instance (facts : MinorWorkFacts) : Decidable (minorWorkMeetsArt7XXXIII facts) := by
  unfold minorWorkMeetsArt7XXXIII
  infer_instance

theorem younger_than_fourteen_cannot_work_under_art7XXXIII (facts : MinorWorkFacts)
    (young : facts.completedAgeYears < 14) : ¬ minorWorkMeetsArt7XXXIII facts := by
  intro met
  have base := met.1
  omega

theorem minor_night_work_not_saved_by_apprenticeship (facts : MinorWorkFacts)
    (under18 : facts.completedAgeYears < 18) (night : facts.nightWork = true) :
    ¬ minorWorkMeetsArt7XXXIII facts := by
  intro met
  cases met.2 with
  | inl older => omega
  | inr safe => simp [night] at safe

/-- § 1º: apenas as listas constitucionais expressas, não todo o direito doméstico. -/
def domesticDirectClauses : List Nat := [4, 6, 7, 8, 10, 13, 15, 16, 17, 18, 19, 21, 22, 24, 26, 30, 31, 33]
def domesticStatutoryClauses : List Nat := [1, 2, 3, 9, 12, 25, 28]

def domesticClauseExpresslyCoveredUnderArt7Paragraph1 (clause : Nat) (statutoryConditionsCertified : Bool) : Prop :=
  clause ∈ domesticDirectClauses ∨ (clause ∈ domesticStatutoryClauses ∧ statutoryConditionsCertified = true)

instance (clause : Nat) (conditions : Bool) :
    Decidable (domesticClauseExpresslyCoveredUnderArt7Paragraph1 clause conditions) := by
  unfold domesticClauseExpresslyCoveredUnderArt7Paragraph1
  infer_instance

theorem domestic_clause_lists_are_disjoint :
    ∀ clause ∈ domesticDirectClauses, clause ∉ domesticStatutoryClauses := by decide

theorem domestic_normal_duration_is_in_direct_list :
    domesticClauseExpresslyCoveredUnderArt7Paragraph1 13 false := by decide

end Leis.Constitution
