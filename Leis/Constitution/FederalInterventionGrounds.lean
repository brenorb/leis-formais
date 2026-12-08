import Std

/-!
Arts. 34 e 35: fundamentos da intervenção da União. Não se importa legislação
estadual nem se decide intervenção estadual em Municípios. Os fatos de invasão,
coação, gravidade, dívida e violação de princípio são certificados juridicamente.
Fundamento material não é decreto, procedimento completo ou juízo de conveniência.
-/
namespace Leis.Constitution

structure ConsecutiveDefaultDuration where
  completeYears : Nat
  positiveRemainderAfterLastAnniversary : Bool
  consecutivityCertified : Bool
  deriving DecidableEq, Repr

/-- Anos civis certificados, sem converter dois anos em um número fixo de dias. -/
def ConsecutiveDefaultDuration.exceedsTwoYears (duration : ConsecutiveDefaultDuration) : Prop :=
  duration.consecutivityCertified = true ∧
  (2 < duration.completeYears ∨
    (duration.completeYears = 2 ∧ duration.positiveRemainderAfterLastAnniversary = true))

def ConsecutiveDefaultDuration.atLeastTwoYears (duration : ConsecutiveDefaultDuration) : Prop :=
  duration.consecutivityCertified = true ∧ 2 ≤ duration.completeYears

instance (duration : ConsecutiveDefaultDuration) : Decidable duration.exceedsTwoYears := by
  unfold ConsecutiveDefaultDuration.exceedsTwoYears; infer_instance

instance (duration : ConsecutiveDefaultDuration) : Decidable duration.atLeastTwoYears := by
  unfold ConsecutiveDefaultDuration.atLeastTwoYears; infer_instance

inductive IntervenedPower where
  | legislative
  | executive
  | judiciary
  deriving DecidableEq, Repr

inductive SensitiveConstitutionalPrinciple where
  | republicanRepresentativeDemocraticRegime
  | humanRights
  | municipalAutonomy
  | directAndIndirectAdministrationAccountability
  | requiredStateTaxRevenueEducationAndHealthMinimums
  deriving DecidableEq, Repr

inductive StateFederalInterventionGround where
  | nationalIntegrity (qualifiedThreatCertified : Bool)
  | foreignInvasion (qualifiedInvasionCertified : Bool)
  | invasionByAnotherFederativeUnit (qualifiedInvasionCertified : Bool)
  | gravePublicOrderCompromise (qualifiedSituationCertified : Bool)
  | freeExerciseOfPower (power : IntervenedPower) (coercionOrPreventionCertified : Bool)
  | fundedDebtNonpayment (fundedDebtCertified : Bool) (duration : ConsecutiveDefaultDuration)
      (forceMajeureCertified : Bool)
  | constitutionalMunicipalTaxRevenueWithheldPastLegalDeadline (qualifiedDefaultCertified : Bool)
  | refusalToExecuteFederalLaw (qualifiedRefusalCertified : Bool)
  | disobedienceToJudicialOrderOrDecision (qualifiedDisobedienceCertified : Bool)
  | sensitivePrincipleViolation (principle : SensitiveConstitutionalPrinciple) (qualifiedViolationCertified : Bool)
  | unlistedReason
  deriving DecidableEq, Repr

def StateFederalInterventionGround.establishedUnderArt34 : StateFederalInterventionGround → Prop
  | .fundedDebtNonpayment funded duration forceMajeure =>
    funded = true ∧ duration.exceedsTwoYears ∧ forceMajeure = false
  | .nationalIntegrity certified | .foreignInvasion certified | .invasionByAnotherFederativeUnit certified
  | .gravePublicOrderCompromise certified | .freeExerciseOfPower _ certified
  | .constitutionalMunicipalTaxRevenueWithheldPastLegalDeadline certified
  | .refusalToExecuteFederalLaw certified | .disobedienceToJudicialOrderOrDecision certified
  | .sensitivePrincipleViolation _ certified => certified = true
  | .unlistedReason => False

instance (ground : StateFederalInterventionGround) : Decidable ground.establishedUnderArt34 := by
  cases ground <;> unfold StateFederalInterventionGround.establishedUnderArt34 <;> infer_instance

inductive TerritoryMunicipalInterventionGround where
  | fundedDebtNonpayment (fundedDebtCertified : Bool) (duration : ConsecutiveDefaultDuration)
      (forceMajeureCertified : Bool)
  | requiredAccountsNotRendered (qualifiedFailureCertified : Bool)
  | requiredMunicipalEducationOrHealthMinimumNotApplied (qualifiedFailureCertified : Bool)
  | applicableCourtReliefUnderArt35IV (qualifiedCourtReliefCertified : Bool)
  | unlistedReason
  deriving DecidableEq, Repr

def TerritoryMunicipalInterventionGround.establishedUnderArt35 : TerritoryMunicipalInterventionGround → Prop
  | .fundedDebtNonpayment funded duration forceMajeure =>
    funded = true ∧ duration.atLeastTwoYears ∧ forceMajeure = false
  | .requiredAccountsNotRendered certified | .requiredMunicipalEducationOrHealthMinimumNotApplied certified
  | .applicableCourtReliefUnderArt35IV certified => certified = true
  | .unlistedReason => False

instance (ground : TerritoryMunicipalInterventionGround) : Decidable ground.establishedUnderArt35 := by
  cases ground <;> unfold TerritoryMunicipalInterventionGround.establishedUnderArt35 <;> infer_instance

inductive FederalInterventionTarget where
  | state
  | federalDistrict
  | municipalityInFederalTerritory
  | municipalityInState
  deriving DecidableEq, Repr

inductive FederalInterventionGround where
  | stateOrDistrict (ground : StateFederalInterventionGround)
  | territoryMunicipality (ground : TerritoryMunicipalInterventionGround)
  deriving DecidableEq, Repr

def federalInterventionGroundEstablished (target : FederalInterventionTarget)
    (ground : FederalInterventionGround) : Prop :=
  match target, ground with
  | .state, .stateOrDistrict basis | .federalDistrict, .stateOrDistrict basis => basis.establishedUnderArt34
  | .municipalityInFederalTerritory, .territoryMunicipality basis => basis.establishedUnderArt35
  | _, _ => False

instance (target : FederalInterventionTarget) (ground : FederalInterventionGround) :
    Decidable (federalInterventionGroundEstablished target ground) := by
  unfold federalInterventionGroundEstablished
  cases target <;> cases ground <;> infer_instance

theorem federal_intervention_route_does_not_target_municipality_inside_state
    (ground : FederalInterventionGround) :
    ¬ federalInterventionGroundEstablished .municipalityInState ground := by
  cases ground <;> simp [federalInterventionGroundEstablished]

theorem exactly_two_years_insufficient_for_art34_debt_ground :
    ¬ (StateFederalInterventionGround.fundedDebtNonpayment true ⟨2, false, true⟩ false).establishedUnderArt34 := by decide

theorem exactly_two_years_sufficient_for_art35_debt_duration :
    (TerritoryMunicipalInterventionGround.fundedDebtNonpayment true ⟨2, false, true⟩ false).establishedUnderArt35 := by decide

theorem force_majeure_blocks_state_funded_debt_ground (funded : Bool) (duration : ConsecutiveDefaultDuration) :
    ¬ (StateFederalInterventionGround.fundedDebtNonpayment funded duration true).establishedUnderArt34 := by
  simp [StateFederalInterventionGround.establishedUnderArt34]

theorem force_majeure_blocks_territory_municipal_debt_ground
    (funded : Bool) (duration : ConsecutiveDefaultDuration) :
    ¬ (TerritoryMunicipalInterventionGround.fundedDebtNonpayment funded duration true).establishedUnderArt35 := by
  simp [TerritoryMunicipalInterventionGround.establishedUnderArt35]

theorem art34_debt_duration_implies_art35_duration (duration : ConsecutiveDefaultDuration)
    (h : duration.exceedsTwoYears) : duration.atLeastTwoYears := by
  rcases h with ⟨consecutive, longer⟩
  refine ⟨consecutive, ?_⟩
  rcases longer with years | ⟨years, _⟩ <;> omega

theorem nonconsecutive_default_cannot_supply_state_debt_ground (years : Nat) (remainder : Bool) :
    ¬ (StateFederalInterventionGround.fundedDebtNonpayment true ⟨years, remainder, false⟩ false).establishedUnderArt34 := by
  simp [StateFederalInterventionGround.establishedUnderArt34, ConsecutiveDefaultDuration.exceedsTwoYears]

end Leis.Constitution
