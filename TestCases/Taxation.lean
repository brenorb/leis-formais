import Leis

namespace Leis.Tests.Taxation

open Constitution

-- Art. 145 caput: catálogo dos quatro entes e das três espécies.
example : taxationEntities = [.union, .state, .federalDistrict, .municipality] := rfl
example : caputTaxKinds = [.tax, .fee, .improvementContribution] := rfl

def policeGrounds : FeeGrounds := ⟨.policePower, true, false, false, false, false, false, false⟩
def serviceGrounds : FeeGrounds :=
  ⟨.publicServiceUse, false, true, true, true, false, true, false⟩

-- Inciso II: as rotas do poder de polícia e do serviço público são alternativas.
example : policeGrounds.meetsArt145II := by decide
example : ¬ ({ policeGrounds with ground := .publicServiceUse }).meetsArt145II := by decide
example : serviceGrounds.meetsArt145II := by decide
example : ¬ ({ policeGrounds with policePowerExerciseCertified := false }).meetsArt145II := by
  decide

-- Utilização efetiva ou potencial; prestação ao contribuinte ou disponibilidade.
example : ({ serviceGrounds with effectiveUse := false, potentialUse := true }).meetsArt145II :=
  by decide
example : ¬ ({ serviceGrounds with effectiveUse := false, potentialUse := false }).meetsArt145II :=
  by decide
example : ({ serviceGrounds with
    providedToTaxpayer := false
    madeAvailableToTaxpayer := true }).meetsArt145II := by decide
example : ¬ ({ serviceGrounds with
    providedToTaxpayer := false
    madeAvailableToTaxpayer := false }).meetsArt145II := by decide

-- Serviço público precisa ser específico e divisível.
example : ¬ ({ serviceGrounds with serviceSpecific := false }).meetsArt145II := by decide
example : ¬ ({ serviceGrounds with serviceDivisible := false }).meetsArt145II := by decide
example : serviceGrounds.serviceSpecific = true ∧ serviceGrounds.serviceDivisible = true :=
  service_fee_requires_specific_divisible_service serviceGrounds (by decide) rfl

def municipalPoliceFee : CaputTaxInstitution := ⟨.municipality, .fee, policeGrounds, false⟩
def stateServiceFee : CaputTaxInstitution := ⟨.state, .fee, serviceGrounds, false⟩
def districtImprovement : CaputTaxInstitution :=
  ⟨.federalDistrict, .improvementContribution, policeGrounds, true⟩
def unionTax : CaputTaxInstitution := ⟨.union, .tax, policeGrounds, false⟩

example : municipalPoliceFee.meetsArt145Caput := by decide
example : stateServiceFee.meetsArt145Caput := by decide
example : districtImprovement.meetsArt145Caput := by decide
example : unionTax.meetsArt145Caput := by decide
example : municipalPoliceFee.feeGrounds.meetsArt145II :=
  caput_fee_requires_qualifying_grounds municipalPoliceFee (by decide) rfl
example : ¬ ({ municipalPoliceFee with
    feeGrounds := { policeGrounds with policePowerExerciseCertified := false } }).meetsArt145Caput :=
  by decide
example : ¬ ({ districtImprovement with
    improvementDerivesFromPublicWorkCertified := false }).meetsArt145Caput := by decide
example : ¬ ({ stateServiceFee with
    institutedKind := .improvementContribution }).meetsArt145Caput := by decide
example : ∃ institution : CaputTaxInstitution, institution.institutingEntity = .municipality ∧
    institution.institutedKind = .tax ∧ institution.meetsArt145Caput :=
  each_entity_may_institute_each_caput_kind .municipality .tax

-- Inciso III: contribuição de melhoria decorre de obra pública.
example : improvementContributionMeetsArt145III true := by decide
example : ¬ improvementContributionMeetsArt145III false := by decide

-- § 1º: caráter pessoal sempre que possível; graduação pela capacidade econômica.
example : taxDesignMeetsArt145Paragraph1 ⟨true, false, true⟩ := by decide
example : taxDesignMeetsArt145Paragraph1 ⟨false, true, true⟩ := by decide
example : ¬ taxDesignMeetsArt145Paragraph1 ⟨false, false, true⟩ := by decide
example : ¬ taxDesignMeetsArt145Paragraph1 ⟨true, false, false⟩ := by decide
example : ¬ taxDesignMeetsArt145Paragraph1 ⟨false, true, false⟩ := by decide
example : taxpayerIdentificationAllowedUnderArt145Paragraph1 true true := by decide
example : ¬ taxpayerIdentificationAllowedUnderArt145Paragraph1 false true := by decide
example : ¬ taxpayerIdentificationAllowedUnderArt145Paragraph1 true false := by decide

-- § 2º: taxa não pode ter base de cálculo própria de impostos.
example : feeBaseMeetsArt145Paragraph2 false := by decide
example : ¬ feeBaseMeetsArt145Paragraph2 true := by decide

-- § 3º: princípios que o Sistema Tributário Nacional deve observar.
example : taxationSystemObservesArt145Paragraph3 (fun _ => true) := by decide
example : ¬ taxationSystemObservesArt145Paragraph3
    (fun principle => principle != .taxJustice) := by decide

-- § 4º: buscar atenuar efeitos regressivos não afirma efeito alcançado.
example : (TaxLegislationAmendment.mk true true).meetsArt145Paragraph4 := by decide
example : (TaxLegislationAmendment.mk true false).meetsArt145Paragraph4 := by decide
example : ¬ (TaxLegislationAmendment.mk false true).meetsArt145Paragraph4 := by decide
example : ∃ amendment : TaxLegislationAmendment, amendment.meetsArt145Paragraph4 ∧
    amendment.regressionAttenuationAchieved = false :=
  regression_attenuation_commitment_does_not_assert_achievement

end Leis.Tests.Taxation
