import Std

/-!
Art. 5º XXXVI e XLVIII. A constituição da posição protegida, o prejuízo
legislativo e a classificação de separação penal são certificações jurídicas.
Não se infere proteção de mera expectativa nem uma unidade penal diferente
para cada idade numérica. Os grupos e estabelecimentos são identificadores
juridicamente qualificados, não números de prédios ou categorias arbitrárias.
-/
namespace Leis.Constitution

inductive LegalCertaintyPositionKind where
  | acquiredRight
  | perfectedJuridicalAct
  | resJudicata
  deriving DecidableEq, Repr

structure LegalCertaintyClaim where
  kind : LegalCertaintyPositionKind
  positionProtectedAgainstNewLawCertified : Bool
  prejudicedByNewLawCertified : Bool
  deriving DecidableEq, Repr

def LegalCertaintyClaim.newLawApplicationMeetsArt5XXXVI (claim : LegalCertaintyClaim) : Prop :=
  claim.positionProtectedAgainstNewLawCertified = true → claim.prejudicedByNewLawCertified = false

instance (claim : LegalCertaintyClaim) : Decidable claim.newLawApplicationMeetsArt5XXXVI := by
  unfold LegalCertaintyClaim.newLawApplicationMeetsArt5XXXVI; infer_instance

def newLawApplicationsMeetArt5XXXVI (claims : List LegalCertaintyClaim) : Prop :=
  ∀ claim ∈ claims, claim.newLawApplicationMeetsArt5XXXVI

instance (claims : List LegalCertaintyClaim) : Decidable (newLawApplicationsMeetArt5XXXVI claims) := by
  unfold newLawApplicationsMeetArt5XXXVI; infer_instance

theorem protected_position_cannot_be_prejudiced_by_new_law (claim : LegalCertaintyClaim)
    (protectedPosition : claim.positionProtectedAgainstNewLawCertified = true)
    (h : claim.newLawApplicationMeetsArt5XXXVI) : claim.prejudicedByNewLawCertified = false :=
  h protectedPosition

theorem one_protected_position_cannot_compensate_harm_to_another
    (claims : List LegalCertaintyClaim) (claim : LegalCertaintyClaim) (member : claim ∈ claims)
    (protectedPosition : claim.positionProtectedAgainstNewLawCertified = true)
    (harm : claim.prejudicedByNewLawCertified = true) : ¬ newLawApplicationsMeetArt5XXXVI claims := by
  intro h
  have noHarm := h claim member protectedPosition
  simp_all

theorem legal_certainty_checks_accumulate (first second : List LegalCertaintyClaim) :
    newLawApplicationsMeetArt5XXXVI (first ++ second) ↔
    newLawApplicationsMeetArt5XXXVI first ∧ newLawApplicationsMeetArt5XXXVI second := by
  simp [newLawApplicationsMeetArt5XXXVI, or_imp, forall_and]

structure SentenceCustodyPlacement where
  classificationUnderConstitutionCertified : Bool
  offenseNatureSeparationGroup : Nat
  ageSeparationGroup : Nat
  sexSeparationGroup : Nat
  legallyQualifiedEstablishment : Nat
  deriving DecidableEq, Repr

def SentenceCustodyPlacement.requiresSeparationFrom
    (first second : SentenceCustodyPlacement) : Prop :=
  first.offenseNatureSeparationGroup ≠ second.offenseNatureSeparationGroup ∨
  first.ageSeparationGroup ≠ second.ageSeparationGroup ∨
  first.sexSeparationGroup ≠ second.sexSeparationGroup

instance (first second : SentenceCustodyPlacement) : Decidable (first.requiresSeparationFrom second) := by
  unfold SentenceCustodyPlacement.requiresSeparationFrom; infer_instance

theorem penal_separation_requirement_symmetric (first second : SentenceCustodyPlacement) :
    first.requiresSeparationFrom second ↔ second.requiresSeparationFrom first := by
  simp only [SentenceCustodyPlacement.requiresSeparationFrom, ne_comm]

/-- XLVIII: os grupos de separação legalmente pertinentes devem ser preservados
    na alocação. A função não classifica pessoas ou prédios a partir de relatos. -/
def sentenceCustodyPlacementsMeetArt5XLVIII (roster : List SentenceCustodyPlacement) : Prop :=
  (∀ placement ∈ roster, placement.classificationUnderConstitutionCertified = true) ∧
  ∀ first ∈ roster, ∀ second ∈ roster, first.requiresSeparationFrom second →
    first.legallyQualifiedEstablishment ≠ second.legallyQualifiedEstablishment

instance (roster : List SentenceCustodyPlacement) :
    Decidable (sentenceCustodyPlacementsMeetArt5XLVIII roster) := by
  unfold sentenceCustodyPlacementsMeetArt5XLVIII; infer_instance

theorem incompatible_penal_groups_require_distinct_establishments
    (roster : List SentenceCustodyPlacement) (first second : SentenceCustodyPlacement)
    (firstMember : first ∈ roster) (secondMember : second ∈ roster)
    (incompatible : first.requiresSeparationFrom second)
    (h : sentenceCustodyPlacementsMeetArt5XLVIII roster) :
    first.legallyQualifiedEstablishment ≠ second.legallyQualifiedEstablishment :=
  h.2 first firstMember second secondMember incompatible

theorem removing_penal_placements_preserves_separation
    (smaller larger : List SentenceCustodyPlacement)
    (included : ∀ placement ∈ smaller, placement ∈ larger)
    (h : sentenceCustodyPlacementsMeetArt5XLVIII larger) :
    sentenceCustodyPlacementsMeetArt5XLVIII smaller := by
  exact ⟨fun placement member => h.1 placement (included placement member),
    fun first firstMember second secondMember incompatible =>
      h.2 first (included first firstMember) second (included second secondMember) incompatible⟩

theorem adding_penal_placement_requires_compatibility_with_existing_roster
    (placement : SentenceCustodyPlacement) (roster : List SentenceCustodyPlacement) :
    sentenceCustodyPlacementsMeetArt5XLVIII (placement :: roster) ↔
    placement.classificationUnderConstitutionCertified = true ∧
    sentenceCustodyPlacementsMeetArt5XLVIII roster ∧
    (∀ existing ∈ roster, placement.requiresSeparationFrom existing →
      placement.legallyQualifiedEstablishment ≠ existing.legallyQualifiedEstablishment) := by
  constructor
  · intro h
    refine ⟨h.1 placement (by simp), ?_, ?_⟩
    · exact removing_penal_placements_preserves_separation roster (placement :: roster)
        (fun _ member => by simp [member]) h
    · intro existing member incompatible
      exact h.2 placement (by simp) existing (by simp [member]) incompatible
  · rintro ⟨classified, previous, compatible⟩
    constructor
    · intro candidate member
      simp only [List.mem_cons] at member
      rcases member with equal | old
      · subst candidate; exact classified
      · exact previous.1 candidate old
    · intro first firstMember second secondMember incompatible
      simp only [List.mem_cons] at firstMember secondMember
      rcases firstMember with firstNew | firstOld
      · subst first
        rcases secondMember with secondNew | secondOld
        · subst second
          simp [SentenceCustodyPlacement.requiresSeparationFrom] at incompatible
        · exact compatible second secondOld incompatible
      · rcases secondMember with secondNew | secondOld
        · subst second
          exact Ne.symm (compatible first firstOld
            ((penal_separation_requirement_symmetric first placement).mp incompatible))
        · exact previous.2 first firstOld second secondOld incompatible

end Leis.Constitution
