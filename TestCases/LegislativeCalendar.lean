import Leis

namespace Leis.Tests.LegislativeCalendar
open Constitution

def saturday : LegislativeCalendarDay := ⟨.saturday, false⟩
def sunday : LegislativeCalendarDay := ⟨.sunday, false⟩
def holidayMonday : LegislativeCalendarDay := ⟨.monday, true⟩
def tuesday : LegislativeCalendarDay := ⟨.tuesday, false⟩

example : OrdinaryLegislativeBoundary.firstPeriodStart.monthDay = (2, 2) := rfl
example : OrdinaryLegislativeBoundary.firstPeriodEnd.monthDay = (7, 17) := rfl
example : OrdinaryLegislativeBoundary.secondPeriodStart.monthDay = (8, 1) := rfl
example : OrdinaryLegislativeBoundary.secondPeriodEnd.monthDay = (12, 22) := rfl
example : saturday.isBusinessDay = false := rfl
example : sunday.isBusinessDay = false := rfl
example : holidayMonday.isBusinessDay = false := rfl
example : tuesday.isBusinessDay = true := rfl
example : firstLegislativeBusinessOffset [] = none := rfl
example : firstLegislativeBusinessOffset [saturday, sunday] = none := rfl
example : firstLegislativeBusinessOffset [saturday, sunday, holidayMonday, tuesday] = some 3 := rfl
example : firstLegislativeBusinessOffset [tuesday, ⟨.wednesday, false⟩] = some 0 := rfl
example : firstLegislativeBusinessOffset [⟨.friday, true⟩, saturday, sunday, ⟨.monday, false⟩] = some 3 := rfl

def transferred : ConstitutionalMeetingTransfer :=
  ⟨.firstPeriodStart, (2, 2), 100, 103, [saturday, sunday, holidayMonday, tuesday], true⟩
example : transferred.meetsArt57Paragraph1Recut := by decide
example : ¬ ({ transferred with selectedCivilOrder := 102 }).meetsArt57Paragraph1Recut := by decide
example : ¬ ({ transferred with selectedCivilOrder := 104 }).meetsArt57Paragraph1Recut := by decide
example : ¬ ({ transferred with selectedCivilOrder := 99 }).meetsArt57Paragraph1Recut := by decide
example : ¬ ({ transferred with nominalMonthDay := (2, 1) }).meetsArt57Paragraph1Recut := by decide
example : ¬ ({ transferred with calendarAndMeetingApplicabilityQualifiedCertified := false }).meetsArt57Paragraph1Recut := by decide
example : ¬ ({ transferred with consecutiveDaysFromNominal := [saturday, sunday] }).meetsArt57Paragraph1Recut := by decide
example : ({ transferred with
    nominalMonthDay := (8, 1)
    boundary := .secondPeriodStart }).meetsArt57Paragraph1Recut := by decide
example : ({ transferred with
    nominalMonthDay := (7, 17)
    boundary := .firstPeriodEnd }).meetsArt57Paragraph1Recut := by decide
example : ({ transferred with
    nominalMonthDay := (12, 22)
    boundary := .secondPeriodEnd }).meetsArt57Paragraph1Recut := by decide
example : ({ transferred with
    selectedCivilOrder := 100
    consecutiveDaysFromNominal := [tuesday, ⟨.wednesday, false⟩] }).meetsArt57Paragraph1Recut := by decide
example : ¬ ({ transferred with
    selectedCivilOrder := 101
    consecutiveDaysFromNominal := [tuesday, ⟨.wednesday, false⟩] }).meetsArt57Paragraph1Recut := by decide
example : transferred.nominalCivilOrder ≤ transferred.selectedCivilOrder :=
  qualified_meeting_transfer_never_anticipates_nominal_date transferred (by decide)

example : (JulyLegislativeInterruption.mk .budgetGuidelines true true).meetsArt57Paragraph2Recut := by decide
example : ¬ (JulyLegislativeInterruption.mk .budgetGuidelines false true).meetsArt57Paragraph2Recut := by decide
example : ¬ (JulyLegislativeInterruption.mk .annualBudget true true).meetsArt57Paragraph2Recut := by decide
example : ¬ (JulyLegislativeInterruption.mk .multiannualPlan true true).meetsArt57Paragraph2Recut := by decide
example : ¬ (JulyLegislativeInterruption.mk .budgetGuidelines true false).meetsArt57Paragraph2Recut := by decide

end Leis.Tests.LegislativeCalendar
