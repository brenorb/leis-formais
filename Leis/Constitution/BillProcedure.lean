import Leis.Constitution.LegislativeConstraints

/-!
CF arts. 47, 65, 66 e 69: histórico de tramitação de lei ordinária ou
complementar, incluindo aceite integral de versão emendada pela revisora.
Identidade de texto é igualdade de String (pode ser um identificador de edição
certificado). Alterações parciais, rejeição seletiva de emendas, sanção/veto
parcial e regras regimentais ainda não integram este protocolo.
A iniciativa e a escolha da Casa iniciadora são validadas separadamente.
-/

namespace Leis.Constitution

inductive BillKind where
  | ordinary
  | complementary
  deriving DecidableEq, Repr

structure BillConfiguration where
  kind : BillKind
  deputies : Nat
  senators : Nat
  startingHouse : House
  deriving DecidableEq, Repr

def BillConfiguration.members (cfg : BillConfiguration) : House → Nat
  | .chamber => cfg.deputies
  | .senate => cfg.senators

def BillKind.votePasses (kind : BillKind) {members : Nat}
    (vote : Ballot members) : Prop :=
  match kind with
  | .ordinary => ordinaryApproved vote
  | .complementary => complementaryApproved vote

instance (kind : BillKind) {members : Nat} (vote : Ballot members) :
    Decidable (kind.votePasses vote) := by
  unfold BillKind.votePasses
  cases kind <;> infer_instance

inductive BillStage where
  | draft
  | firstHouseApproved
  | returnedWithAmendment
  | bothHousesApproved
  | sentToPresident
  | expresslySanctioned
  | tacitlySanctioned
  | vetoed
  | vetoOverridden
  | promulgated
  | archived
  deriving DecidableEq, Repr

structure BillState where
  stage : BillStage
  text : String
  chamberApprovedText : Option String
  senateApprovedText : Option String
  deriving DecidableEq, Repr

def initialBillState (text : String) : BillState := ⟨.draft, text, none, none⟩

def BillState.approvedBy (state : BillState) (house : House) : Prop :=
  match house with
  | .chamber => state.chamberApprovedText = some state.text
  | .senate => state.senateApprovedText = some state.text

def BillState.sameTextApprovedByBoth (state : BillState) : Prop :=
  state.approvedBy .chamber ∧ state.approvedBy .senate

instance (state : BillState) : Decidable state.sameTextApprovedByBoth := by
  unfold BillState.sameTextApprovedByBoth BillState.approvedBy
  infer_instance

def BillState.markApproval (state : BillState) : House → BillState
  | .chamber => { state with chamberApprovedText := some state.text }
  | .senate => { state with senateApprovedText := some state.text }

/-- Invariante das fases: a versão corrente é aprovada por quem deve tê-la
    aprovado até aquela fase; após revisão final, exige ambas as Casas. -/
def BillState.procedureInvariant (cfg : BillConfiguration) (state : BillState) : Prop :=
  match state.stage with
  | .draft | .archived => True
  | .firstHouseApproved => state.approvedBy cfg.startingHouse
  | .returnedWithAmendment => state.approvedBy cfg.startingHouse.other
  | _ => state.sameTextApprovedByBoth

inductive BillStep (cfg : BillConfiguration) : BillState → BillState → Prop where
  | firstApproval (s : BillState) (stage : s.stage = .draft)
      (vote : Ballot (cfg.members cfg.startingHouse)) (passed : cfg.kind.votePasses vote) :
      BillStep cfg s ({ s with stage := .firstHouseApproved }.markApproval cfg.startingHouse)
  | reviewApproval (s : BillState) (stage : s.stage = .firstHouseApproved)
      (vote : Ballot (cfg.members cfg.startingHouse.other)) (passed : cfg.kind.votePasses vote) :
      BillStep cfg s ({ s with stage := .bothHousesApproved }.markApproval cfg.startingHouse.other)
  | reviewAmendment (s : BillState) (stage : s.stage = .firstHouseApproved) (newText : String)
      (vote : Ballot (cfg.members cfg.startingHouse.other)) (passed : cfg.kind.votePasses vote) :
      BillStep cfg s
        ({ s with stage := .returnedWithAmendment, text := newText }.markApproval cfg.startingHouse.other)
  | acceptReturnedVersion (s : BillState) (stage : s.stage = .returnedWithAmendment)
      (vote : Ballot (cfg.members cfg.startingHouse)) (passed : cfg.kind.votePasses vote) :
      BillStep cfg s ({ s with stage := .bothHousesApproved }.markApproval cfg.startingHouse)
  | reviewRejection (s : BillState) (stage : s.stage = .firstHouseApproved) :
      BillStep cfg s { s with stage := .archived }
  | sendToPresident (s : BillState) (stage : s.stage = .bothHousesApproved) :
      BillStep cfg s { s with stage := .sentToPresident }
  | expressSanction (s : BillState) (stage : s.stage = .sentToPresident) :
      BillStep cfg s { s with stage := .expresslySanctioned }
  | tacitSanction (s : BillState) (stage : s.stage = .sentToPresident)
      (day : BusinessDayIndex) (silent : Bool) (elapsed : Constitution.tacitSanction day silent) :
      BillStep cfg s { s with stage := .tacitlySanctioned }
  | veto (s : BillState) (stage : s.stage = .sentToPresident)
      (day : BusinessDayIndex) (ground : VetoGround) (timely : vetoTimely day) :
      BillStep cfg s { s with stage := .vetoed }
  | overrideVeto (s : BillState) (stage : s.stage = .vetoed)
      (chamber : Ballot cfg.deputies) (senate : Ballot cfg.senators)
      (override : vetoRejected chamber senate) :
      BillStep cfg s { s with stage := .vetoOverridden }
  | promulgateExpressly (s : BillState) (stage : s.stage = .expresslySanctioned) :
      BillStep cfg s { s with stage := .promulgated }
  | promulgateFallback (s : BillState)
      (stage : s.stage = .tacitlySanctioned ∨ s.stage = .vetoOverridden)
      (hours : ElapsedHours) (authority : LawPromulgator)
      (competent : authority = fallbackPromulgator hours) :
      BillStep cfg s { s with stage := .promulgated }

theorem bill_step_preserves_procedure_invariant (cfg : BillConfiguration)
    {before after : BillState} (invariant : before.procedureInvariant cfg)
    (step : BillStep cfg before after) : after.procedureInvariant cfg := by
  cases step <;> cases h : cfg.startingHouse <;>
    simp_all [BillState.procedureInvariant, BillState.sameTextApprovedByBoth,
      BillState.approvedBy, BillState.markApproval, House.other]
  all_goals
    cases ‹before.stage = .tacitlySanctioned ∨ before.stage = .vetoOverridden› <;> simp_all

/-- Apenas estados construídos pela origem e por passos certificados são alcançáveis. -/
inductive BillReachable (cfg : BillConfiguration) (originalText : String) : BillState → Prop where
  | initial : BillReachable cfg originalText (initialBillState originalText)
  | next {before after : BillState} (history : BillReachable cfg originalText before)
      (step : BillStep cfg before after) : BillReachable cfg originalText after

theorem bill_reachable_preserves_procedure_invariant (cfg : BillConfiguration)
    (originalText : String) {state : BillState} (history : BillReachable cfg originalText state) :
    state.procedureInvariant cfg := by
  induction history with
  | initial => trivial
  | next _ step ih => exact bill_step_preserves_procedure_invariant cfg ih step

theorem promulgated_bill_has_same_text_approved_by_both (cfg : BillConfiguration)
    (originalText : String) (state : BillState) (history : BillReachable cfg originalText state)
    (promulgated : state.stage = .promulgated) : state.sameTextApprovedByBoth := by
  have invariant := bill_reachable_preserves_procedure_invariant cfg originalText history
  simpa [BillState.procedureInvariant, promulgated] using invariant

theorem sent_bill_has_same_text_approved_by_both (cfg : BillConfiguration)
    (originalText : String) (state : BillState) (history : BillReachable cfg originalText state)
    (sent : state.stage = .sentToPresident) : state.sameTextApprovedByBoth := by
  have invariant := bill_reachable_preserves_procedure_invariant cfg originalText history
  simpa [BillState.procedureInvariant, sent] using invariant

theorem bill_without_senate_approval_cannot_be_promulgated (cfg : BillConfiguration)
    (originalText : String) (state : BillState) (history : BillReachable cfg originalText state)
    (missing : state.senateApprovedText ≠ some state.text) : state.stage ≠ .promulgated := by
  intro promulgated
  have approved := promulgated_bill_has_same_text_approved_by_both cfg originalText state history promulgated
  exact missing approved.2

theorem archived_bill_has_no_next_step (cfg : BillConfiguration)
    (state next : BillState) (archived : state.stage = .archived) : ¬ BillStep cfg state next := by
  intro step
  cases step <;> simp_all

theorem promulgated_bill_has_no_next_step (cfg : BillConfiguration)
    (state next : BillState) (promulgated : state.stage = .promulgated) : ¬ BillStep cfg state next := by
  intro step
  cases step <;> simp_all

end Leis.Constitution
