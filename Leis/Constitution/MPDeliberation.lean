import Leis.Constitution.ProvisionalMeasure

/-!
CF art. 62 §§ 2º, 5º, 6º e 9º, no regime da EC 32/2001.
Os requisitos regimentais de contagem de prazo do art. 18 da Resolução 1/2002-CN
estão preservados em sources/support/. A delimitação jurisprudencial das
matérias sujeitas a sobrestamento é certificada como entrada, não inferida.
-/

namespace Leis.Constitution

inductive MPTaxKind where
  | import153I
  | export153II
  | industrialProducts153IV
  | financialOperations153V
  | extraordinaryWar154II
  | otherImposto
  deriving DecidableEq, Repr

def MPTaxKind.exemptFromArt62Paragraph2 : MPTaxKind → Bool
  | .otherImposto => false
  | _ => true

/-- Condição específica do § 2º para efeitos no exercício seguinte ao da edição.
    Não certifica efeitos imediatos, anterioridades tributárias ou validade da MP. -/
def mpTaxNextYearMeetsArt62Paragraph2 (kind : MPTaxKind)
    (institutesOrIncreases convertedByEndOfIssueYear : Bool) : Prop :=
  institutesOrIncreases = false ∨ kind.exemptFromArt62Paragraph2 = true ∨
    convertedByEndOfIssueYear = true

instance (kind : MPTaxKind) (increases converted : Bool) :
    Decidable (mpTaxNextYearMeetsArt62Paragraph2 kind increases converted) := by
  unfold mpTaxNextYearMeetsArt62Paragraph2
  infer_instance

theorem ordinary_tax_increase_requires_conversion_in_issue_year (converted : Bool)
    (h : mpTaxNextYearMeetsArt62Paragraph2 .otherImposto true converted) : converted = true := by
  simpa [mpTaxNextYearMeetsArt62Paragraph2, MPTaxKind.exemptFromArt62Paragraph2] using h

theorem import_tax_exception_to_conversion_condition (increases converted : Bool) :
    mpTaxNextYearMeetsArt62Paragraph2 .import153I increases converted := by
  simp [mpTaxNextYearMeetsArt62Paragraph2, MPTaxKind.exemptFromArt62Paragraph2]

structure MPMeritEvidence where
  mixedCommissionReportTime : Option Nat
  chamberAdmissibilityAcceptedTime : Option Nat
  senateAdmissibilityAcceptedTime : Option Nat
  deriving DecidableEq, Repr

inductive MPPlenaryVenue where
  | chamber
  | senate
  | jointSession
  deriving DecidableEq, Repr

/-- Tempos pertencem a uma linha temporal comum; ausência não é evento prévio. -/
def eventOccurredBefore (eventTime : Option Nat) (meritTime : Nat) : Prop :=
  match eventTime with
  | none => False
  | some time => time < meritTime

instance (eventTime : Option Nat) (meritTime : Nat) :
    Decidable (eventOccurredBefore eventTime meritTime) := by
  cases eventTime <;> unfold eventOccurredBefore <;> infer_instance

/-- §§ 5º e 9º: parecer anterior e juízo favorável próprio anterior, em sessão
    separada da Casa. A valoração do parecer pode ser desfavorável à MP. -/
def mpMeritMeetsArt62Paragraphs5And9 (evidence : MPMeritEvidence)
    (venue : MPPlenaryVenue) (meritTime : Nat) : Prop :=
  eventOccurredBefore evidence.mixedCommissionReportTime meritTime ∧
    match venue with
    | .chamber => eventOccurredBefore evidence.chamberAdmissibilityAcceptedTime meritTime
    | .senate => eventOccurredBefore evidence.senateAdmissibilityAcceptedTime meritTime
    | .jointSession => False

instance (evidence : MPMeritEvidence) (venue : MPPlenaryVenue) (meritTime : Nat) :
    Decidable (mpMeritMeetsArt62Paragraphs5And9 evidence venue meritTime) := by
  unfold mpMeritMeetsArt62Paragraphs5And9
  cases venue <;> infer_instance

theorem mp_joint_session_cannot_replace_separate_merit (evidence : MPMeritEvidence)
    (meritTime : Nat) : ¬ mpMeritMeetsArt62Paragraphs5And9 evidence .jointSession meritTime := by
  simp [mpMeritMeetsArt62Paragraphs5And9]

theorem future_commission_report_cannot_authorize_merit (report chamber senate meritTime : Nat)
    (venue : MPPlenaryVenue) (future : meritTime ≤ report) :
    ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨some report, some chamber, some senate⟩ venue meritTime := by
  intro merit
  have prior := merit.1
  simp only [eventOccurredBefore] at prior
  omega

theorem senate_requires_own_prior_admissibility (report chamber : Option Nat) (meritTime : Nat) :
    ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨report, chamber, none⟩ .senate meritTime := by
  simp [mpMeritMeetsArt62Paragraphs5And9, eventOccurredBefore]

theorem chamber_requires_own_prior_admissibility (report senate : Option Nat) (meritTime : Nat) :
    ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨report, none, senate⟩ .chamber meritTime := by
  simp [mpMeritMeetsArt62Paragraphs5And9, eventOccurredBefore]

/-- §§ 6º e 8º: a conclusão no Senado pressupõe a conclusão na Câmara. -/
structure MPHouseProgress where
  chamberVotingFinished : Bool
  senateVotingFinished : Bool
  senateAfterChamber : senateVotingFinished = true → chamberVotingFinished = true
  deriving DecidableEq, Repr

def MPHouseProgress.initial : MPHouseProgress := ⟨false, false, by simp⟩
def MPHouseProgress.afterChamber : MPHouseProgress := ⟨true, false, by simp⟩
def MPHouseProgress.completed : MPHouseProgress := ⟨true, true, by simp⟩

def MPHouseProgress.currentHouse (progress : MPHouseProgress) : Option House :=
  if progress.chamberVotingFinished = false then some .chamber
  else if progress.senateVotingFinished = false then some .senate
  else none

theorem mp_procedure_starts_in_chamber : MPHouseProgress.initial.currentHouse = some .chamber := rfl

/-- § 6º: relógio único da publicação; aprovação na Câmara não conclui o Senado. -/
def mpUrgencyRequired (clock : NonRecessDayIndex) (progress : MPHouseProgress) : Prop :=
  45 < clock.value ∧ progress.currentHouse ≠ none

instance (clock : NonRecessDayIndex) (progress : MPHouseProgress) : Decidable (mpUrgencyRequired clock progress) := by
  unfold mpUrgencyRequired
  infer_instance

/-- O alcance do sobrestamento sobre cada item é uma classificação certificada
    à luz da interpretação aplicável (incluindo MS 27.931); não é irrestrito. -/
def mpUrgencyBlocksHouseItem (clock : NonRecessDayIndex) (progress : MPHouseProgress)
    (agendaHouse : House) (itemWithinBlockingScope : Bool) : Prop :=
  mpUrgencyRequired clock progress ∧ progress.currentHouse = some agendaHouse ∧ itemWithinBlockingScope = true

instance (clock : NonRecessDayIndex) (progress : MPHouseProgress) (agenda : House) (scope : Bool) :
    Decidable (mpUrgencyBlocksHouseItem clock progress agenda scope) := by
  unfold mpUrgencyBlocksHouseItem
  infer_instance

theorem mp_does_not_block_other_house (clock : NonRecessDayIndex) (progress : MPHouseProgress)
    (agenda : House) (different : progress.currentHouse ≠ some agenda) (scope : Bool) :
    ¬ mpUrgencyBlocksHouseItem clock progress agenda scope := by
  intro blocked
  exact different blocked.2.1

theorem mp_out_of_scope_item_not_blocked (clock : NonRecessDayIndex) (progress : MPHouseProgress)
    (agenda : House) : ¬ mpUrgencyBlocksHouseItem clock progress agenda false := by
  simp [mpUrgencyBlocksHouseItem]

theorem mp_urgency_stops_after_appreciation (clock : NonRecessDayIndex) :
    ¬ mpUrgencyRequired clock .completed := by
  simp [mpUrgencyRequired, MPHouseProgress.completed, MPHouseProgress.currentHouse]

theorem mp_cannot_block_both_houses (clock : NonRecessDayIndex) (progress : MPHouseProgress)
    (scopeChamber scopeSenate : Bool)
    (chamber : mpUrgencyBlocksHouseItem clock progress .chamber scopeChamber) :
    ¬ mpUrgencyBlocksHouseItem clock progress .senate scopeSenate := by
  intro senate
  have impossible := chamber.2.1.symm.trans senate.2.1
  cases impossible

end Leis.Constitution
