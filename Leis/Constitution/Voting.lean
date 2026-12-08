import Leis.Constitution.Quorum

/-!
CF arts. 47 e 69. Modelo de deliberação binária: votos favoráveis e contrários,
com abstenções contabilizadas na presença, mas fora dos votos válidos.
O art. 47 é a regra geral, aplicável quando não há disposição constitucional
especial. O modelo não resolve regras regimentais de desempate.
-/

namespace Leis.Constitution

/-- Uma votação fisicamente possível em um colegiado de `members` membros. -/
structure Ballot (members : Nat) where
  present : Nat
  yes : Nat
  no : Nat
  abstain : Nat
  attendanceBound : present ≤ members
  accounting : yes + no + abstain = present
  deriving DecidableEq, Repr

theorem Ballot.yes_le_present {members : Nat} (v : Ballot members) :
    v.yes ≤ v.present := by
  have := v.accounting
  omega

/-- CF 47: presença da maioria absoluta e maioria dos votos na votação binária. -/
def ordinaryApproved {members : Nat} (v : Ballot members) : Prop :=
  absoluteMajority members v.present ∧ v.no < v.yes

/-- CF 69: maioria absoluta dos membros, e não apenas dos presentes. -/
def complementaryApproved {members : Nat} (v : Ballot members) : Prop :=
  absoluteMajority members v.yes

instance {members : Nat} (v : Ballot members) : Decidable (ordinaryApproved v) :=
  inferInstanceAs (Decidable (_ ∧ _))

instance {members : Nat} (v : Ballot members) : Decidable (complementaryApproved v) :=
  inferInstanceAs (Decidable (absoluteMajority members v.yes))

theorem complementary_has_attendance {members : Nat} (v : Ballot members)
    (h : complementaryApproved v) : absoluteMajority members v.present :=
  absoluteMajority_monotone h v.yes_le_present

theorem complementary_implies_ordinary {members : Nat} (v : Ballot members)
    (h : complementaryApproved v) : ordinaryApproved v := by
  refine ⟨complementary_has_attendance v h, ?_⟩
  unfold complementaryApproved absoluteMajority at h
  have := v.accounting
  have := v.attendanceBound
  omega

theorem no_ordinary_without_attendance {members : Nat} (v : Ballot members)
    (h : ¬ absoluteMajority members v.present) : ¬ ordinaryApproved v := by
  intro approved
  exact h approved.1

theorem tied_vote_not_ordinary {members : Nat} (v : Ballot members)
    (h : v.yes = v.no) : ¬ ordinaryApproved v := by
  intro approved
  have := approved.2
  omega

theorem threeFifths_has_attendance {members : Nat} (positive : 0 < members)
    (v : Ballot members) (h : threeFifths members v.yes) :
    absoluteMajority members v.present :=
  absoluteMajority_monotone (threeFifths_implies_absoluteMajority positive h)
    v.yes_le_present

end Leis.Constitution
