import Leis.Constitution.Sanction

/-!
CF art. 62. Este módulo modela restrições expressas de matéria, relógio do
§ 3º com suspensão no recesso (§ 4º), extensão (§ 7º), não reedição (§ 10),
preservação de relações (§ 11) e projeto de conversão alterado (§ 12).
Não esgota as demais vedações constitucionais ou a jurisprudência sobre MPs.
-/

namespace Leis.Constitution

/-- Dias decorridos excluindo recesso, incluindo dias não úteis fora de recesso. -/
structure NonRecessDayIndex where
  value : Nat
  deriving DecidableEq, Repr

def NonRecessDayIndex.tick (clock : NonRecessDayIndex) (inRecess : Bool) : NonRecessDayIndex :=
  ⟨clock.value + if inRecess then 0 else 1⟩

theorem recess_pauses_mp_clock (clock : NonRecessDayIndex) : clock.tick true = clock := by
  cases clock
  simp [NonRecessDayIndex.tick]

theorem nonrecess_advances_mp_clock (clock : NonRecessDayIndex) :
    (clock.tick false).value = clock.value + 1 := by
  simp [NonRecessDayIndex.tick]

inductive MPSubject where
  | nationalityCitizenshipPoliticalElectoral
  | criminalOrProceduralLaw
  | judiciaryOrProsecutionOrganization
  | budgetPlansGuidelinesBudgetsOrdinaryCredits
  | extraordinaryCredit
  | assetDetentionOrSeizure
  | reservedToComplementaryLaw
  | approvedBillAwaitingSanctionOrVeto
  | other
  deriving DecidableEq, Repr

/-- Apenas as vedações do art. 62 § 1º; crédito extraordinário exige art. 167 § 3º. -/
def mpSubjectAllowedUnderArt62 (subject : MPSubject)
    (extraordinaryCreditRequirementsCertified : Bool) : Prop :=
  match subject with
  | .extraordinaryCredit => extraordinaryCreditRequirementsCertified = true
  | .other => True
  | _ => False

instance (subject : MPSubject) (certified : Bool) :
    Decidable (mpSubjectAllowedUnderArt62 subject certified) := by
  cases subject <;> unfold mpSubjectAllowedUnderArt62 <;> infer_instance

def mpIssuanceMeetsModeledConditions (presidentialAct relevance urgency : Bool)
    (subject : MPSubject) (creditRequirements : Bool) : Prop :=
  presidentialAct = true ∧ relevance = true ∧ urgency = true ∧
  mpSubjectAllowedUnderArt62 subject creditRequirements

instance (presidentialAct relevance urgency : Bool) (subject : MPSubject) (credit : Bool) :
    Decidable (mpIssuanceMeetsModeledConditions presidentialAct relevance urgency subject credit) := by
  unfold mpIssuanceMeetsModeledConditions
  infer_instance

theorem mp_without_urgency_blocked (presidentialAct relevance : Bool)
    (subject : MPSubject) (credit : Bool) :
    ¬ mpIssuanceMeetsModeledConditions presidentialAct relevance false subject credit := by
  simp [mpIssuanceMeetsModeledConditions]

theorem complementary_subject_blocks_mp (presidentialAct relevance urgency credit : Bool) :
    ¬ mpIssuanceMeetsModeledConditions presidentialAct relevance urgency
      .reservedToComplementaryLaw credit := by
  simp [mpIssuanceMeetsModeledConditions, mpSubjectAllowedUnderArt62]

inductive MPPhase where
  | pending
  | converted
  | rejected
  | alteredConversionBillAwaitingDecision
  deriving DecidableEq, Repr

inductive MPOperationalStatus where
  | initialPeriod
  | extendedPeriod
  | convertedToLaw
  | lostEfficacy
  | maintainedByParagraph12
  deriving DecidableEq, Repr

/-- A fase é certificada externamente. § 12 prevalece sobre o relógio ordinário.
    `lostEfficacy` não decide sozinho o regime das relações do § 11. -/
def mpOperationalStatus (day : NonRecessDayIndex) (phase : MPPhase) : MPOperationalStatus :=
  match phase with
  | .converted => .convertedToLaw
  | .rejected => .lostEfficacy
  | .alteredConversionBillAwaitingDecision => .maintainedByParagraph12
  | .pending =>
      if day.value ≤ 60 then .initialPeriod
      else if day.value ≤ 120 then .extendedPeriod
      else .lostEfficacy

theorem pending_mp_expires_after_extension (day : NonRecessDayIndex)
    (expired : 120 < day.value) : mpOperationalStatus day .pending = .lostEfficacy := by
  simp [mpOperationalStatus, show ¬ day.value ≤ 60 by omega,
    show ¬ day.value ≤ 120 by omega]

theorem altered_conversion_preserves_mp (day : NonRecessDayIndex) :
    mpOperationalStatus day .alteredConversionBillAwaitingDecision =
      .maintainedByParagraph12 := rfl

theorem mp_cannot_have_third_pending_period (day : NonRecessDayIndex)
    (effective : mpOperationalStatus day .pending ≠ .lostEfficacy) : day.value ≤ 120 := by
  by_cases h : day.value ≤ 120
  · exact h
  · exact False.elim (effective (pending_mp_expires_after_extension day (by omega)))

/-- § 10: mesma matéria rejeitada ou expirada não pode ser reeditada na sessão. -/
def mpReissuanceAllowed (rejectedOrExpired sameSession : Bool) : Prop :=
  ¬ (rejectedOrExpired = true ∧ sameSession = true)

instance (rejected sameSession : Bool) : Decidable (mpReissuanceAllowed rejected sameSession) := by
  unfold mpReissuanceAllowed
  infer_instance

theorem rejected_mp_cannot_return_in_same_session : ¬ mpReissuanceAllowed true true := by
  simp [mpReissuanceAllowed]

/-- § 11: relógio contado após rejeição/perda; somente relações constituídas e
    decorrentes de atos durante a vigência recebem esta preservação. -/
def relationsPreservedByMP (dayAfterLoss : CivilDayIndex)
    (legislativeDecreeIssued actsDuringValidity : Bool) : Prop :=
  60 < dayAfterLoss.value ∧ legislativeDecreeIssued = false ∧ actsDuringValidity = true

instance (day : CivilDayIndex) (decree duringValidity : Bool) :
    Decidable (relationsPreservedByMP day decree duringValidity) := by
  unfold relationsPreservedByMP
  infer_instance

theorem postvalidity_acts_not_preserved_by_paragraph11
    (day : CivilDayIndex) (decree : Bool) : ¬ relationsPreservedByMP day decree false := by
  simp [relationsPreservedByMP]

theorem decree_precludes_default_preservation (day : CivilDayIndex) (duringValidity : Bool) :
    ¬ relationsPreservedByMP day true duringValidity := by
  simp [relationsPreservedByMP]

theorem mp_voting_starts_in_chamber : requiredStartingHouse .president = some .chamber := rfl

end Leis.Constitution
