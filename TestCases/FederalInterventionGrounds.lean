import Leis

namespace Leis.Tests.FederalInterventionGrounds
open Constitution

def stateDebt (years : Nat) (remainder consecutive forceMajeure : Bool) : FederalInterventionGround :=
  .stateOrDistrict (.fundedDebtNonpayment true ⟨years, remainder, consecutive⟩ forceMajeure)
def territoryMunicipalDebt (years : Nat) (remainder consecutive forceMajeure : Bool) : FederalInterventionGround :=
  .territoryMunicipality (.fundedDebtNonpayment true ⟨years, remainder, consecutive⟩ forceMajeure)

example : ¬ federalInterventionGroundEstablished .state (stateDebt 2 false true false) := by decide
example : federalInterventionGroundEstablished .state (stateDebt 2 true true false) := by decide
example : federalInterventionGroundEstablished .federalDistrict (stateDebt 3 false true false) := by decide
example : ¬ federalInterventionGroundEstablished .state (stateDebt 3 false false false) := by decide
example : ¬ federalInterventionGroundEstablished .state (stateDebt 3 false true true) := by decide
example : federalInterventionGroundEstablished .municipalityInFederalTerritory
    (territoryMunicipalDebt 2 false true false) := by decide
example : ¬ federalInterventionGroundEstablished .municipalityInFederalTerritory
    (territoryMunicipalDebt 1 true true false) := by decide
example : ¬ federalInterventionGroundEstablished .municipalityInFederalTerritory
    (territoryMunicipalDebt 3 false true true) := by decide
example : ¬ federalInterventionGroundEstablished .municipalityInState
    (territoryMunicipalDebt 3 false true false) := by decide
example : ¬ federalInterventionGroundEstablished .state
    (territoryMunicipalDebt 3 false true false) := by decide

example : federalInterventionGroundEstablished .state
    (.stateOrDistrict (.freeExerciseOfPower .judiciary true)) := by decide
example : federalInterventionGroundEstablished .state
    (.stateOrDistrict (.sensitivePrincipleViolation .requiredStateTaxRevenueEducationAndHealthMinimums true)) := by decide
example : federalInterventionGroundEstablished .state
    (.stateOrDistrict (.constitutionalMunicipalTaxRevenueWithheldPastLegalDeadline true)) := by decide
example : federalInterventionGroundEstablished .municipalityInFederalTerritory
    (.territoryMunicipality (.requiredAccountsNotRendered true)) := by decide
example : ¬ federalInterventionGroundEstablished .state (.stateOrDistrict .unlistedReason) := by decide
example : ¬ federalInterventionGroundEstablished .federalDistrict
    (.stateOrDistrict (.gravePublicOrderCompromise false)) := by decide

end Leis.Tests.FederalInterventionGrounds
