import Leis.Constitution.CustodyGuarantees

/-!
Art. 5º XXXVIII e XLI–XLVI. Classificações de crimes e fatos jurídicos são
certificadas; as restrições abaixo não constituem juízo de culpa nem substituem
os elementos do tipo, a legalidade anterior e as garantias processuais.
-/
namespace Leis.Constitution

structure JuryInstitutionGuarantees where
  organizedUnderLawCertified : Bool
  plenitudeOfDefenseAssured : Bool
  ballotSecrecyAssured : Bool
  verdictSovereigntyRespectedCertified : Bool
  intentionalCrimesAgainstLifeJurisdictionRespectedCertified : Bool
  deriving DecidableEq, Repr

/-- XXXVIII: soberania não é definida como inexistência de recursos.
    Competência material e exceções constitucionais são avaliadas externamente. -/
def JuryInstitutionGuarantees.meetsArt5XXXVIII (jury : JuryInstitutionGuarantees) : Prop :=
  jury.organizedUnderLawCertified = true ∧ jury.plenitudeOfDefenseAssured = true ∧
  jury.ballotSecrecyAssured = true ∧ jury.verdictSovereigntyRespectedCertified = true ∧
  jury.intentionalCrimesAgainstLifeJurisdictionRespectedCertified = true

instance (jury : JuryInstitutionGuarantees) : Decidable jury.meetsArt5XXXVIII := by
  unfold JuryInstitutionGuarantees.meetsArt5XXXVIII; infer_instance

theorem jury_sovereignty_does_not_replace_ballot_secrecy
    (law defense jurisdiction : Bool) :
    ¬ (JuryInstitutionGuarantees.mk law defense false true jurisdiction).meetsArt5XXXVIII := by
  simp [JuryInstitutionGuarantees.meetsArt5XXXVIII]

/-- XLI: dever de previsão punitiva. A existência deste dever não cria, sozinha,
    um tipo penal para condenar alguém sem lei anterior. -/
def discriminationLegislativeTreatmentMeetsArt5XLI
    (discriminationAgainstFundamentalRightsCertified legalPunishmentProvided : Bool) : Prop :=
  discriminationAgainstFundamentalRightsCertified = true → legalPunishmentProvided = true

instance (discrimination punishment : Bool) :
    Decidable (discriminationLegislativeTreatmentMeetsArt5XLI discrimination punishment) := by
  unfold discriminationLegislativeTreatmentMeetsArt5XLI; infer_instance

theorem discrimination_punishment_duty_does_not_supply_prior_crime_definition :
    discriminationLegislativeTreatmentMeetsArt5XLI true true ∧
    ¬ criminalLegalityMeetsArt5XXXIX 10 11 10 := by decide

inductive SpecialConstitutionalCrimeClass where
  | racism
  | torture
  | drugTrafficking
  | terrorism
  | heinousUnderLaw
  | armedGroupAgainstConstitutionAndDemocraticState
  deriving DecidableEq, Repr

structure ExpressCrimeRestrictions where
  noBail : Bool
  noPrescription : Bool
  noGraceOrAmnesty : Bool
  reclusionRequired : Bool
  deriving DecidableEq, Repr

/-- Apenas restrições expressas nos XLII–XLIV. Um campo falso não é autorização
    para benefício: outras fontes legais podem impor restrições adicionais. -/
def SpecialConstitutionalCrimeClass.expressRestrictions :
    SpecialConstitutionalCrimeClass → ExpressCrimeRestrictions
  | .racism => ⟨true, true, false, true⟩
  | .armedGroupAgainstConstitutionAndDemocraticState => ⟨true, true, false, false⟩
  | .torture | .drugTrafficking | .terrorism | .heinousUnderLaw => ⟨true, false, true, false⟩

structure SpecialCrimeTreatment where
  bailGranted : Bool
  prescriptionApplied : Bool
  graceGranted : Bool
  amnestyGranted : Bool
  legalReclusionPenaltyProvided : Bool
  deriving DecidableEq, Repr

def SpecialCrimeTreatment.meetsExpressRestrictions
    (treatment : SpecialCrimeTreatment) (restrictions : ExpressCrimeRestrictions) : Prop :=
  (restrictions.noBail = true → treatment.bailGranted = false) ∧
  (restrictions.noPrescription = true → treatment.prescriptionApplied = false) ∧
  (restrictions.noGraceOrAmnesty = true →
    treatment.graceGranted = false ∧ treatment.amnestyGranted = false) ∧
  (restrictions.reclusionRequired = true → treatment.legalReclusionPenaltyProvided = true)

/-- Uma conduta pode integrar mais de uma categoria. Todas as categorias
    certificadas são verificadas, sem tratá-las como mutuamente exclusivas. -/
def specialCrimeTreatmentMeetsArt5XLIIToXLIV
    (classes : List SpecialConstitutionalCrimeClass) (treatment : SpecialCrimeTreatment) : Prop :=
  ∀ crimeClass ∈ classes, treatment.meetsExpressRestrictions crimeClass.expressRestrictions

instance (treatment : SpecialCrimeTreatment) (restrictions : ExpressCrimeRestrictions) :
    Decidable (treatment.meetsExpressRestrictions restrictions) := by
  unfold SpecialCrimeTreatment.meetsExpressRestrictions; infer_instance

instance (classes : List SpecialConstitutionalCrimeClass) (treatment : SpecialCrimeTreatment) :
    Decidable (specialCrimeTreatmentMeetsArt5XLIIToXLIV classes treatment) := by
  unfold specialCrimeTreatmentMeetsArt5XLIIToXLIV; infer_instance

theorem every_special_crime_class_has_express_bail_bar (crimeClass : SpecialConstitutionalCrimeClass) :
    crimeClass.expressRestrictions.noBail = true := by cases crimeClass <;> rfl

theorem listed_special_crime_cannot_receive_bail (classes : List SpecialConstitutionalCrimeClass)
    (treatment : SpecialCrimeTreatment) (crimeClass : SpecialConstitutionalCrimeClass)
    (listed : crimeClass ∈ classes) (h : specialCrimeTreatmentMeetsArt5XLIIToXLIV classes treatment) :
    treatment.bailGranted = false :=
  (h crimeClass listed).1 (every_special_crime_class_has_express_bail_bar crimeClass)

theorem racism_class_requires_no_prescription (classes : List SpecialConstitutionalCrimeClass)
    (treatment : SpecialCrimeTreatment) (listed : .racism ∈ classes)
    (h : specialCrimeTreatmentMeetsArt5XLIIToXLIV classes treatment) :
    treatment.prescriptionApplied = false := (h .racism listed).2.1 rfl

theorem overlapping_crime_classes_accumulate_restrictions
    (first second : List SpecialConstitutionalCrimeClass) (treatment : SpecialCrimeTreatment) :
    specialCrimeTreatmentMeetsArt5XLIIToXLIV (first ++ second) treatment ↔
    specialCrimeTreatmentMeetsArt5XLIIToXLIV first treatment ∧
      specialCrimeTreatmentMeetsArt5XLIIToXLIV second treatment := by
  simp [specialCrimeTreatmentMeetsArt5XLIIToXLIV, or_imp, forall_and]

/-- A ausência de fiança é compatível com liberdade provisória sem fiança,
    desde que as condições legais desta estejam certificadas separadamente. -/
theorem constitutional_bail_bar_compatible_with_qualified_provisional_freedom :
    specialCrimeTreatmentMeetsArt5XLIIToXLIV [.drugTrafficking]
      ⟨false, false, false, false, true⟩ ∧
    provisionalFreedomTreatmentMeetsArt5LXVI true false false := by decide

structure SeriousCrimeResponsibilityRole where
  orderedCrimeCertified : Bool
  executedCrimeCertified : Bool
  omittedPreventionCertified : Bool
  couldHavePreventedCertified : Bool
  deriving DecidableEq, Repr

/-- XLIII: âmbito dos papéis mencionados. Não dispensa dolo, nexo, demais
    elementos legais e processo para estabelecer responsabilidade penal. -/
def SeriousCrimeResponsibilityRole.withinArt5XLIIIRoleScope
    (role : SeriousCrimeResponsibilityRole) : Prop :=
  role.orderedCrimeCertified = true ∨ role.executedCrimeCertified = true ∨
  (role.omittedPreventionCertified = true ∧ role.couldHavePreventedCertified = true)

instance (role : SeriousCrimeResponsibilityRole) : Decidable role.withinArt5XLIIIRoleScope := by
  unfold SeriousCrimeResponsibilityRole.withinArt5XLIIIRoleScope; infer_instance

theorem omission_role_requires_ability_to_prevent (omitted couldPrevent : Bool) :
    (SeriousCrimeResponsibilityRole.mk false false omitted couldPrevent).withinArt5XLIIIRoleScope ↔
    omitted = true ∧ couldPrevent = true := by
  simp [SeriousCrimeResponsibilityRole.withinArt5XLIIIRoleScope]

/-- XLV: identificadores certificados de pessoas. Reparação e perdimento
    sucessórios não são modelados como transmissão da pena pessoal. -/
def personalPenaltyApplicationMeetsArt5XLV (convictedPerson recipient : Nat) : Prop :=
  recipient = convictedPerson

instance (convicted recipient : Nat) : Decidable (personalPenaltyApplicationMeetsArt5XLV convicted recipient) := by
  unfold personalPenaltyApplicationMeetsArt5XLV; infer_instance

theorem personal_penalty_cannot_pass_to_distinct_successor (convicted successor : Nat)
    (distinct : successor ≠ convicted) : ¬ personalPenaltyApplicationMeetsArt5XLV convicted successor := distinct

structure SuccessorEnforcementBudget where
  transferredPropertyValue : Nat
  executedDamageReparation : Nat
  executedAssetForfeiture : Nat
  reparationExtensionUnderLawCertified : Bool
  forfeitureExtensionUnderLawCertified : Bool
  deriving DecidableEq, Repr

/-- XLV: valores na mesma unidade e no mesmo patrimônio sucessório certificado.
    O orçamento agregado impede reutilizar todo o patrimônio em cada execução.
    Não transfere multa penal ou outras penas pessoais. -/
def SuccessorEnforcementBudget.meetsArt5XLV (budget : SuccessorEnforcementBudget) : Prop :=
  (0 < budget.executedDamageReparation → budget.reparationExtensionUnderLawCertified = true) ∧
  (0 < budget.executedAssetForfeiture → budget.forfeitureExtensionUnderLawCertified = true) ∧
  budget.executedDamageReparation + budget.executedAssetForfeiture ≤ budget.transferredPropertyValue

instance (budget : SuccessorEnforcementBudget) : Decidable budget.meetsArt5XLV := by
  unfold SuccessorEnforcementBudget.meetsArt5XLV; infer_instance

theorem successor_without_transferred_property_has_no_positive_execution
    (budget : SuccessorEnforcementBudget) (h : budget.meetsArt5XLV)
    (noneTransferred : budget.transferredPropertyValue = 0) :
    budget.executedDamageReparation = 0 ∧ budget.executedAssetForfeiture = 0 := by
  have bound := h.2.2
  omega

theorem successor_budget_cannot_be_reused_for_each_execution (property damages forfeiture : Nat)
    (overflow : property < damages + forfeiture) (damageLegal forfeitureLegal : Bool) :
    ¬ (SuccessorEnforcementBudget.mk property damages forfeiture damageLegal forfeitureLegal).meetsArt5XLV := by
  intro h
  have bound := h.2.2
  change damages + forfeiture ≤ property at bound
  omega

theorem positive_successor_reparation_requires_legal_extension
    (budget : SuccessorEnforcementBudget) (h : budget.meetsArt5XLV)
    (positive : 0 < budget.executedDamageReparation) :
    budget.reparationExtensionUnderLawCertified = true := h.1 positive

/-- XLVI: dever de individualização sob disciplina legal. Os critérios concretos
    e o cálculo da pena não são reduzidos a estes certificados. -/
def penaltyIndividualizationMeetsArt5XLVI
    (lawRegulatesIndividualizationCertified individualAssessmentCertified : Bool) : Prop :=
  lawRegulatesIndividualizationCertified = true ∧ individualAssessmentCertified = true

instance (law assessment : Bool) : Decidable (penaltyIndividualizationMeetsArt5XLVI law assessment) := by
  unfold penaltyIndividualizationMeetsArt5XLVI; infer_instance

theorem general_penalty_law_does_not_replace_individual_assessment :
    ¬ penaltyIndividualizationMeetsArt5XLVI true false := by decide

end Leis.Constitution
