import Leis.Constitution.BillProcedure

/-!
CF art. 61 § 1º: reservas presidenciais de iniciativa para leis ordinárias e
complementares, combinadas com art. 61 § 2º e art. 64 caput.
As categorias reproduzem os recortes do § 1º, incluindo o âmbito territorial
específico da alínea b. A classificação da matéria e a titularidade concreta
do cargo legitimado são entradas; não há classificação automática de projetos.
-/

namespace Leis.Constitution

inductive PresidentialInitiativeSubject where
  | armedForcesStrength
  | directOrAutarchicPositionsFunctionsJobsOrPay
  | territorialAdministrationJusticeTaxesBudgetServicesPersonnel
  | federalOrTerritorialCivilServiceRegime
  | unionProsecutionDefenseAndGeneralSubnationalStandards
  | creationOrExtinctionOfMinistriesAndPublicBodies
  | armedForcesMilitaryPersonnelRegime
  | other
  deriving DecidableEq, Repr

def PresidentialInitiativeSubject.reserved : PresidentialInitiativeSubject → Bool
  | .other => false
  | _ => true

/-- Apenas a reserva do § 1º: "other" não dispensa outras reservas constitucionais. -/
def lawInitiativeMeetsArt61Paragraph1 (subject : PresidentialInitiativeSubject)
    (initiator : GeneralLawInitiator) : Prop :=
  subject.reserved = false ∨ initiator = .president

instance (subject : PresidentialInitiativeSubject) (initiator : GeneralLawInitiator) :
    Decidable (lawInitiativeMeetsArt61Paragraph1 subject initiator) := by
  unfold lawInitiativeMeetsArt61Paragraph1
  infer_instance

theorem reserved_subject_requires_president (subject : PresidentialInitiativeSubject)
    (initiator : GeneralLawInitiator) (reserved : subject.reserved = true)
    (h : lawInitiativeMeetsArt61Paragraph1 subject initiator) : initiator = .president := by
  simpa [lawInitiativeMeetsArt61Paragraph1, reserved] using h

theorem citizen_petition_cannot_override_presidential_reservation
    (subject : PresidentialInitiativeSubject) (reserved : subject.reserved = true) :
    ¬ lawInitiativeMeetsArt61Paragraph1 subject .citizens := by
  simp [lawInitiativeMeetsArt61Paragraph1, reserved]

theorem territorial_tax_reservation_is_presidential :
    ¬ lawInitiativeMeetsArt61Paragraph1
      .territorialAdministrationJusticeTaxesBudgetServicesPersonnel .deputyOrSenator := by decide

/-- Os casos sem Casa inicial definida em `requiredStartingHouse` permanecem
    fora desse controle específico, não são certificados como livres de outras regras. -/
def startingHouseMeetsModeledRule (initiator : GeneralLawInitiator) (house : House) : Prop :=
  requiredStartingHouse initiator = none ∨ requiredStartingHouse initiator = some house

instance (initiator : GeneralLawInitiator) (house : House) :
    Decidable (startingHouseMeetsModeledRule initiator house) := by
  unfold startingHouseMeetsModeledRule
  infer_instance

def popularPetitionMeetsInitiatorRule {states : Nat} (initiator : GeneralLawInitiator)
    (petition : Option (PopularInitiative states)) : Prop :=
  match initiator with
  | .citizens => match petition with
      | none => False
      | some proposal => proposal.valid
  | _ => True

instance {states : Nat} (initiator : GeneralLawInitiator) (petition : Option (PopularInitiative states)) :
    Decidable (popularPetitionMeetsInitiatorRule initiator petition) := by
  cases initiator <;> cases petition <;> unfold popularPetitionMeetsInitiatorRule <;> infer_instance

def billIntroductionMeetsModeledRules {states : Nat} (cfg : BillConfiguration)
    (subject : PresidentialInitiativeSubject) (initiator : GeneralLawInitiator)
    (petition : Option (PopularInitiative states)) : Prop :=
  lawInitiativeMeetsArt61Paragraph1 subject initiator ∧
  startingHouseMeetsModeledRule initiator cfg.startingHouse ∧
  popularPetitionMeetsInitiatorRule initiator petition

instance {states : Nat} (cfg : BillConfiguration) (subject : PresidentialInitiativeSubject)
    (initiator : GeneralLawInitiator) (petition : Option (PopularInitiative states)) :
    Decidable (billIntroductionMeetsModeledRules cfg subject initiator petition) := by
  unfold billIntroductionMeetsModeledRules
  infer_instance

theorem presidential_introduction_requires_chamber {states : Nat} (cfg : BillConfiguration)
    (subject : PresidentialInitiativeSubject) (petition : Option (PopularInitiative states))
    (h : billIntroductionMeetsModeledRules cfg subject .president petition) :
    cfg.startingHouse = .chamber := by
  have starting := h.2.1
  cases house : cfg.startingHouse <;>
    simp_all [startingHouseMeetsModeledRule, requiredStartingHouse]

theorem citizen_introduction_requires_qualifying_petition {states : Nat}
    (cfg : BillConfiguration) (subject : PresidentialInitiativeSubject)
    (petition : PopularInitiative states)
    (h : billIntroductionMeetsModeledRules cfg subject .citizens (some petition)) : petition.valid := h.2.2

theorem missing_citizen_petition_blocks_introduction (states : Nat)
    (cfg : BillConfiguration) (subject : PresidentialInitiativeSubject) :
    ¬ billIntroductionMeetsModeledRules (states := states) cfg subject .citizens none := by
  simp [billIntroductionMeetsModeledRules, popularPetitionMeetsInitiatorRule]

structure ModeledBillIntroduction (states : Nat) (cfg : BillConfiguration) where
  subject : PresidentialInitiativeSubject
  initiator : GeneralLawInitiator
  petition : Option (PopularInitiative states)
  compliant : billIntroductionMeetsModeledRules cfg subject initiator petition

/-- Combina iniciativa modelada e histórico, sem afirmar validade jurídica integral. -/
structure IntroducedBillHistory (states : Nat) (cfg : BillConfiguration)
    (originalText : String) (state : BillState) where
  introduction : ModeledBillIntroduction states cfg
  trace : BillReachable cfg originalText state

theorem introduced_promulgated_bill_preserves_bicameral_approval {states : Nat}
    (cfg : BillConfiguration) (originalText : String) (state : BillState)
    (history : IntroducedBillHistory states cfg originalText state)
    (promulgated : state.stage = .promulgated) : state.sameTextApprovedByBoth :=
  promulgated_bill_has_same_text_approved_by_both cfg originalText state history.trace promulgated

end Leis.Constitution
