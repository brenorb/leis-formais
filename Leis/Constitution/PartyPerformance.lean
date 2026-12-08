import Std

/-!
CF art. 17 § 3º e EC 97/2017 art. 3º. O ciclo é o da eleição para a Câmara
que define o acesso na legislatura seguinte. Dados eleitorais e titularidade
dos votos e mandatos são certificados externamente; não se modela a apuração
ou a distribuição proporcional de cadeiras.
-/

namespace Leis.Constitution

inductive PartyPerformanceCycle where
  | following2018
  | following2022
  | following2026
  | from2030
  deriving DecidableEq, Repr

structure PartyPerformanceRule where
  nationalPermille : Nat
  unitPermille : Nat
  minimumDeputies : Nat
  deriving DecidableEq, Repr

def partyPerformanceRule : PartyPerformanceCycle → PartyPerformanceRule
  | .following2018 => ⟨15, 10, 9⟩
  | .following2022 => ⟨20, 10, 11⟩
  | .following2026 => ⟨25, 15, 13⟩
  | .from2030 => ⟨30, 20, 15⟩

structure UnitPartyVotes (units : Nat) where
  unitId : Fin units
  totalValidVotes : Nat
  totalPositive : 0 < totalValidVotes
  partyVotes : Nat
  partyBound : partyVotes ≤ totalValidVotes

structure UnitPartySeats (units : Nat) where
  unitId : Fin units
  deputies : Nat
  positive : 0 < deputies

structure PartyPerformanceFacts (units houseSeats : Nat) where
  unitsPositive : 0 < units
  houseSeatsPositive : 0 < houseSeats
  nationalValidVotes : Nat
  nationalVotesPositive : 0 < nationalValidVotes
  nationalPartyVotes : Nat
  nationalPartyBound : nationalPartyVotes ≤ nationalValidVotes
  qualifyingVoteUnits : List (UnitPartyVotes units)
  distinctVoteUnits : (qualifyingVoteUnits.map (·.unitId)).Nodup
  localValidVotesBound : (qualifyingVoteUnits.map (·.totalValidVotes)).sum ≤ nationalValidVotes
  localPartyVotesBound : (qualifyingVoteUnits.map (·.partyVotes)).sum ≤ nationalPartyVotes
  electedUnits : List (UnitPartySeats units)
  distinctElectedUnits : (electedUnits.map (·.unitId)).Nodup
  houseSeatBound : (electedUnits.map (·.deputies)).sum ≤ houseSeats

def partyVotePerformancePath {units houseSeats : Nat} (rule : PartyPerformanceRule)
    (facts : PartyPerformanceFacts units houseSeats) : Prop :=
  rule.nationalPermille * facts.nationalValidVotes ≤ 1000 * facts.nationalPartyVotes ∧
  units ≤ 3 * facts.qualifyingVoteUnits.length ∧
  ∀ unit ∈ facts.qualifyingVoteUnits, rule.unitPermille * unit.totalValidVotes ≤ 1000 * unit.partyVotes

def partySeatPerformancePath {units houseSeats : Nat} (rule : PartyPerformanceRule)
    (facts : PartyPerformanceFacts units houseSeats) : Prop :=
  rule.minimumDeputies ≤ (facts.electedUnits.map (·.deputies)).sum ∧
  units ≤ 3 * facts.electedUnits.length

instance {units houseSeats : Nat} (rule : PartyPerformanceRule) (facts : PartyPerformanceFacts units houseSeats) :
    Decidable (partyVotePerformancePath rule facts) := by
  unfold partyVotePerformancePath
  infer_instance

instance {units houseSeats : Nat} (rule : PartyPerformanceRule) (facts : PartyPerformanceFacts units houseSeats) :
    Decidable (partySeatPerformancePath rule facts) := by
  unfold partySeatPerformancePath
  infer_instance

/-- As duas vias são alternativas; não é necessário satisfazer ambas. -/
def partyPerformanceThresholdMet {units houseSeats : Nat} (cycle : PartyPerformanceCycle)
    (facts : PartyPerformanceFacts units houseSeats) : Prop :=
  partyVotePerformancePath (partyPerformanceRule cycle) facts ∨
  partySeatPerformancePath (partyPerformanceRule cycle) facts

instance {units houseSeats : Nat} (cycle : PartyPerformanceCycle) (facts : PartyPerformanceFacts units houseSeats) :
    Decidable (partyPerformanceThresholdMet cycle facts) := by
  unfold partyPerformanceThresholdMet
  infer_instance

theorem one_third_spread_uses_ceiling (units represented : Nat) :
    units ≤ 3 * represented ↔ (units + 2) / 3 ≤ represented := by omega

theorem positive_seat_allocations_bound_unit_count {units : Nat} (allocations : List (UnitPartySeats units)) :
    allocations.length ≤ (allocations.map (·.deputies)).sum := by
  induction allocations with
  | nil => simp
  | cons unit rest ih =>
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    have := unit.positive
    omega

theorem party_vote_route_sufficient {units houseSeats : Nat} (cycle : PartyPerformanceCycle)
    (facts : PartyPerformanceFacts units houseSeats)
    (votes : partyVotePerformancePath (partyPerformanceRule cycle) facts) :
    partyPerformanceThresholdMet cycle facts := .inl votes

theorem party_seat_route_sufficient {units houseSeats : Nat} (cycle : PartyPerformanceCycle)
    (facts : PartyPerformanceFacts units houseSeats)
    (seats : partySeatPerformancePath (partyPerformanceRule cycle) facts) :
    partyPerformanceThresholdMet cycle facts := .inr seats

theorem party_both_failed_routes_block_threshold {units houseSeats : Nat} (cycle : PartyPerformanceCycle)
    (facts : PartyPerformanceFacts units houseSeats)
    (votes : ¬ partyVotePerformancePath (partyPerformanceRule cycle) facts)
    (seats : ¬ partySeatPerformancePath (partyPerformanceRule cycle) facts) :
    ¬ partyPerformanceThresholdMet cycle facts := by
  intro met
  cases met with
  | inl h => exact votes h
  | inr h => exact seats h

theorem final_party_rule_implies_2026_rule {units houseSeats : Nat}
    (facts : PartyPerformanceFacts units houseSeats) (met : partyPerformanceThresholdMet .from2030 facts) :
    partyPerformanceThresholdMet .following2026 facts := by
  cases met with
  | inl votes =>
    rcases votes with ⟨national, spread, localShares⟩
    apply Or.inl
    refine ⟨?_, spread, ?_⟩
    · change 30 * facts.nationalValidVotes ≤ 1000 * facts.nationalPartyVotes at national
      change 25 * facts.nationalValidVotes ≤ 1000 * facts.nationalPartyVotes
      omega
    · intro unit member
      have share := localShares unit member
      change 20 * unit.totalValidVotes ≤ 1000 * unit.partyVotes at share
      change 15 * unit.totalValidVotes ≤ 1000 * unit.partyVotes
      omega
  | inr seats =>
    apply Or.inr
    rcases seats with ⟨number, spread⟩
    refine ⟨?_, spread⟩
    change 15 ≤ (facts.electedUnits.map (·.deputies)).sum at number
    change 13 ≤ (facts.electedUnits.map (·.deputies)).sum
    omega

end Leis.Constitution
