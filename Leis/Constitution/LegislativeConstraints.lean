import Leis.Constitution.ProvisionalMeasure

/-!
CF arts. 63, 64 §§ 1º–4º e 68. As classificações de matéria, reserva de
iniciativa e exceção orçamentária do art. 166 §§ 3º–4º são entradas explícitas.
O modelo expressa as consequências das classificações, sem as inferir do texto.
-/

namespace Leis.Constitution

inductive ExpenditureBillKind where
  | presidentExclusiveInitiative
  | administrativeServicesOfConstitutionalBodies
  | other
  deriving DecidableEq, Repr

/-- Art. 63, I e II; "other" significa apenas ausência desta vedação específica. -/
def expenditureAmendmentAllowedUnderArt63 (kind : ExpenditureBillKind)
    (increasesExpenditure budgetExceptionCertified : Bool) : Prop :=
  increasesExpenditure = false ∨
    match kind with
    | .presidentExclusiveInitiative => budgetExceptionCertified = true
    | .administrativeServicesOfConstitutionalBodies => False
    | .other => True

instance (kind : ExpenditureBillKind) (increases exceptionCertified : Bool) :
    Decidable (expenditureAmendmentAllowedUnderArt63 kind increases exceptionCertified) := by
  unfold expenditureAmendmentAllowedUnderArt63
  cases kind <;> infer_instance

theorem administrative_expenditure_increase_blocked (exceptionCertified : Bool) :
    ¬ expenditureAmendmentAllowedUnderArt63
      .administrativeServicesOfConstitutionalBodies true exceptionCertified := by
  simp [expenditureAmendmentAllowedUnderArt63]

theorem presidential_expenditure_exception_required (certified : Bool)
    (h : expenditureAmendmentAllowedUnderArt63 .presidentExclusiveInitiative true certified) :
    certified = true := by
  simpa [expenditureAmendmentAllowedUnderArt63] using h

/-- Art. 64 § 2º: os 45 dias são de cada Casa, não uma bolsa conjunta de 90.
    O relógio já exclui recesso; o predicado trata somente da regra de urgência. -/
def presidentialUrgencyBlocksAgenda (presidentialInitiative urgencyRequested codeBill : Bool)
    (clock : NonRecessDayIndex) (decided itemHasConstitutionalDeadline : Bool) : Prop :=
  presidentialInitiative = true ∧ urgencyRequested = true ∧ codeBill = false ∧
  45 < clock.value ∧ decided = false ∧ itemHasConstitutionalDeadline = false

instance (presidential urgency code : Bool) (clock : NonRecessDayIndex)
    (decided itemHasDeadline : Bool) :
    Decidable (presidentialUrgencyBlocksAgenda presidential urgency code clock decided itemHasDeadline) := by
  unfold presidentialUrgencyBlocksAgenda
  infer_instance

theorem code_bill_not_subject_to_urgency_clock (presidential urgency : Bool)
    (clock : NonRecessDayIndex) (decided itemHasDeadline : Bool) :
    ¬ presidentialUrgencyBlocksAgenda presidential urgency true clock decided itemHasDeadline := by
  simp [presidentialUrgencyBlocksAgenda]

theorem constitutional_deadline_item_exempt (presidential urgency code : Bool)
    (clock : NonRecessDayIndex) (decided : Bool) :
    ¬ presidentialUrgencyBlocksAgenda presidential urgency code clock decided true := by
  simp [presidentialUrgencyBlocksAgenda]

/-- § 3º: prazo específico para a Câmara apreciar emendas do Senado.
    Não é confundido com a janela de 45 dias de cada Casa. -/
def senateAmendmentsWithinUrgencyWindow (clock : CivilDayIndex) : Prop := clock.value ≤ 10

instance (clock : CivilDayIndex) : Decidable (senateAmendmentsWithinUrgencyWindow clock) := by
  unfold senateAmendmentsWithinUrgencyWindow
  infer_instance

inductive DelegationSubject where
  | exclusiveCongressCompetence
  | privateChamberCompetence
  | privateSenateCompetence
  | complementaryLaw
  | judiciaryOrProsecutionOrganization
  | nationalityCitizenshipIndividualPoliticalElectoralRights
  | budgetPlansGuidelinesBudgets
  | other
  deriving DecidableEq, Repr

def delegationSubjectAllowed : DelegationSubject → Prop
  | .other => True
  | _ => False

instance (subject : DelegationSubject) : Decidable (delegationSubjectAllowed subject) := by
  cases subject <;> unfold delegationSubjectAllowed <;> infer_instance

structure DelegationResolution where
  isCongressResolution : Bool
  specifiesContent : Bool
  specifiesExerciseTerms : Bool
  congressionalReviewRequired : Bool
  deriving DecidableEq, Repr

/-- Art. 68 caput e §§ 1º–2º: a delegação destina-se ao Presidente. -/
def delegationMeetsModeledConditions (presidentRequested : Bool) (subject : DelegationSubject)
    (resolution : DelegationResolution) : Prop :=
  presidentRequested = true ∧ delegationSubjectAllowed subject ∧
  resolution.isCongressResolution = true ∧ resolution.specifiesContent = true ∧
  resolution.specifiesExerciseTerms = true

instance (requested : Bool) (subject : DelegationSubject) (resolution : DelegationResolution) :
    Decidable (delegationMeetsModeledConditions requested subject resolution) := by
  unfold delegationMeetsModeledConditions
  infer_instance

/-- § 3º: quando a resolução exige apreciação, votação única sem emendas. -/
def delegatedReviewConforms (resolution : DelegationResolution)
    (voteCount amendmentCount : Nat) : Prop :=
  resolution.congressionalReviewRequired = false ∨
    (voteCount = 1 ∧ amendmentCount = 0)

instance (resolution : DelegationResolution) (votes amendments : Nat) :
    Decidable (delegatedReviewConforms resolution votes amendments) := by
  unfold delegatedReviewConforms
  infer_instance

theorem delegated_review_forbids_amendments (resolution : DelegationResolution)
    (required : resolution.congressionalReviewRequired = true)
    (votes amendments : Nat) (conforms : delegatedReviewConforms resolution votes amendments) :
    amendments = 0 := by
  simp only [delegatedReviewConforms, required, Bool.true_eq_false, false_or] at conforms
  exact conforms.2

theorem complementary_law_cannot_be_delegated (requested : Bool) (resolution : DelegationResolution) :
    ¬ delegationMeetsModeledConditions requested .complementaryLaw resolution := by
  simp [delegationMeetsModeledConditions, delegationSubjectAllowed]

end Leis.Constitution
