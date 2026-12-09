import Leis.Constitution.FederalCongressComposition

/-!
Art. 57 caput e §§ 1º–2º: datas nominais, primeiro dia útil e recesso de julho.
A sequência começa na data nominal e contém dias civis consecutivos; validade
do calendário e feriados é certificada. O algoritmo prova a escolha mínima.
-/
namespace Leis.Constitution

inductive OrdinaryLegislativeBoundary where
  | firstPeriodStart
  | firstPeriodEnd
  | secondPeriodStart
  | secondPeriodEnd
  deriving DecidableEq, Repr

def OrdinaryLegislativeBoundary.monthDay : OrdinaryLegislativeBoundary → Nat × Nat
  | .firstPeriodStart => (2, 2)
  | .firstPeriodEnd => (7, 17)
  | .secondPeriodStart => (8, 1)
  | .secondPeriodEnd => (12, 22)

inductive LegislativeWeekday where
  | monday | tuesday | wednesday | thursday | friday | saturday | sunday
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr

structure LegislativeCalendarDay where
  weekday : LegislativeWeekday
  applicableHoliday : Bool
  deriving DecidableEq, Repr

def LegislativeCalendarDay.isBusinessDay (day : LegislativeCalendarDay) : Bool :=
  day.weekday != .saturday && day.weekday != .sunday && !day.applicableHoliday

def firstLegislativeBusinessOffset : List LegislativeCalendarDay → Option Nat
  | [] => none
  | day :: tail => if day.isBusinessDay then some 0 else (firstLegislativeBusinessOffset tail).map (· + 1)

theorem business_start_has_zero_transfer (day : LegislativeCalendarDay) (tail : List LegislativeCalendarDay)
    (business : day.isBusinessDay = true) : firstLegislativeBusinessOffset (day :: tail) = some 0 := by
  simp [firstLegislativeBusinessOffset, business]

theorem nonbusiness_start_cannot_have_zero_transfer (day : LegislativeCalendarDay) (tail : List LegislativeCalendarDay)
    (closed : day.isBusinessDay = false) : firstLegislativeBusinessOffset (day :: tail) ≠ some 0 := by
  simp [firstLegislativeBusinessOffset, closed]

theorem computed_first_business_day_is_business_and_minimal (days : List LegislativeCalendarDay) (offset : Nat)
    (found : firstLegislativeBusinessOffset days = some offset) :
    (∃ day, days[offset]? = some day ∧ day.isBusinessDay = true) ∧
    ∀ index < offset, ∀ day, days[index]? = some day → day.isBusinessDay = false := by
  induction days generalizing offset with
  | nil => simp [firstLegislativeBusinessOffset] at found
  | cons head tail ih =>
    by_cases business : head.isBusinessDay = true
    · have zero : offset = 0 := by simpa [firstLegislativeBusinessOffset, business] using found.symm
      subst offset
      exact ⟨⟨head, by simp, business⟩, by intro index bound; omega⟩
    · have closed : head.isBusinessDay = false := Bool.eq_false_iff.mpr business
      cases rest : firstLegislativeBusinessOffset tail with
      | none => simp [firstLegislativeBusinessOffset, closed, rest] at found
      | some prior =>
        have successor : prior + 1 = offset := by simpa [firstLegislativeBusinessOffset, closed, rest] using found
        subst offset
        obtain ⟨⟨chosen, member, chosenBusiness⟩, minimal⟩ := ih prior rest
        refine ⟨⟨chosen, by simpa using member, chosenBusiness⟩, ?_⟩
        intro index bound day present
        cases index with
        | zero =>
          have same : head = day := by simpa using present
          subst day; exact closed
        | succ earlier => exact minimal earlier (by omega) day (by simpa using present)

structure ConstitutionalMeetingTransfer where
  boundary : OrdinaryLegislativeBoundary
  nominalMonthDay : Nat × Nat
  nominalCivilOrder : Nat
  selectedCivilOrder : Nat
  consecutiveDaysFromNominal : List LegislativeCalendarDay
  calendarAndMeetingApplicabilityQualifiedCertified : Bool
  deriving DecidableEq, Repr

def ConstitutionalMeetingTransfer.meetsArt57Paragraph1Recut (meeting : ConstitutionalMeetingTransfer) : Prop :=
  meeting.calendarAndMeetingApplicabilityQualifiedCertified = true ∧ meeting.nominalMonthDay = meeting.boundary.monthDay ∧
  (firstLegislativeBusinessOffset meeting.consecutiveDaysFromNominal).map (meeting.nominalCivilOrder + ·) = some meeting.selectedCivilOrder
instance (meeting : ConstitutionalMeetingTransfer) : Decidable meeting.meetsArt57Paragraph1Recut := by
  unfold ConstitutionalMeetingTransfer.meetsArt57Paragraph1Recut; infer_instance

theorem qualified_meeting_transfer_uses_first_business_day (meeting : ConstitutionalMeetingTransfer)
    (h : meeting.meetsArt57Paragraph1Recut) :
    ∃ offset, meeting.selectedCivilOrder = meeting.nominalCivilOrder + offset ∧
      (∃ day, meeting.consecutiveDaysFromNominal[offset]? = some day ∧ day.isBusinessDay = true) ∧
      ∀ index < offset, ∀ day, meeting.consecutiveDaysFromNominal[index]? = some day → day.isBusinessDay = false := by
  have selected := h.2.2
  cases found : firstLegislativeBusinessOffset meeting.consecutiveDaysFromNominal with
  | none => simp [found] at selected
  | some offset =>
    have same : meeting.selectedCivilOrder = meeting.nominalCivilOrder + offset := by simpa [found] using selected.symm
    exact ⟨offset, same, computed_first_business_day_is_business_and_minimal _ _ found⟩

theorem qualified_meeting_transfer_never_anticipates_nominal_date (meeting : ConstitutionalMeetingTransfer)
    (h : meeting.meetsArt57Paragraph1Recut) : meeting.nominalCivilOrder ≤ meeting.selectedCivilOrder := by
  obtain ⟨offset, date, _⟩ := qualified_meeting_transfer_uses_first_business_day meeting h
  omega

inductive FederalBudgetProjectKind where
  | budgetGuidelines
  | annualBudget
  | multiannualPlan
  deriving DecidableEq, Repr

structure JulyLegislativeInterruption where
  projectKind : FederalBudgetProjectKind
  approvedByCongressCertified : Bool
  projectIdentityAndApplicableSessionQualifiedCertified : Bool
  deriving DecidableEq, Repr

/-- Condição da LDO: não exige sanção nem formaliza todo o art. 166. -/
def JulyLegislativeInterruption.meetsArt57Paragraph2Recut (pause : JulyLegislativeInterruption) : Prop :=
  pause.projectKind = .budgetGuidelines ∧ pause.approvedByCongressCertified = true ∧
  pause.projectIdentityAndApplicableSessionQualifiedCertified = true
instance (pause : JulyLegislativeInterruption) : Decidable pause.meetsArt57Paragraph2Recut := by
  unfold JulyLegislativeInterruption.meetsArt57Paragraph2Recut; infer_instance

theorem july_recess_requires_approval_of_budget_guidelines (pause : JulyLegislativeInterruption)
    (h : pause.meetsArt57Paragraph2Recut) : pause.projectKind = .budgetGuidelines ∧ pause.approvedByCongressCertified = true :=
  ⟨h.1, h.2.1⟩

theorem annual_budget_approval_cannot_replace_budget_guidelines (pause : JulyLegislativeInterruption)
    (annual : pause.projectKind = .annualBudget) : ¬ pause.meetsArt57Paragraph2Recut := by
  intro h
  have kind := h.1
  simp [annual] at kind

end Leis.Constitution
