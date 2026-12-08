import Leis.Constitution.InformationPrivacy

/-!
Art. 37 XVIII, XXII e §§ 1º, 3º, 8º, 16: recortes de governança,
publicidade, participação, metas e avaliação. Conteúdo, enquadramento e
condições legais são entradas certificadas, sem afirmar cumprimento empírico.
-/
namespace Leis.Constitution

inductive InstitutionalAdvertisingPurpose where
  | educational
  | informative
  | socialGuidance
  | other
  deriving DecidableEq, Repr

inductive AdvertisingIdentificationKind where
  | name
  | symbol
  | image
  deriving DecidableEq, Repr

structure InstitutionalAdvertisingElement where
  kind : AdvertisingIdentificationKind
  identity : String
  characterizesPersonalPromotionOfAuthorityOrServantCertified : Bool
  deriving DecidableEq, Repr

structure InstitutionalAdvertising where
  publicBodyAdvertisingScopeAndContentQualifiedCertified : Bool
  purposes : List InstitutionalAdvertisingPurpose
  identifyingElements : List InstitutionalAdvertisingElement
  otherApplicableConstitutionalConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def InstitutionalAdvertising.meetsArt37Paragraph1 (advertising : InstitutionalAdvertising) : Prop :=
  advertising.publicBodyAdvertisingScopeAndContentQualifiedCertified = true ∧
  advertising.purposes ≠ [] ∧ (∀ purpose ∈ advertising.purposes, purpose ≠ .other) ∧
  (∀ element ∈ advertising.identifyingElements,
    element.characterizesPersonalPromotionOfAuthorityOrServantCertified = false) ∧
  advertising.otherApplicableConstitutionalConditionsMetCertified = true

instance (advertising : InstitutionalAdvertising) : Decidable advertising.meetsArt37Paragraph1 := by
  unfold InstitutionalAdvertising.meetsArt37Paragraph1; infer_instance

theorem educational_purpose_does_not_excuse_personal_promotion
    (advertising : InstitutionalAdvertising) (element : InstitutionalAdvertisingElement)
    (member : element ∈ advertising.identifyingElements)
    (promotion : element.characterizesPersonalPromotionOfAuthorityOrServantCertified = true) :
    ¬ advertising.meetsArt37Paragraph1 := by
  intro h
  have forbidden := h.2.2.2.1 element member
  simp [promotion] at forbidden

structure PublicServiceUserFramework where
  participationFormsRegulatedUnderLawCertified : Bool
  serviceComplaintsRegulatedCertified : Bool
  userAssistanceServicesMaintainedCertified : Bool
  periodicExternalQualityAssessmentAssuredCertified : Bool
  periodicInternalQualityAssessmentAssuredCertified : Bool
  recordsAndGovernmentInformationAccessWithArt5GuardsRegulatedCertified : Bool
  negligentOrAbusiveExerciseRepresentationRegulatedCertified : Bool
  deriving DecidableEq, Repr

def PublicServiceUserFramework.meetsArt37Paragraph3 (framework : PublicServiceUserFramework) : Prop :=
  framework.participationFormsRegulatedUnderLawCertified = true ∧ framework.serviceComplaintsRegulatedCertified = true ∧
  framework.userAssistanceServicesMaintainedCertified = true ∧ framework.periodicExternalQualityAssessmentAssuredCertified = true ∧
  framework.periodicInternalQualityAssessmentAssuredCertified = true ∧
  framework.recordsAndGovernmentInformationAccessWithArt5GuardsRegulatedCertified = true ∧
  framework.negligentOrAbusiveExerciseRepresentationRegulatedCertified = true

instance (framework : PublicServiceUserFramework) : Decidable framework.meetsArt37Paragraph3 := by
  unfold PublicServiceUserFramework.meetsArt37Paragraph3; infer_instance

theorem internal_service_review_does_not_replace_external_assessment (framework : PublicServiceUserFramework) :
    ¬ ({ framework with periodicExternalQualityAssessmentAssuredCertified := false }).meetsArt37Paragraph3 := by
  simp [PublicServiceUserFramework.meetsArt37Paragraph3]

structure AdministrativeUserAccessResponse where
  userAdministrativeRecordsOrGovernmentActsScopeCertified : Bool
  request : PublicInformationRequest
  informationProvided : Bool
  providedAt : Nat
  deriving DecidableEq, Repr

def AdministrativeUserAccessResponse.meetsModeledArt37Paragraph3II (response : AdministrativeUserAccessResponse) : Prop :=
  (response.userAdministrativeRecordsOrGovernmentActsScopeCertified = true ∧
    response.request.disclosureDutyEstablishedUnderArt5XXXIII) →
      response.informationProvided = true ∧ response.request.responseWithinLegalClock response.providedAt

instance (response : AdministrativeUserAccessResponse) : Decidable response.meetsModeledArt37Paragraph3II := by
  unfold AdministrativeUserAccessResponse.meetsModeledArt37Paragraph3II; infer_instance

theorem qualified_user_access_requires_timely_response
    (response : AdministrativeUserAccessResponse)
    (scope : response.userAdministrativeRecordsOrGovernmentActsScopeCertified = true)
    (duty : response.request.disclosureDutyEstablishedUnderArt5XXXIII)
    (h : response.meetsModeledArt37Paragraph3II) :
    response.informationProvided = true ∧ response.request.responseWithinLegalClock response.providedAt := h ⟨scope, duty⟩

theorem user_participation_does_not_remove_constitutional_disclosure_guards
    (response : AdministrativeUserAccessResponse)
    (privacyGuardNotMet : response.request.otherConstitutionalDisclosureGuardsSatisfiedCertified = false) :
    ¬ response.request.disclosureDutyEstablishedUnderArt5XXXIII := by
  simp [PublicInformationRequest.disclosureDutyEstablishedUnderArt5XXXIII, privacyGuardNotMet]

structure ManagementAutonomyContract where
  coveredDirectOrIndirectAdministrationBodyOrEntityCertified : Bool
  agreementBetweenAdministratorsAndPublicPowerCertified : Bool
  fixedPerformanceTargets : List String
  targetsLegallyQualifiedCertified : Bool
  durationSetUnderApplicableLawCertified : Bool
  performanceControlsAndAssessmentCriteriaSetUnderLawCertified : Bool
  managementRightsObligationsAndResponsibilitySetUnderLawCertified : Bool
  personnelRemunerationTreatmentSetUnderLawCertified : Bool
  otherApplicableLegalConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def ManagementAutonomyContract.meetsArt37Paragraph8Recut (contract : ManagementAutonomyContract) : Prop :=
  contract.coveredDirectOrIndirectAdministrationBodyOrEntityCertified = true ∧
  contract.agreementBetweenAdministratorsAndPublicPowerCertified = true ∧ contract.fixedPerformanceTargets ≠ [] ∧
  contract.targetsLegallyQualifiedCertified = true ∧ contract.durationSetUnderApplicableLawCertified = true ∧
  contract.performanceControlsAndAssessmentCriteriaSetUnderLawCertified = true ∧
  contract.managementRightsObligationsAndResponsibilitySetUnderLawCertified = true ∧
  contract.personnelRemunerationTreatmentSetUnderLawCertified = true ∧
  contract.otherApplicableLegalConditionsMetCertified = true

instance (contract : ManagementAutonomyContract) : Decidable contract.meetsArt37Paragraph8Recut := by
  unfold ManagementAutonomyContract.meetsArt37Paragraph8Recut; infer_instance

theorem autonomy_contract_without_fixed_performance_targets_fails (contract : ManagementAutonomyContract) :
    ¬ ({ contract with fixedPerformanceTargets := [] }).meetsArt37Paragraph8Recut := by
  simp [ManagementAutonomyContract.meetsArt37Paragraph8Recut]

theorem performance_targets_do_not_replace_management_controls (contract : ManagementAutonomyContract) :
    ¬ ({ contract with performanceControlsAndAssessmentCriteriaSetUnderLawCertified := false }).meetsArt37Paragraph8Recut := by
  simp [ManagementAutonomyContract.meetsArt37Paragraph8Recut]

inductive PublicPolicyEvaluationMode where
  | individual
  | joint
  deriving DecidableEq, Repr

structure PublicPolicyEvaluation where
  policyAndParticipatingEvaluatorsLegallyQualifiedCertified : Bool
  mode : PublicPolicyEvaluationMode
  evaluatorIdentities : List Nat
  assessmentConductedUnderLawCertified : Bool
  assessmentObjectDisclosedUnderLawCertified : Bool
  resultsDisclosedUnderLawCertified : Bool
  constitutionalDisclosureSafeguardsMetCertified : Bool
  deriving DecidableEq, Repr

def PublicPolicyEvaluation.distinctEvaluatorsMeetMode (evaluation : PublicPolicyEvaluation) : Prop :=
  evaluation.evaluatorIdentities.Nodup ∧
  match evaluation.mode with
  | .individual => evaluation.evaluatorIdentities.length = 1
  | .joint => 2 ≤ evaluation.evaluatorIdentities.length

def PublicPolicyEvaluation.meetsArt37Paragraph16Recut (evaluation : PublicPolicyEvaluation) : Prop :=
  evaluation.policyAndParticipatingEvaluatorsLegallyQualifiedCertified = true ∧ evaluation.distinctEvaluatorsMeetMode ∧
  evaluation.assessmentConductedUnderLawCertified = true ∧ evaluation.assessmentObjectDisclosedUnderLawCertified = true ∧
  evaluation.resultsDisclosedUnderLawCertified = true ∧ evaluation.constitutionalDisclosureSafeguardsMetCertified = true

instance (evaluation : PublicPolicyEvaluation) : Decidable evaluation.distinctEvaluatorsMeetMode := by
  unfold PublicPolicyEvaluation.distinctEvaluatorsMeetMode; cases evaluation.mode <;> infer_instance
instance (evaluation : PublicPolicyEvaluation) : Decidable evaluation.meetsArt37Paragraph16Recut := by
  unfold PublicPolicyEvaluation.meetsArt37Paragraph16Recut; infer_instance

theorem repeating_same_evaluator_does_not_create_joint_evaluation
    (evaluation : PublicPolicyEvaluation) (identity : Nat) :
    ¬ ({ evaluation with mode := .joint, evaluatorIdentities := [identity, identity] }).meetsArt37Paragraph16Recut := by
  simp [PublicPolicyEvaluation.meetsArt37Paragraph16Recut, PublicPolicyEvaluation.distinctEvaluatorsMeetMode]

theorem completed_policy_assessment_does_not_replace_result_disclosure (evaluation : PublicPolicyEvaluation) :
    ¬ ({ evaluation with resultsDisclosedUnderLawCertified := false }).meetsArt37Paragraph16Recut := by
  simp [PublicPolicyEvaluation.meetsArt37Paragraph16Recut]

def taxAdministrationPrecedenceMeetsArt37XVIII
    (withinCompetenceAndJurisdictionCertified precedenceUnderLawApplicableCertified precedenceOverOtherAdministrativeSectorsAssured : Bool) : Prop :=
  (withinCompetenceAndJurisdictionCertified = true ∧ precedenceUnderLawApplicableCertified = true) →
    precedenceOverOtherAdministrativeSectorsAssured = true

instance (competent applicable assured : Bool) :
    Decidable (taxAdministrationPrecedenceMeetsArt37XVIII competent applicable assured) := by
  unfold taxAdministrationPrecedenceMeetsArt37XVIII; infer_instance

structure IntegratedTaxAdministration where
  exercisedBySpecificCareerServantsCertified : Bool
  priorityResourcesForActivitiesAssuredCertified : Bool
  integratedActionAssuredCertified : Bool
  registryAndTaxInformationSharingMechanismsAssuredCertified : Bool
  sharingUnderApplicableLawOrAgreementCertified : Bool
  constitutionalAndLegalSecrecySafeguardsMetCertified : Bool
  deriving DecidableEq, Repr

def IntegratedTaxAdministration.meetsArt37XXIIRecut (framework : IntegratedTaxAdministration) : Prop :=
  framework.exercisedBySpecificCareerServantsCertified = true ∧ framework.priorityResourcesForActivitiesAssuredCertified = true ∧
  framework.integratedActionAssuredCertified = true ∧ framework.registryAndTaxInformationSharingMechanismsAssuredCertified = true ∧
  framework.sharingUnderApplicableLawOrAgreementCertified = true ∧ framework.constitutionalAndLegalSecrecySafeguardsMetCertified = true

instance (framework : IntegratedTaxAdministration) : Decidable framework.meetsArt37XXIIRecut := by
  unfold IntegratedTaxAdministration.meetsArt37XXIIRecut; infer_instance

theorem integrated_tax_action_does_not_waive_sharing_legal_basis (framework : IntegratedTaxAdministration) :
    ¬ ({ framework with sharingUnderApplicableLawOrAgreementCertified := false }).meetsArt37XXIIRecut := by
  simp [IntegratedTaxAdministration.meetsArt37XXIIRecut]

end Leis.Constitution
