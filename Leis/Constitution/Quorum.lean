import Std

/-!
Quóruns da Constituição Federal, arts. 47, 60 § 2º e 69.
Fonte: sources/constituicao.md, snapshot identificado em sources/manifest.json.
Os votos favoráveis são contados como números naturais; o modelo de votação
acrescentará os limites físicos e a distinção entre votos e presenças.
-/

namespace Leis.Constitution

/-- Maioria absoluta dos membros: estritamente mais da metade. -/
def absoluteMajority (members yes : Nat) : Prop := members < 2 * yes

/-- Pelo menos três quintos dos membros, sem arredondamento por divisão. -/
def threeFifths (members yes : Nat) : Prop := 3 * members ≤ 5 * yes

instance (members yes : Nat) : Decidable (absoluteMajority members yes) :=
  inferInstanceAs (Decidable (members < 2 * yes))

instance (members yes : Nat) : Decidable (threeFifths members yes) :=
  inferInstanceAs (Decidable (3 * members ≤ 5 * yes))

theorem absoluteMajority_monotone {members a b : Nat}
    (h : absoluteMajority members a) (hab : a ≤ b) : absoluteMajority members b := by
  unfold absoluteMajority at *
  omega

theorem threeFifths_monotone {members a b : Nat}
    (h : threeFifths members a) (hab : a ≤ b) : threeFifths members b := by
  unfold threeFifths at *
  omega

theorem threeFifths_implies_absoluteMajority {members yes : Nat}
    (positive : 0 < members) (h : threeFifths members yes) :
    absoluteMajority members yes := by
  unfold threeFifths at h
  unfold absoluteMajority
  omega

theorem half_is_not_absoluteMajority (half : Nat) :
    ¬ absoluteMajority (2 * half) half := by
  unfold absoluteMajority
  omega

theorem absoluteMajority_iff_minimum (members yes : Nat) :
    absoluteMajority members yes ↔ members / 2 + 1 ≤ yes := by
  unfold absoluteMajority
  omega

theorem threeFifths_iff_minimum (members yes : Nat) :
    threeFifths members yes ↔ (3 * members + 4) / 5 ≤ yes := by
  unfold threeFifths
  omega

end Leis.Constitution
