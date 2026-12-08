import Leis

namespace Leis.Tests

open Constitution

/-- Exemplos com todos os membros presentes; totais são parâmetros de teste. -/
def fullBallot (members yes : Nat) (bound : yes ≤ members := by omega) : Ballot members :=
  ⟨members, yes, members - yes, 0, Nat.le_refl _, by omega⟩

-- Art. 47: presença de 257 membros não implica 257 votos favoráveis.
def ordinaryExample : Ballot 513 := ⟨257, 129, 128, 0, by decide, by decide⟩
example : ordinaryApproved ordinaryExample := by decide
example : ¬ complementaryApproved ordinaryExample := by decide

-- Abstencionistas contam como presentes, não como votos favoráveis.
def abstentionExample : Ballot 513 := ⟨257, 1, 0, 256, by decide, by decide⟩
example : ordinaryApproved abstentionExample := by decide
example : ¬ complementaryApproved abstentionExample := by decide

def absentQuorum : Ballot 513 := ⟨256, 256, 0, 0, by decide, by decide⟩
example : ¬ ordinaryApproved absentQuorum := by decide
example : complementaryApproved (fullBallot 513 257) := by decide
example : ¬ complementaryApproved (fullBallot 513 256) := by decide

def successfulAmendment : AmendmentVotes 513 81 :=
  ⟨fullBallot 513 308, fullBallot 513 308, fullBallot 81 49, fullBallot 81 49⟩

def failedLastRound : AmendmentVotes 513 81 :=
  { successfulAmendment with senateSecond := fullBallot 81 48 }

example : successfulAmendment.approved := by decide
example : ¬ failedLastRound.approved := by decide

-- Maioria conjunta não substitui aprovação no Senado: 513 + 48 votos bastariam
-- para 3/5 de 594, mas o Senado não atingiu seu próprio quórum de 49.
def unequalHouses : AmendmentVotes 513 81 :=
  ⟨fullBallot 513 513, fullBallot 513 513, fullBallot 81 48, fullBallot 81 48⟩
example : threeFifths (513 + 81) (513 + 48) := by decide
example : ¬ unequalHouses.approved := by decide

def presidentialProposal : AmendmentInitiative 27 := ⟨.president, [], by simp⟩
def deputyProposal (n : Nat) : AmendmentInitiative 27 := ⟨.deputies n, [], by simp⟩
def senatorProposal (n : Nat) : AmendmentInitiative 27 := ⟨.senators n, [], by simp⟩

example : initiativeValid 513 81 (deputyProposal 171) := by decide
example : ¬ initiativeValid 513 81 (deputyProposal 170) := by decide
example : initiativeValid 513 81 (senatorProposal 27) := by decide
example : ¬ initiativeValid 513 81 (senatorProposal 26) := by decide
example : ¬ initiativeValid 513 81 (deputyProposal 514) := by decide

def normalContext : EmergencyContext := ⟨false, false, false⟩
def safeChange : ProtectedChange := ⟨false, false, false, false⟩

example : amendmentPasses presidentialProposal normalContext safeChange
    successfulAmendment false true := by decide
example : ¬ amendmentPasses presidentialProposal ⟨true, false, false⟩ safeChange
    successfulAmendment false true := by decide
example : ¬ amendmentPasses presidentialProposal normalContext ⟨false, false, true, false⟩
    successfulAmendment false true := by decide
example : ¬ amendmentPasses presidentialProposal normalContext safeChange
    successfulAmendment true true := by decide
example : amendmentPasses presidentialProposal normalContext safeChange
    successfulAmendment true false := by decide

end Leis.Tests
