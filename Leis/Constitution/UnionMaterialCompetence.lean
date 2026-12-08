import Leis.Constitution.FundamentalFreedoms

/-!
Art. 21 XI–XIII, XVI, XXIII e XXVI. Recortes de competências materiais.
Enquadramento do serviço/atividade, outorgas, cobertura parlamentar e condições
legais são certificados; não se presume competência pela propriedade de bem.
-/
namespace Leis.Constitution

inductive SpecifiedFederalService where
  | telecommunications
  | soundOrAudiovisualBroadcasting
  | electricalEnergyServicesAndInstallations
  | energeticWatercourseUse
  | airAerospaceNavigationAndAirportInfrastructure
  | crossBoundaryRailOrWaterwayTransport
  | interstateOrInternationalPassengerRoadTransport
  | maritimeRiverOrLakePorts
  deriving DecidableEq, Repr

inductive FederalServiceOperationMode where
  | directUnionOperation
  | authorization
  | concession
  | permission
  | privateContractWithoutFederalOutorga
  deriving DecidableEq, Repr

structure FederalServiceOperation where
  service : SpecifiedFederalService
  constitutionalServiceAndGeographicScopeCertified : Bool
  mode : FederalServiceOperationMode
  directUnionOperatorCertified : Bool
  effectiveFederalOutorgaCertified : Bool
  statutoryServiceAndModeConditionsSatisfiedCertified : Bool
  applicableStateArticulationConditionsSatisfiedCertified : Bool
  deriving DecidableEq, Repr

/-- XI–XII: modalidades constitucionais com enquadramento e condições legais.
    Não declara todas as modalidades disponíveis para qualquer serviço concreto. -/
def FederalServiceOperation.meetsSpecifiedArt21XIAndXIIConditions
    (operation : FederalServiceOperation) : Prop :=
  operation.constitutionalServiceAndGeographicScopeCertified = true ∧
  operation.statutoryServiceAndModeConditionsSatisfiedCertified = true ∧
  ((operation.service = .electricalEnergyServicesAndInstallations ∨
    operation.service = .energeticWatercourseUse) →
      operation.applicableStateArticulationConditionsSatisfiedCertified = true) ∧
  match operation.mode with
  | .directUnionOperation => operation.directUnionOperatorCertified = true
  | .authorization | .concession | .permission => operation.effectiveFederalOutorgaCertified = true
  | .privateContractWithoutFederalOutorga => False

instance (operation : FederalServiceOperation) :
    Decidable operation.meetsSpecifiedArt21XIAndXIIConditions := by
  unfold FederalServiceOperation.meetsSpecifiedArt21XIAndXIIConditions
  cases operation.mode <;> infer_instance

theorem indirect_federal_service_operation_requires_effective_outorga
    (operation : FederalServiceOperation)
    (indirectMode : operation.mode = .authorization ∨ operation.mode = .concession ∨ operation.mode = .permission)
    (h : operation.meetsSpecifiedArt21XIAndXIIConditions) : operation.effectiveFederalOutorgaCertified = true := by
  rcases indirectMode with authorization | concession | permission
  · simpa [authorization] using h.2.2.2
  · simpa [concession] using h.2.2.2
  · simpa [permission] using h.2.2.2

theorem private_contract_alone_not_a_federal_service_outorga
    (operation : FederalServiceOperation)
    (contractOnly : operation.mode = .privateContractWithoutFederalOutorga) :
    ¬ operation.meetsSpecifiedArt21XIAndXIIConditions := by
  intro h
  simpa [contractOnly] using h.2.2.2

theorem energy_operation_requires_applicable_state_articulation
    (operation : FederalServiceOperation) (energy : operation.service = .energeticWatercourseUse)
    (h : operation.meetsSpecifiedArt21XIAndXIIConditions) :
    operation.applicableStateArticulationConditionsSatisfiedCertified = true := h.2.2.1 (Or.inr energy)

inductive DistrictTerritoryInstitution where
  | judiciaryOfDistrictAndTerritories
  | publicProsecutionOfDistrictAndTerritories
  | publicDefenderOfTerritories
  | publicDefenderOfFederalDistrict
  deriving DecidableEq, Repr

/-- XIII, redação da EC 69/2012: a DPDF não é a Defensoria dos Territórios. -/
def unionOrganizationAndMaintenanceWithinArt21XIII (institution : DistrictTerritoryInstitution) : Prop :=
  institution ≠ .publicDefenderOfFederalDistrict

instance (institution : DistrictTerritoryInstitution) :
    Decidable (unionOrganizationAndMaintenanceWithinArt21XIII institution) := by
  unfold unionOrganizationAndMaintenanceWithinArt21XIII; infer_instance

theorem territory_defender_inclusion_does_not_include_DF_defender_in_XIII :
    unionOrganizationAndMaintenanceWithinArt21XIII .publicDefenderOfTerritories ∧
    ¬ unionOrganizationAndMaintenanceWithinArt21XIII .publicDefenderOfFederalDistrict := by decide

def indicativeClassificationMeetsArt21XVI
    (indicativePurposeCertified treatedAsPriorExpressionLicense : Bool) : Prop :=
  indicativePurposeCertified = true ∧ treatedAsPriorExpressionLicense = false

instance (indicative license : Bool) : Decidable (indicativeClassificationMeetsArt21XVI indicative license) := by
  unfold indicativeClassificationMeetsArt21XVI; infer_instance

theorem indicative_classification_compatible_with_expression_without_censorship :
    indicativeClassificationMeetsArt21XVI true false ∧
    expressiveActivityGuaranteeMeetsArt5IX .communication true false false := by decide

structure NuclearActivityConditions where
  nuclearActivityInNationalTerritoryScopeCertified : Bool
  peacefulPurposeCertified : Bool
  applicableCongressionalApprovalCoverageCertified : Bool
  deriving DecidableEq, Repr

/-- XXIII a: a cobertura parlamentar pode decorrer de autorização geral
    aplicável, sem inventar exigência de votação individual para cada uso médico. -/
def NuclearActivityConditions.meetsArt21XXIIIa (activity : NuclearActivityConditions) : Prop :=
  activity.nuclearActivityInNationalTerritoryScopeCertified = true ∧
  activity.peacefulPurposeCertified = true ∧ activity.applicableCongressionalApprovalCoverageCertified = true

instance (activity : NuclearActivityConditions) : Decidable activity.meetsArt21XXIIIa := by
  unfold NuclearActivityConditions.meetsArt21XXIIIa; infer_instance

inductive RadioisotopePermissionActivity where
  | agriculturalOrIndustrialCommercialization
  | agriculturalOrIndustrialUse
  | medicalProduction
  | medicalCommercialization
  | medicalUse
  | agriculturalOrIndustrialProduction
  | other
  deriving DecidableEq, Repr

/-- XXIII b/c após EC 118/2022. Resultado negativo exclui esta via específica,
    sem decidir todos os regimes nucleares ou autorizações por outros fundamentos. -/
def radioisotopeActivityWithinArt21XXIIIbcPermissionRoute
    (activity : RadioisotopePermissionActivity) : Prop :=
  activity ≠ .agriculturalOrIndustrialProduction ∧ activity ≠ .other

instance (activity : RadioisotopePermissionActivity) :
    Decidable (radioisotopeActivityWithinArt21XXIIIbcPermissionRoute activity) := by
  unfold radioisotopeActivityWithinArt21XXIIIbcPermissionRoute; infer_instance

def radioisotopePermissionEstablishedUnderArt21XXIIIbc
    (conditions : NuclearActivityConditions) (activity : RadioisotopePermissionActivity)
    (effectivePermissionCertified otherApplicableLegalConditionsSatisfiedCertified : Bool) : Prop :=
  conditions.meetsArt21XXIIIa ∧ radioisotopeActivityWithinArt21XXIIIbcPermissionRoute activity ∧
  effectivePermissionCertified = true ∧ otherApplicableLegalConditionsSatisfiedCertified = true

instance (conditions : NuclearActivityConditions) (activity : RadioisotopePermissionActivity)
    (permission otherConditions : Bool) :
    Decidable (radioisotopePermissionEstablishedUnderArt21XXIIIbc conditions activity permission otherConditions) := by
  unfold radioisotopePermissionEstablishedUnderArt21XXIIIbc; infer_instance

theorem nuclear_permission_cannot_replace_peaceful_purpose (scope approval : Bool)
    (activity : RadioisotopePermissionActivity) :
    ¬ radioisotopePermissionEstablishedUnderArt21XXIIIbc ⟨scope, false, approval⟩ activity true true := by
  simp [radioisotopePermissionEstablishedUnderArt21XXIIIbc, NuclearActivityConditions.meetsArt21XXIIIa]

theorem medical_production_included_without_general_industrial_production_permission :
    radioisotopeActivityWithinArt21XXIIIbcPermissionRoute .medicalProduction ∧
    ¬ radioisotopeActivityWithinArt21XXIIIbcPermissionRoute .agriculturalOrIndustrialProduction := by decide

structure NuclearCivilLiabilityTreatment where
  nuclearDamageAndApplicableCausalScopeCertified : Bool
  faultEstablished : Bool
  proofOfFaultDemandedAsLiabilityCondition : Bool
  deriving DecidableEq, Repr

def NuclearCivilLiabilityTreatment.meetsArt21XXIIId (treatment : NuclearCivilLiabilityTreatment) : Prop :=
  treatment.nuclearDamageAndApplicableCausalScopeCertified = true →
    treatment.proofOfFaultDemandedAsLiabilityCondition = false

instance (treatment : NuclearCivilLiabilityTreatment) : Decidable treatment.meetsArt21XXIIId := by
  unfold NuclearCivilLiabilityTreatment.meetsArt21XXIIId; infer_instance

theorem nuclear_fault_requirement_independent_of_whether_fault_was_established (scope demanded : Bool) :
    (NuclearCivilLiabilityTreatment.mk scope true demanded).meetsArt21XXIIId ↔
    (NuclearCivilLiabilityTreatment.mk scope false demanded).meetsArt21XXIIId := Iff.rfl

def personalDataAdministrationMeetsArt21XXVI
    (protectionAndTreatmentOrganized supervisionAssured applicableLegalConditionsSatisfiedCertified : Bool) : Prop :=
  protectionAndTreatmentOrganized = true ∧ supervisionAssured = true ∧
    applicableLegalConditionsSatisfiedCertified = true

instance (organized supervised conditions : Bool) :
    Decidable (personalDataAdministrationMeetsArt21XXVI organized supervised conditions) := by
  unfold personalDataAdministrationMeetsArt21XXVI; infer_instance

end Leis.Constitution
