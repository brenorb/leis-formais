import Leis.Constitution.Voting

/-!
Art. 5º § 3º: protocolo restrito de aprovação qualificada de um texto fixo.
Cada Casa recebe dois registros de votação. O histórico não pressupõe uma
ordem entre as Casas e não incorpora os requisitos de iniciativa das PECs.
Texto é uma String de versão certificada, não interpretação de reservas.
Celebração, aprovação por decreto legislativo, ratificação, vigência e
promulgação executiva não são construídas por estes passos parlamentares.
-/
namespace Leis.Constitution

structure HumanRightsTreatyConfiguration where
  text : String
  humanRightsSubjectCertified : Bool
  deputies : Nat
  senators : Nat
  deputiesPositive : 0 < deputies
  senatorsPositive : 0 < senators
  deriving DecidableEq, Repr

structure TreatyTextBallot (members : Nat) where
  text : String
  /-- Índice zero corresponde ao primeiro turno; índice um, ao segundo. -/
  round : Fin 2
  ballot : Ballot members
  deriving DecidableEq, Repr

def TreatyTextBallot.validFor {members : Nat} (vote : TreatyTextBallot members)
    (expectedText : String) : Prop :=
  vote.text = expectedText ∧ threeFifths members vote.ballot.yes

instance {members : Nat} (vote : TreatyTextBallot members) (text : String) :
    Decidable (vote.validFor text) := by
  unfold TreatyTextBallot.validFor; infer_instance

structure TreatyVotingState (cfg : HumanRightsTreatyConfiguration) where
  chamberRounds : List (TreatyTextBallot cfg.deputies)
  senateRounds : List (TreatyTextBallot cfg.senators)
  deriving DecidableEq, Repr

def initialTreatyVotingState (cfg : HumanRightsTreatyConfiguration) : TreatyVotingState cfg :=
  ⟨[], []⟩

def TreatyVotingState.procedureInvariant {cfg : HumanRightsTreatyConfiguration}
    (state : TreatyVotingState cfg) : Prop :=
  state.chamberRounds.length ≤ 2 ∧ state.senateRounds.length ≤ 2 ∧
  (∀ vote ∈ state.chamberRounds, vote.validFor cfg.text) ∧
  (∀ vote ∈ state.senateRounds, vote.validFor cfg.text) ∧
  state.chamberRounds.map (·.round.val) = List.range state.chamberRounds.length ∧
  state.senateRounds.map (·.round.val) = List.range state.senateRounds.length

def TreatyVotingState.complete {cfg : HumanRightsTreatyConfiguration}
    (state : TreatyVotingState cfg) : Prop :=
  state.chamberRounds.length = 2 ∧ state.senateRounds.length = 2

/-- Requisitos parlamentares e materiais do § 3º, sem afirmar incorporação. -/
def TreatyVotingState.qualifiedApproval {cfg : HumanRightsTreatyConfiguration}
    (state : TreatyVotingState cfg) : Prop :=
  cfg.humanRightsSubjectCertified = true ∧ state.complete ∧ state.procedureInvariant

instance {cfg : HumanRightsTreatyConfiguration} (state : TreatyVotingState cfg) :
    Decidable state.procedureInvariant := by
  unfold TreatyVotingState.procedureInvariant; infer_instance

instance {cfg : HumanRightsTreatyConfiguration} (state : TreatyVotingState cfg) :
    Decidable state.complete := by
  unfold TreatyVotingState.complete; infer_instance

instance {cfg : HumanRightsTreatyConfiguration} (state : TreatyVotingState cfg) :
    Decidable state.qualifiedApproval := by
  unfold TreatyVotingState.qualifiedApproval; infer_instance

inductive TreatyVoteStep (cfg : HumanRightsTreatyConfiguration) :
    TreatyVotingState cfg → TreatyVotingState cfg → Prop where
  | chamber (state : TreatyVotingState cfg) (vote : TreatyTextBallot cfg.deputies)
      (slotAvailable : state.chamberRounds.length < 2) (valid : vote.validFor cfg.text)
      (roundMatches : vote.round.val = state.chamberRounds.length) :
      TreatyVoteStep cfg state { state with chamberRounds := state.chamberRounds ++ [vote] }
  | senate (state : TreatyVotingState cfg) (vote : TreatyTextBallot cfg.senators)
      (slotAvailable : state.senateRounds.length < 2) (valid : vote.validFor cfg.text)
      (roundMatches : vote.round.val = state.senateRounds.length) :
      TreatyVoteStep cfg state { state with senateRounds := state.senateRounds ++ [vote] }

theorem treaty_step_preserves_procedure_invariant (cfg : HumanRightsTreatyConfiguration)
    {before after : TreatyVotingState cfg} (invariant : before.procedureInvariant)
    (step : TreatyVoteStep cfg before after) : after.procedureInvariant := by
  rcases invariant with ⟨chamberBound, senateBound, chamberValid, senateValid, chamberIndexed, senateIndexed⟩
  cases step with
  | chamber vote slot valid roundMatches =>
    refine ⟨?_, senateBound, ?_, senateValid, ?_, senateIndexed⟩
    · simp only [List.length_append, List.length_singleton]
      omega
    · intro round member
      simp only [List.mem_append, List.mem_singleton] at member
      rcases member with old | new
      · exact chamberValid round old
      · subst round; exact valid
    · simp only [List.map_append, List.map_cons, List.map_nil,
        List.length_append, List.length_singleton]
      rw [chamberIndexed, roundMatches, List.range_succ]
  | senate vote slot valid roundMatches =>
    refine ⟨chamberBound, ?_, chamberValid, ?_, chamberIndexed, ?_⟩
    · simp only [List.length_append, List.length_singleton]
      omega
    · intro round member
      simp only [List.mem_append, List.mem_singleton] at member
      rcases member with old | new
      · exact senateValid round old
      · subst round; exact valid
    · simp only [List.map_append, List.map_cons, List.map_nil,
        List.length_append, List.length_singleton]
      rw [senateIndexed, roundMatches, List.range_succ]

inductive TreatyVotingReachable (cfg : HumanRightsTreatyConfiguration) : TreatyVotingState cfg → Prop where
  | initial : TreatyVotingReachable cfg (initialTreatyVotingState cfg)
  | next {before after : TreatyVotingState cfg} (history : TreatyVotingReachable cfg before)
      (step : TreatyVoteStep cfg before after) : TreatyVotingReachable cfg after

theorem treaty_history_preserves_procedure_invariant (cfg : HumanRightsTreatyConfiguration)
    {state : TreatyVotingState cfg} (history : TreatyVotingReachable cfg state) :
    state.procedureInvariant := by
  induction history with
  | initial => simp [TreatyVotingState.procedureInvariant, initialTreatyVotingState]
  | next _ step ih => exact treaty_step_preserves_procedure_invariant cfg ih step

theorem completed_human_rights_treaty_history_has_qualified_approval
    (cfg : HumanRightsTreatyConfiguration) {state : TreatyVotingState cfg}
    (history : TreatyVotingReachable cfg state) (complete : state.complete)
    (humanRights : cfg.humanRightsSubjectCertified = true) : state.qualifiedApproval :=
  ⟨humanRights, complete, treaty_history_preserves_procedure_invariant cfg history⟩

theorem qualified_treaty_has_exactly_four_rounds (cfg : HumanRightsTreatyConfiguration)
    (state : TreatyVotingState cfg) (h : state.qualifiedApproval) :
    state.chamberRounds.length + state.senateRounds.length = 4 := by
  rcases h.2.1 with ⟨chamber, senate⟩
  omega

theorem reachable_treaty_chamber_round_approves_fixed_text
    (cfg : HumanRightsTreatyConfiguration) (state : TreatyVotingState cfg)
    (history : TreatyVotingReachable cfg state) (vote : TreatyTextBallot cfg.deputies)
    (member : vote ∈ state.chamberRounds) :
    vote.text = cfg.text ∧ threeFifths cfg.deputies vote.ballot.yes :=
  (treaty_history_preserves_procedure_invariant cfg history).2.2.1 vote member

theorem reachable_treaty_senate_round_approves_fixed_text
    (cfg : HumanRightsTreatyConfiguration) (state : TreatyVotingState cfg)
    (history : TreatyVotingReachable cfg state) (vote : TreatyTextBallot cfg.senators)
    (member : vote ∈ state.senateRounds) :
    vote.text = cfg.text ∧ threeFifths cfg.senators vote.ballot.yes :=
  (treaty_history_preserves_procedure_invariant cfg history).2.2.2.1 vote member

theorem treaty_different_senate_text_cannot_be_reachable
    (cfg : HumanRightsTreatyConfiguration) (state : TreatyVotingState cfg)
    (vote : TreatyTextBallot cfg.senators) (member : vote ∈ state.senateRounds)
    (different : vote.text ≠ cfg.text) : ¬ TreatyVotingReachable cfg state := by
  intro history
  exact different (reachable_treaty_senate_round_approves_fixed_text cfg state history vote member).1

theorem qualified_treaty_every_round_has_attendance (cfg : HumanRightsTreatyConfiguration)
    (state : TreatyVotingState cfg) (h : state.qualifiedApproval) :
    (∀ vote ∈ state.chamberRounds, absoluteMajority cfg.deputies vote.ballot.present) ∧
    (∀ vote ∈ state.senateRounds, absoluteMajority cfg.senators vote.ballot.present) := by
  exact ⟨fun vote member => threeFifths_has_attendance cfg.deputiesPositive vote.ballot
      (h.2.2.2.2.1 vote member).2,
    fun vote member => threeFifths_has_attendance cfg.senatorsPositive vote.ballot
      (h.2.2.2.2.2.1 vote member).2⟩

theorem qualified_treaty_records_two_distinct_turns (cfg : HumanRightsTreatyConfiguration)
    (state : TreatyVotingState cfg) (h : state.qualifiedApproval) :
    state.chamberRounds.map (·.round.val) = [0, 1] ∧
    state.senateRounds.map (·.round.val) = [0, 1] := by
  have chamberIndexed := h.2.2.2.2.2.2.1
  have senateIndexed := h.2.2.2.2.2.2.2
  rcases h.2.1 with ⟨chamberLength, senateLength⟩
  simp only [chamberLength] at chamberIndexed
  simp only [senateLength] at senateIndexed
  exact ⟨chamberIndexed, senateIndexed⟩

theorem completed_treaty_history_has_no_further_voting_step
    (cfg : HumanRightsTreatyConfiguration) (state after : TreatyVotingState cfg)
    (complete : state.complete) : ¬ TreatyVoteStep cfg state after := by
  rcases complete with ⟨chamber, senate⟩
  intro step
  cases step <;> omega

theorem non_human_rights_subject_cannot_gain_qualified_treaty_approval
    (cfg : HumanRightsTreatyConfiguration) (state : TreatyVotingState cfg)
    (notHumanRights : cfg.humanRightsSubjectCertified = false) : ¬ state.qualifiedApproval := by
  intro h
  have := h.1
  simp_all

/-- Resultado restrito à equivalência constitucional com incorporação já
    certificada externamente. Não gera ratificação, vigência ou promulgação. -/
def treatyConstitutionalEquivalenceEstablishedUnderArt5Paragraph3
    {cfg : HumanRightsTreatyConfiguration} (state : TreatyVotingState cfg)
    (incorporationIntoBrazilianLawCertified : Bool) : Prop :=
  state.qualifiedApproval ∧ incorporationIntoBrazilianLawCertified = true

instance {cfg : HumanRightsTreatyConfiguration} (state : TreatyVotingState cfg) (incorporated : Bool) :
    Decidable (treatyConstitutionalEquivalenceEstablishedUnderArt5Paragraph3 state incorporated) := by
  unfold treatyConstitutionalEquivalenceEstablishedUnderArt5Paragraph3; infer_instance

theorem qualified_votes_alone_do_not_establish_domestic_treaty_equivalence
    (cfg : HumanRightsTreatyConfiguration) (state : TreatyVotingState cfg) :
    ¬ treatyConstitutionalEquivalenceEstablishedUnderArt5Paragraph3 state false := by
  simp [treatyConstitutionalEquivalenceEstablishedUnderArt5Paragraph3]

end Leis.Constitution
