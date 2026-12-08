import Leis

namespace Leis.Tests.HumanRightsTreaties
open Constitution

def cfg : HumanRightsTreatyConfiguration := ⟨"tratado-v1", true, 513, 81, by decide, by decide⟩

def fullBallot (members yes : Nat) (bound : yes ≤ members := by omega) : Ballot members :=
  ⟨members, yes, members - yes, 0, Nat.le_refl _, by omega⟩

def chamberFirst : TreatyTextBallot cfg.deputies := ⟨cfg.text, 0, fullBallot 513 308⟩
def chamberSecond : TreatyTextBallot cfg.deputies := ⟨cfg.text, 1, fullBallot 513 308⟩
def senateFirst : TreatyTextBallot cfg.senators := ⟨cfg.text, 0, fullBallot 81 49⟩
def senateSecond : TreatyTextBallot cfg.senators := ⟨cfg.text, 1, fullBallot 81 49⟩

def start : TreatyVotingState cfg := initialTreatyVotingState cfg
def s1 : TreatyVotingState cfg := ⟨[], [senateFirst]⟩
def s2 : TreatyVotingState cfg := ⟨[chamberFirst], [senateFirst]⟩
def s3 : TreatyVotingState cfg := ⟨[chamberFirst], [senateFirst, senateSecond]⟩
def finished : TreatyVotingState cfg := ⟨[chamberFirst, chamberSecond], [senateFirst, senateSecond]⟩

-- O recorte do § 3º permite construir o histórico sem impor a ordem de PEC.
example : TreatyVoteStep cfg start s1 := .senate _ _ (by decide) (by decide) (by decide)
example : TreatyVotingReachable cfg finished := by
  have h0 : TreatyVotingReachable cfg start := .initial
  have h1 : TreatyVotingReachable cfg s1 :=
    .next h0 (.senate _ _ (by decide) (by decide) (by decide))
  have h2 : TreatyVotingReachable cfg s2 :=
    .next h1 (.chamber _ _ (by decide) (by decide) (by decide))
  have h3 : TreatyVotingReachable cfg s3 :=
    .next h2 (.senate _ _ (by decide) (by decide) (by decide))
  exact .next h3 (.chamber _ _ (by decide) (by decide) (by decide))

example : finished.qualifiedApproval := by decide
example : ¬ start.qualifiedApproval := by decide
example : ¬ s2.qualifiedApproval := by decide
example : ¬ s3.qualifiedApproval := by decide
example : treatyConstitutionalEquivalenceEstablishedUnderArt5Paragraph3 finished true := by decide
example : ¬ treatyConstitutionalEquivalenceEstablishedUnderArt5Paragraph3 finished false := by decide
example : ¬ TreatyVoteStep cfg finished finished :=
  completed_treaty_history_has_no_further_voting_step cfg finished finished (by decide)

def missingSenateRound : TreatyVotingState cfg := ⟨[chamberFirst, chamberSecond], [senateFirst]⟩
example : ¬ missingSenateRound.complete := by decide
example : ¬ missingSenateRound.qualifiedApproval := by decide

def lowChamberVote : TreatyTextBallot cfg.deputies := ⟨cfg.text, 1, fullBallot 513 307⟩
def lowSenateVote : TreatyTextBallot cfg.senators := ⟨cfg.text, 1, fullBallot 81 48⟩
example : ¬ lowChamberVote.validFor cfg.text := by decide
example : ¬ lowSenateVote.validFor cfg.text := by decide
example : ¬ (TreatyVotingState.mk [chamberFirst, lowChamberVote]
    [senateFirst, senateSecond]).qualifiedApproval := by decide
example : ¬ (TreatyVotingState.mk [chamberFirst, chamberSecond]
    [senateFirst, lowSenateVote]).qualifiedApproval := by decide

def differentTextVote : TreatyTextBallot cfg.senators :=
  ⟨"tratado-v2", 1, fullBallot 81 81⟩
def mixedTexts : TreatyVotingState cfg :=
  ⟨[chamberFirst, chamberSecond], [senateFirst, differentTextVote]⟩
example : mixedTexts.complete := by decide
example : ¬ mixedTexts.qualifiedApproval := by decide
example : ¬ TreatyVotingReachable cfg mixedTexts :=
  treaty_different_senate_text_cannot_be_reachable cfg mixedTexts differentTextVote (by decide) (by decide)

-- Quatro registros sem quatro turnos distintos não bastam.
example : ¬ (TreatyVotingState.mk [chamberFirst, chamberFirst]
    [senateFirst, senateSecond]).qualifiedApproval := by decide
example : ¬ (TreatyVotingState.mk [chamberFirst, chamberSecond]
    [senateFirst, senateFirst]).qualifiedApproval := by decide
example : ¬ (TreatyVotingState.mk [chamberSecond, chamberFirst]
    [senateFirst, senateSecond]).qualifiedApproval := by decide
example : ¬ (TreatyVotingState.mk [chamberFirst, chamberSecond, chamberSecond]
    [senateFirst, senateSecond]).qualifiedApproval := by decide

def nonRightsCfg : HumanRightsTreatyConfiguration := { cfg with humanRightsSubjectCertified := false }
def nonRightsState : TreatyVotingState nonRightsCfg :=
  ⟨[chamberFirst, chamberSecond], [senateFirst, senateSecond]⟩
example : nonRightsState.procedureInvariant := by decide
example : nonRightsState.complete := by decide
example : ¬ nonRightsState.qualifiedApproval := by decide

def allChamberFirst : TreatyTextBallot cfg.deputies := ⟨cfg.text, 0, fullBallot 513 513⟩
def allChamberSecond : TreatyTextBallot cfg.deputies := ⟨cfg.text, 1, fullBallot 513 513⟩
example : threeFifths (513 + 81) (513 + 48) := by decide
example : ¬ (TreatyVotingState.mk [allChamberFirst, allChamberSecond]
    [senateFirst, lowSenateVote]).qualifiedApproval := by decide
def allSenateFirst : TreatyTextBallot cfg.senators := ⟨cfg.text, 0, fullBallot 81 81⟩
example : ¬ (TreatyVotingState.mk [chamberFirst, chamberSecond]
    [allSenateFirst, lowSenateVote]).qualifiedApproval := by decide

end Leis.Tests.HumanRightsTreaties
