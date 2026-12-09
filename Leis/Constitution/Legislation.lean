import Leis.Constitution.Amendment

/-!
CF arts. 59, 61 § 2º, 64 caput, 65 e 67.
O tipo de iniciativa enumera os legitimados gerais do art. 61 caput, sem
substituir as reservas materiais de iniciativa do § 1º ou de outros artigos.
Os identificadores dos Estados e a ausência de duplicatas são certificados.
-/

namespace Leis.Constitution

/-- Sete espécies do art. 59; a enumeração não define hierarquia entre elas. -/
inductive LegislativeInstrument where
  | constitutionalAmendment
  | complementaryLaw
  | ordinaryLaw
  | delegatedLaw
  | provisionalMeasure
  | legislativeDecree
  | resolution
  deriving DecidableEq, BEq, Repr

def legislativeInstruments : List LegislativeInstrument :=
  [.constitutionalAmendment, .complementaryLaw, .ordinaryLaw, .delegatedLaw,
   .provisionalMeasure, .legislativeDecree, .resolution]

theorem legislative_instruments_complete (instrument : LegislativeInstrument) :
    instrument ∈ legislativeInstruments := by
  cases instrument <;> simp [legislativeInstruments]

theorem seven_legislative_instruments : legislativeInstruments.length = 7 := by decide

inductive GeneralLawInitiator where
  | deputyOrSenator
  | legislativeCommittee
  | president
  | supremeFederalCourt
  | superiorCourt
  | prosecutorGeneral
  | citizens
  deriving DecidableEq, Repr

inductive House where
  | chamber
  | senate
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr

def House.other : House → House
  | .chamber => .senate
  | .senate => .chamber

theorem reviewing_house_distinct (house : House) : house.other ≠ house := by
  cases house <;> decide

theorem other_house_involution (house : House) : house.other.other = house := by
  cases house <;> rfl

/-- Arts. 61 § 2º e 64 caput. Casos restantes dependem da iniciativa concreta. -/
def requiredStartingHouse : GeneralLawInitiator → Option House
  | .president | .supremeFederalCourt | .superiorCourt | .citizens => some .chamber
  | _ => none

theorem presidential_law_starts_in_chamber :
    requiredStartingHouse .president = some .chamber := rfl

/-- Subscrições em um Estado; o tamanho do eleitorado é positivo. -/
structure StateSubscriptions (states : Nat) where
  stateId : Fin states
  electorate : Nat
  electoratePositive : 0 < electorate
  signatures : Nat
  signaturesBound : signatures ≤ electorate

structure PopularInitiative (states : Nat) where
  nationalElectorate : Nat
  nationalElectoratePositive : 0 < nationalElectorate
  nationalSignatures : Nat
  nationalBound : nationalSignatures ≤ nationalElectorate
  qualifyingStates : List (StateSubscriptions states)
  distinctStates : (qualifyingStates.map (·.stateId)).Nodup
  stateSignaturesBound :
    (qualifyingStates.map (·.signatures)).sum ≤ nationalSignatures
  stateElectoratesBound :
    (qualifyingStates.map (·.electorate)).sum ≤ nationalElectorate

/-- 3/10 de 1% = 3/1000, com multiplicação inteira exata. -/
def StateSubscriptions.qualifies {states : Nat} (state : StateSubscriptions states) : Prop :=
  3 * state.electorate ≤ 1000 * state.signatures

instance {states : Nat} (state : StateSubscriptions states) : Decidable state.qualifies := by
  unfold StateSubscriptions.qualifies
  infer_instance

/-- CF 61 § 2º: 1% nacional, cinco Estados e 0,3% em cada Estado apresentado. -/
def PopularInitiative.valid {states : Nat} (proposal : PopularInitiative states) : Prop :=
  proposal.nationalElectorate ≤ 100 * proposal.nationalSignatures ∧
  5 ≤ proposal.qualifyingStates.length ∧
  ∀ state ∈ proposal.qualifyingStates, state.qualifies

instance {states : Nat} (proposal : PopularInitiative states) : Decidable proposal.valid := by
  unfold PopularInitiative.valid
  infer_instance

theorem popular_initiative_requires_five_states {states : Nat}
    (proposal : PopularInitiative states) (h : proposal.valid) :
    5 ≤ proposal.qualifyingStates.length := h.2.1

theorem below_one_percent_blocks {states : Nat} (proposal : PopularInitiative states)
    (h : 100 * proposal.nationalSignatures < proposal.nationalElectorate) :
    ¬ proposal.valid := by
  intro valid
  have := valid.1
  omega

theorem insufficient_states_blocks {states : Nat} (proposal : PopularInitiative states)
    (h : proposal.qualifyingStates.length < 5) : ¬ proposal.valid := by
  intro valid
  have := valid.2.1
  omega

theorem every_qualifying_state_has_signatures {states : Nat}
    (state : StateSubscriptions states) (h : state.qualifies) : 0 < state.signatures := by
  have := state.electoratePositive
  unfold StateSubscriptions.qualifies at h
  omega

theorem insufficient_local_signatures_blocks {states : Nat}
    (proposal : PopularInitiative states) (state : StateSubscriptions states)
    (member : state ∈ proposal.qualifyingStates) (h : ¬ state.qualifies) :
    ¬ proposal.valid := by
  intro valid
  exact h (valid.2.2 state member)

inductive ReviewDecision where
  | approved
  | rejected
  | amended
  deriving DecidableEq, Repr

inductive ReviewOutcome where
  | toSanctionOrPromulgation
  | archived
  | returnToInitiatingHouse
  deriving DecidableEq, Repr

def reviewOutcome : ReviewDecision → ReviewOutcome
  | .approved => .toSanctionOrPromulgation
  | .rejected => .archived
  | .amended => .returnToInitiatingHouse

theorem amended_bill_returns : reviewOutcome .amended = .returnToInitiatingHouse := rfl
theorem rejected_bill_archived : reviewOutcome .rejected = .archived := rfl

/-- Art. 67: a exceção de maioria absoluta vale para projetos de lei rejeitados.
    É distinta da vedação sem exceção do art. 60 § 5º para PECs. -/
def rejectedBillResubmissionAllowed (sameSession : Bool)
    (deputies senators deputySupport senateSupport : Nat) : Prop :=
  sameSession = false ∨ absoluteMajority deputies deputySupport ∨
    absoluteMajority senators senateSupport

instance (sameSession : Bool) (deputies senators deputySupport senateSupport : Nat) :
    Decidable (rejectedBillResubmissionAllowed sameSession deputies senators
      deputySupport senateSupport) := by
  unfold rejectedBillResubmissionAllowed
  infer_instance

theorem bill_can_return_with_chamber_majority
    (deputies senators deputySupport senateSupport : Nat)
    (h : absoluteMajority deputies deputySupport) :
    rejectedBillResubmissionAllowed true deputies senators deputySupport senateSupport :=
  Or.inr (Or.inl h)

theorem bill_can_return_with_senate_majority
    (deputies senators deputySupport senateSupport : Nat)
    (h : absoluteMajority senators senateSupport) :
    rejectedBillResubmissionAllowed true deputies senators deputySupport senateSupport :=
  Or.inr (Or.inr h)

theorem rejected_bill_blocked_without_majorities
    (deputies senators deputySupport senateSupport : Nat)
    (chamber : ¬ absoluteMajority deputies deputySupport)
    (senate : ¬ absoluteMajority senators senateSupport) :
    ¬ rejectedBillResubmissionAllowed true deputies senators deputySupport senateSupport := by
  simp [rejectedBillResubmissionAllowed, chamber, senate]

end Leis.Constitution
