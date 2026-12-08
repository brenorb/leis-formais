import Leis.Constitution.Voting

/-!
CF art. 60, incisos I–III e §§ 1º–5º.
Contagens de subscritores devem representar pessoas distintas. Para as
Assembleias, o identificador finito e a prova de não duplicação são explícitos.
A avaliação jurídica de "tendente a abolir" e a certificação de maioria
relativa de cada Assembleia são entradas do modelo, sujeitas a revisão.
As regras de sessão não pretendem identificar matérias equivalentes.
-/

namespace Leis.Constitution

structure AssemblyEndorsement (units : Nat) where
  unitId : Fin units
  relativeMajorityCertified : Bool
  deriving DecidableEq, Repr

inductive AmendmentOrigin where
  | deputies (supporters : Nat)
  | senators (supporters : Nat)
  | president
  | assemblies
  deriving DecidableEq, Repr

structure AmendmentInitiative (units : Nat) where
  origin : AmendmentOrigin
  assemblies : List (AssemblyEndorsement units)
  distinctAssemblies : (assemblies.map (·.unitId)).Nodup

def initiativeValid {units : Nat} (deputies senators : Nat)
    (proposal : AmendmentInitiative units) : Prop :=
  match proposal.origin with
  | .deputies n => n ≤ deputies ∧ deputies ≤ 3 * n
  | .senators n => n ≤ senators ∧ senators ≤ 3 * n
  | .president => True
  | .assemblies => units < 2 * proposal.assemblies.length ∧
      ∀ a ∈ proposal.assemblies, a.relativeMajorityCertified = true

instance {units : Nat} (deputies senators : Nat) (p : AmendmentInitiative units) :
    Decidable (initiativeValid deputies senators p) := by
  unfold initiativeValid
  split <;> infer_instance

structure EmergencyContext where
  federalIntervention : Bool
  stateOfDefense : Bool
  stateOfSiege : Bool
  deriving DecidableEq, Repr

def EmergencyContext.clear (ctx : EmergencyContext) : Prop :=
  ctx.federalIntervention = false ∧ ctx.stateOfDefense = false ∧ ctx.stateOfSiege = false

instance (ctx : EmergencyContext) : Decidable ctx.clear := by
  unfold EmergencyContext.clear
  infer_instance

structure ProtectedChange where
  abolishesFederation : Bool
  abolishesProtectedVote : Bool
  abolishesSeparation : Bool
  abolishesIndividualGuarantees : Bool
  deriving DecidableEq, Repr

def ProtectedChange.admissible (change : ProtectedChange) : Prop :=
  change.abolishesFederation = false ∧ change.abolishesProtectedVote = false ∧
  change.abolishesSeparation = false ∧ change.abolishesIndividualGuarantees = false

instance (change : ProtectedChange) : Decidable change.admissible := by
  unfold ProtectedChange.admissible
  infer_instance

/-- As duas votações têm o mesmo denominador de membros da respectiva Casa. -/
structure AmendmentVotes (deputies senators : Nat) where
  chamberFirst : Ballot deputies
  chamberSecond : Ballot deputies
  senateFirst : Ballot senators
  senateSecond : Ballot senators
  deputiesPositive : 0 < deputies
  senatorsPositive : 0 < senators
  deriving DecidableEq, Repr

def AmendmentVotes.approved {deputies senators : Nat}
    (votes : AmendmentVotes deputies senators) : Prop :=
  threeFifths deputies votes.chamberFirst.yes ∧
  threeFifths deputies votes.chamberSecond.yes ∧
  threeFifths senators votes.senateFirst.yes ∧
  threeFifths senators votes.senateSecond.yes

instance {deputies senators : Nat} (votes : AmendmentVotes deputies senators) :
    Decidable votes.approved := by
  unfold AmendmentVotes.approved
  infer_instance

/-- § 5º: para a mesma matéria rejeitada/prejudicada, nova sessão é necessária. -/
def amendmentResubmissionAllowed (rejectedOrPrejudiced sameSession : Bool) : Prop :=
  ¬ (rejectedOrPrejudiced = true ∧ sameSession = true)

instance (rejected sameSession : Bool) :
    Decidable (amendmentResubmissionAllowed rejected sameSession) := by
  unfold amendmentResubmissionAllowed
  infer_instance

/-- Condições modeladas para admissibilidade e aprovação; não inclui promulgação. -/
def amendmentPasses {units deputies senators : Nat}
    (proposal : AmendmentInitiative units) (ctx : EmergencyContext)
    (change : ProtectedChange) (votes : AmendmentVotes deputies senators)
    (rejectedOrPrejudiced sameSession : Bool) : Prop :=
  initiativeValid deputies senators proposal ∧ ctx.clear ∧ change.admissible ∧
  amendmentResubmissionAllowed rejectedOrPrejudiced sameSession ∧ votes.approved

instance {units deputies senators : Nat}
    (proposal : AmendmentInitiative units) (ctx : EmergencyContext)
    (change : ProtectedChange) (votes : AmendmentVotes deputies senators)
    (rejected sameSession : Bool) :
    Decidable (amendmentPasses proposal ctx change votes rejected sameSession) := by
  unfold amendmentPasses
  infer_instance

theorem amendment_requires_all_four_votes {deputies senators : Nat}
    (votes : AmendmentVotes deputies senators) (h : votes.approved) :
    threeFifths deputies votes.chamberFirst.yes ∧
    threeFifths deputies votes.chamberSecond.yes ∧
    threeFifths senators votes.senateFirst.yes ∧
    threeFifths senators votes.senateSecond.yes := h

theorem failed_senate_second_blocks {deputies senators : Nat}
    (votes : AmendmentVotes deputies senators)
    (h : ¬ threeFifths senators votes.senateSecond.yes) : ¬ votes.approved := by
  intro approved
  exact h approved.2.2.2

theorem failed_chamber_first_blocks {deputies senators : Nat}
    (votes : AmendmentVotes deputies senators)
    (h : ¬ threeFifths deputies votes.chamberFirst.yes) : ¬ votes.approved := by
  intro approved
  exact h approved.1

theorem amendment_all_rounds_have_attendance {deputies senators : Nat}
    (deputiesPositive : 0 < deputies) (senatorsPositive : 0 < senators)
    (votes : AmendmentVotes deputies senators) (h : votes.approved) :
    absoluteMajority deputies votes.chamberFirst.present ∧
    absoluteMajority deputies votes.chamberSecond.present ∧
    absoluteMajority senators votes.senateFirst.present ∧
    absoluteMajority senators votes.senateSecond.present := by
  exact ⟨threeFifths_has_attendance deputiesPositive _ h.1,
    threeFifths_has_attendance deputiesPositive _ h.2.1,
    threeFifths_has_attendance senatorsPositive _ h.2.2.1,
    threeFifths_has_attendance senatorsPositive _ h.2.2.2⟩

theorem intervention_blocks_amendment {units deputies senators : Nat}
    (proposal : AmendmentInitiative units) (ctx : EmergencyContext)
    (change : ProtectedChange) (votes : AmendmentVotes deputies senators)
    (rejected sameSession : Bool) (h : ctx.federalIntervention = true) :
    ¬ amendmentPasses proposal ctx change votes rejected sameSession := by
  intro passed
  have clear := passed.2.1.1
  simp [h] at clear

theorem defense_blocks_amendment {units deputies senators : Nat}
    (proposal : AmendmentInitiative units) (ctx : EmergencyContext)
    (change : ProtectedChange) (votes : AmendmentVotes deputies senators)
    (rejected sameSession : Bool) (h : ctx.stateOfDefense = true) :
    ¬ amendmentPasses proposal ctx change votes rejected sameSession := by
  intro passed
  have clear := passed.2.1.2.1
  simp [h] at clear

theorem siege_blocks_amendment {units deputies senators : Nat}
    (proposal : AmendmentInitiative units) (ctx : EmergencyContext)
    (change : ProtectedChange) (votes : AmendmentVotes deputies senators)
    (rejected sameSession : Bool) (h : ctx.stateOfSiege = true) :
    ¬ amendmentPasses proposal ctx change votes rejected sameSession := by
  intro passed
  have clear := passed.2.1.2.2
  simp [h] at clear

theorem protected_separation_blocks (change : ProtectedChange)
    (h : change.abolishesSeparation = true) : ¬ change.admissible := by
  intro admissible
  have clear := admissible.2.2.1
  simp [h] at clear

theorem no_same_session_resubmission : ¬ amendmentResubmissionAllowed true true := by
  simp [amendmentResubmissionAllowed]

theorem new_session_resubmission : amendmentResubmissionAllowed true false := by
  simp [amendmentResubmissionAllowed]

/-- § 3º: as duas Mesas promulgam a emenda; não há sanção presidencial. -/
inductive AmendmentPromulgator where
  | chamberAndSenateBoards
  deriving DecidableEq, Repr

end Leis.Constitution
