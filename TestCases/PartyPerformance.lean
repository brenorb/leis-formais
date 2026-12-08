import Leis

namespace Leis.Tests.PartyPerformance

open Constitution

def nineVoteUnits (localVotes : Nat) (bound : localVotes ≤ 10000 := by omega) : List (UnitPartyVotes 27) :=
  List.ofFn (fun i : Fin 9 => ⟨⟨i.val, by omega⟩, 10000, by decide, localVotes, bound⟩)

def votes2026 : PartyPerformanceFacts 27 513 where
  unitsPositive := by decide
  houseSeatsPositive := by decide
  nationalValidVotes := 1000000
  nationalVotesPositive := by decide
  nationalPartyVotes := 25000
  nationalPartyBound := by decide
  qualifyingVoteUnits := nineVoteUnits 150
  distinctVoteUnits := by decide
  localValidVotesBound := by decide
  localPartyVotesBound := by decide
  electedUnits := []
  distinctElectedUnits := by decide
  houseSeatBound := by decide

def belowNational : PartyPerformanceFacts 27 513 :=
  { votes2026 with
    nationalPartyVotes := 24999
    nationalPartyBound := by decide
    localPartyVotesBound := by decide }

def belowLocal : PartyPerformanceFacts 27 513 :=
  { votes2026 with
    qualifyingVoteUnits := nineVoteUnits 149
    distinctVoteUnits := by decide
    localValidVotesBound := by decide
    localPartyVotesBound := by decide }

def eightUnits : PartyPerformanceFacts 27 513 :=
  { votes2026 with
    qualifyingVoteUnits := votes2026.qualifyingVoteUnits.take 8
    distinctVoteUnits := by decide
    localValidVotesBound := by decide
    localPartyVotesBound := by decide }

def thirteenSeatsInNineUnits : List (UnitPartySeats 27) :=
  List.ofFn (fun i : Fin 9 => ⟨⟨i.val, by omega⟩, if i.val = 0 then 5 else 1, by split <;> decide⟩)

def seats2026 : PartyPerformanceFacts 27 513 :=
  { votes2026 with
    nationalPartyVotes := 20000
    nationalPartyBound := by decide
    qualifyingVoteUnits := []
    distinctVoteUnits := by decide
    localValidVotesBound := by decide
    localPartyVotesBound := by decide
    electedUnits := thirteenSeatsInNineUnits
    distinctElectedUnits := by decide
    houseSeatBound := by decide }

example : partyPerformanceRule .following2018 = ⟨15, 10, 9⟩ := by decide
example : partyPerformanceRule .following2022 = ⟨20, 10, 11⟩ := by decide
example : partyPerformanceRule .following2026 = ⟨25, 15, 13⟩ := by decide
example : partyPerformanceRule .from2030 = ⟨30, 20, 15⟩ := by decide
example : partyVotePerformancePath (partyPerformanceRule .following2026) votes2026 := by decide
example : ¬ partySeatPerformancePath (partyPerformanceRule .following2026) votes2026 := by decide
example : partyPerformanceThresholdMet .following2026 votes2026 := by decide
example : ¬ partyPerformanceThresholdMet .from2030 votes2026 := by decide
example : ¬ partyPerformanceThresholdMet .following2026 belowNational := by decide
example : ¬ partyPerformanceThresholdMet .following2026 belowLocal := by decide
example : ¬ partyPerformanceThresholdMet .following2026 eightUnits := by decide
example : ¬ partyVotePerformancePath (partyPerformanceRule .following2026) seats2026 := by decide
example : partySeatPerformancePath (partyPerformanceRule .following2026) seats2026 := by decide
example : partyPerformanceThresholdMet .following2026 seats2026 := by decide
example : ¬ partyPerformanceThresholdMet .from2030 seats2026 := by decide
example : (27 + 2) / 3 = 9 := by decide
example : (28 + 2) / 3 = 10 := by decide
example : ¬ (([⟨0, 100, by decide, 10, by decide⟩, ⟨0, 100, by decide, 10, by decide⟩] :
    List (UnitPartyVotes 27)).map (·.unitId)).Nodup := by decide

end Leis.Tests.PartyPerformance
