import Leis.Constitution.Legislation

/-!
CF art. 66. Relógios diferentes impedem confundir dias úteis, dias corridos e
horas. O índice 0 é o recebimento; índices 1 a 15 são dias úteis da janela;
índice 16 é o primeiro dia útil posterior. Não se implementa calendário civil.
As entradas de silêncio e de fundamentos do veto precisam de certificação.
-/

namespace Leis.Constitution

structure BusinessDayIndex where
  value : Nat
  deriving DecidableEq, Repr

structure CivilDayIndex where
  value : Nat
  deriving DecidableEq, Repr

structure ElapsedHours where
  value : Nat
  deriving DecidableEq, Repr

def BusinessDayIndex.tick (clock : BusinessDayIndex) (businessDay : Bool) : BusinessDayIndex :=
  ⟨clock.value + if businessDay then 1 else 0⟩

theorem nonbusiness_day_pauses_veto_clock (clock : BusinessDayIndex) :
    clock.tick false = clock := by
  cases clock
  simp [BusinessDayIndex.tick]

/-- § 1º: o veto deve ser praticado até o 15º dia útil da janela modelada. -/
def vetoTimely (day : BusinessDayIndex) : Prop := day.value ≤ 15

/-- § 3º: primeiro índice posterior ao prazo, havendo silêncio presidencial. -/
def tacitSanction (day : BusinessDayIndex) (silent : Bool) : Prop :=
  15 < day.value ∧ silent = true

instance (day : BusinessDayIndex) : Decidable (vetoTimely day) := by
  unfold vetoTimely
  infer_instance

instance (day : BusinessDayIndex) (silent : Bool) : Decidable (tacitSanction day silent) := by
  unfold tacitSanction
  infer_instance

theorem tacit_sanction_excludes_timely_veto (day : BusinessDayIndex) (silent : Bool)
    (h : tacitSanction day silent) : ¬ vetoTimely day := by
  unfold vetoTimely
  have := h.1
  omega

theorem no_tacit_sanction_without_silence (day : BusinessDayIndex) :
    ¬ tacitSanction day false := by
  simp [tacitSanction]

inductive VetoGround where
  | unconstitutional
  | contraryToPublicInterest
  deriving DecidableEq, Repr

/-- § 1º: prazo para comunicar os motivos ao Presidente do Senado. -/
def vetoCommunicationTimely (hours : ElapsedHours) : Prop := hours.value ≤ 48

instance (hours : ElapsedHours) : Decidable (vetoCommunicationTimely hours) := by
  unfold vetoCommunicationTimely
  infer_instance

inductive LegislativeTextUnit where
  | article
  | paragraph
  | inciso
  | alinea
  | sentence
  | word
  deriving DecidableEq, Repr

def partialVetoUnitAllowed : LegislativeTextUnit → Prop
  | .article | .paragraph | .inciso | .alinea => True
  | .sentence | .word => False

instance (unit : LegislativeTextUnit) : Decidable (partialVetoUnitAllowed unit) := by
  cases unit <;> unfold partialVetoUnitAllowed <;> infer_instance

structure PartialVetoTarget where
  unitKind : LegislativeTextUnit
  wholeUnit : Bool
  deriving DecidableEq, Repr

def PartialVetoTarget.valid (target : PartialVetoTarget) : Prop :=
  target.wholeUnit = true ∧ partialVetoUnitAllowed target.unitKind

instance (target : PartialVetoTarget) : Decidable target.valid := by
  unfold PartialVetoTarget.valid
  infer_instance

theorem partial_unit_cannot_be_vetoed (unit : LegislativeTextUnit) :
    ¬ (PartialVetoTarget.mk unit false).valid := by
  simp [PartialVetoTarget.valid]

theorem isolated_word_cannot_be_vetoed (whole : Bool) :
    ¬ (PartialVetoTarget.mk .word whole).valid := by
  simp [PartialVetoTarget.valid, partialVetoUnitAllowed]

/-- § 4º: mesmo em sessão conjunta, cada Casa deve atingir maioria absoluta. -/
def vetoRejected {deputies senators : Nat}
    (chamber : Ballot deputies) (senate : Ballot senators) : Prop :=
  absoluteMajority deputies chamber.yes ∧ absoluteMajority senators senate.yes

instance {deputies senators : Nat} (chamber : Ballot deputies) (senate : Ballot senators) :
    Decidable (vetoRejected chamber senate) := by
  unfold vetoRejected
  infer_instance

theorem veto_cannot_be_rejected_without_senate_majority {deputies senators : Nat}
    (chamber : Ballot deputies) (senate : Ballot senators)
    (h : ¬ absoluteMajority senators senate.yes) : ¬ vetoRejected chamber senate := by
  intro rejected
  exact h rejected.2

/-- §§ 4º e 6º: após o 30º dia sem deliberação, deve haver sobrestamento.
    Este predicado não representa a pauta nem as exceções jurisprudenciais. -/
def vetoAgendaBlocked (day : CivilDayIndex) (deliberated : Bool) : Prop :=
  30 < day.value ∧ deliberated = false

instance (day : CivilDayIndex) (deliberated : Bool) :
    Decidable (vetoAgendaBlocked day deliberated) := by
  unfold vetoAgendaBlocked
  infer_instance

inductive LawPromulgator where
  | president
  | senatePresident
  | senateVicePresident
  deriving DecidableEq, Repr

/-- § 7º: sequência de duas janelas de 48 h, quando não há promulgação anterior.
    A elegibilidade do caso (§ 3º ou § 5º) é condição de uso deste relógio. -/
def fallbackPromulgator (hours : ElapsedHours) : LawPromulgator :=
  if hours.value ≤ 48 then .president
  else if hours.value ≤ 96 then .senatePresident
  else .senateVicePresident

theorem promulgation_falls_to_senate_after_first_window (hours : ElapsedHours)
    (firstExpired : 48 < hours.value) (secondOpen : hours.value ≤ 96) :
    fallbackPromulgator hours = .senatePresident := by
  simp [fallbackPromulgator, show ¬ hours.value ≤ 48 by omega, secondOpen]

theorem promulgation_falls_to_vice_after_both_windows (hours : ElapsedHours)
    (h : 96 < hours.value) : fallbackPromulgator hours = .senateVicePresident := by
  simp [fallbackPromulgator, show ¬ hours.value ≤ 48 by omega,
    show ¬ hours.value ≤ 96 by omega]

end Leis.Constitution
