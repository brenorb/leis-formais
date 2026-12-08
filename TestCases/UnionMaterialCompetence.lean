import Leis

namespace Leis.Tests.UnionMaterialCompetence
open Constitution

def telecom : FederalServiceOperation :=
  ⟨.telecommunications, true, .authorization, false, true, true, false⟩
example : telecom.meetsSpecifiedArt21XIAndXIIConditions := by decide
example : ¬ ({ telecom with effectiveFederalOutorgaCertified := false } :
    FederalServiceOperation).meetsSpecifiedArt21XIAndXIIConditions := by decide
example : ¬ ({ telecom with mode := .privateContractWithoutFederalOutorga } :
    FederalServiceOperation).meetsSpecifiedArt21XIAndXIIConditions := by decide
example : ({ telecom with
    mode := .directUnionOperation
    directUnionOperatorCertified := true
    effectiveFederalOutorgaCertified := false } : FederalServiceOperation).meetsSpecifiedArt21XIAndXIIConditions := by decide
example : ¬ ({ telecom with service := .energeticWatercourseUse } :
    FederalServiceOperation).meetsSpecifiedArt21XIAndXIIConditions := by decide
example : ({ telecom with
    service := .energeticWatercourseUse
    applicableStateArticulationConditionsSatisfiedCertified := true } :
    FederalServiceOperation).meetsSpecifiedArt21XIAndXIIConditions := by decide
example : ¬ ({ telecom with constitutionalServiceAndGeographicScopeCertified := false } :
    FederalServiceOperation).meetsSpecifiedArt21XIAndXIIConditions := by decide

example : unionOrganizationAndMaintenanceWithinArt21XIII .publicDefenderOfTerritories ∧
    ¬ unionOrganizationAndMaintenanceWithinArt21XIII .publicDefenderOfFederalDistrict := by decide
example : indicativeClassificationMeetsArt21XVI true false := by decide
example : ¬ indicativeClassificationMeetsArt21XVI true true := by decide

def peacefulApprovedActivity : NuclearActivityConditions := ⟨true, true, true⟩
example : radioisotopePermissionEstablishedUnderArt21XXIIIbc peacefulApprovedActivity .medicalProduction true true := by decide
example : radioisotopePermissionEstablishedUnderArt21XXIIIbc peacefulApprovedActivity .agriculturalOrIndustrialUse true true := by decide
example : ¬ radioisotopePermissionEstablishedUnderArt21XXIIIbc peacefulApprovedActivity .agriculturalOrIndustrialProduction true true := by decide
example : ¬ radioisotopePermissionEstablishedUnderArt21XXIIIbc peacefulApprovedActivity .medicalProduction false true := by decide
example : ¬ radioisotopePermissionEstablishedUnderArt21XXIIIbc ⟨true, true, false⟩ .medicalUse true true := by decide
example : ¬ radioisotopePermissionEstablishedUnderArt21XXIIIbc ⟨true, false, true⟩ .medicalUse true true := by decide
example : (NuclearCivilLiabilityTreatment.mk true false false).meetsArt21XXIIId := by decide
example : ¬ (NuclearCivilLiabilityTreatment.mk true false true).meetsArt21XXIIId := by decide
example : ¬ (NuclearCivilLiabilityTreatment.mk true true true).meetsArt21XXIIId := by decide
example : personalDataAdministrationMeetsArt21XXVI true true true := by decide
example : ¬ personalDataAdministrationMeetsArt21XXVI true false true := by decide

end Leis.Tests.UnionMaterialCompetence
