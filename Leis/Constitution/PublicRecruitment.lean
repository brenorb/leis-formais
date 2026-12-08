import Leis.Constitution.FederativeOrganization
import Leis.Constitution.Foundations

/-!
Art. 37 caput, I–V, IX e § 2º. Qualificações de cargo, atribuições,
excepcionalidade e requisitos jurídicos são certificadas externamente.
Períodos civis não são convertidos em dias fixos. Não se nomeiam candidatos
nem se conclui validade integral de um provimento ou contrato.
-/
namespace Leis.Constitution

inductive PublicAdministrationPrinciple where
  | legality
  | impersonality
  | morality
  | publicity
  | efficiency
  deriving DecidableEq, Repr

def publicAdministrationPrinciples : List PublicAdministrationPrinciple :=
  [.legality, .impersonality, .morality, .publicity, .efficiency]

theorem public_administration_principle_catalogue_complete (principle : PublicAdministrationPrinciple) :
    principle ∈ publicAdministrationPrinciples := by cases principle <;> decide

inductive PublicAdministrationStructure where
  | direct
  | indirect
  deriving DecidableEq, Repr

def administrationPrinciplesMeetArt37Caput (_entity : FederativeEntityClass) (_power : UnionPower)
    (_structure : PublicAdministrationStructure) (complianceCertified : PublicAdministrationPrinciple → Bool) : Prop :=
  ∀ principle ∈ publicAdministrationPrinciples, complianceCertified principle = true

instance (entity : FederativeEntityClass) (power : UnionPower) (adminStructure : PublicAdministrationStructure)
    (compliance : PublicAdministrationPrinciple → Bool) :
    Decidable (administrationPrinciplesMeetArt37Caput entity power adminStructure compliance) := by
  unfold administrationPrinciplesMeetArt37Caput; infer_instance

theorem efficient_administration_still_requires_legality (entity : FederativeEntityClass)
    (power : UnionPower) (adminStructure : PublicAdministrationStructure)
    (compliance : PublicAdministrationPrinciple → Bool)
    (h : administrationPrinciplesMeetArt37Caput entity power adminStructure compliance) : compliance .legality = true :=
  h .legality (by decide)

inductive PublicAccessNationality where
  | brazilian
  | foreign
  deriving DecidableEq, Repr

def publicPositionAccessMeetsArt37I (nationality : PublicAccessNationality)
    (applicableConstitutionalAndLegalRequirementsMetCertified foreignAccessUnderLawCertified : Bool) : Prop :=
  applicableConstitutionalAndLegalRequirementsMetCertified = true ∧
  (nationality = .brazilian ∨ foreignAccessUnderLawCertified = true)

instance (nationality : PublicAccessNationality) (requirements foreignAccess : Bool) :
    Decidable (publicPositionAccessMeetsArt37I nationality requirements foreignAccess) := by
  unfold publicPositionAccessMeetsArt37I; infer_instance

inductive PublicCompetitionSelectionMode where
  | examinations
  | examinationsAndQualifications
  | qualificationsOnly
  | other
  deriving DecidableEq, Repr

/-- II: via ordinária de cargo/emprego, separada da exceção de comissão e do IX. -/
def ordinaryPublicInvestitureMeetsArt37II (mode : PublicCompetitionSelectionMode)
    (priorApprovalCertified legalFormNatureAndComplexityConditionsMetCertified : Bool) : Prop :=
  priorApprovalCertified = true ∧ legalFormNatureAndComplexityConditionsMetCertified = true ∧
  (mode = .examinations ∨ mode = .examinationsAndQualifications)

instance (mode : PublicCompetitionSelectionMode) (approved conditions : Bool) :
    Decidable (ordinaryPublicInvestitureMeetsArt37II mode approved conditions) := by
  unfold ordinaryPublicInvestitureMeetsArt37II; infer_instance

theorem titles_only_do_not_satisfy_ordinary_public_competition_route (approved conditions : Bool) :
    ¬ ordinaryPublicInvestitureMeetsArt37II .qualificationsOnly approved conditions := by
  simp [ordinaryPublicInvestitureMeetsArt37II]

structure CompetitionCivilTerm where
  completeCivilYears : Nat
  positiveRemainderAfterLastAnniversary : Bool
  civilTermClassificationCertified : Bool
  deriving DecidableEq, Repr

def CompetitionCivilTerm.withinArt37IIITwoYearLimit (term : CompetitionCivilTerm) : Prop :=
  term.civilTermClassificationCertified = true ∧
  (term.completeCivilYears < 2 ∨
    (term.completeCivilYears = 2 ∧ term.positiveRemainderAfterLastAnniversary = false))

instance (term : CompetitionCivilTerm) : Decidable term.withinArt37IIITwoYearLimit := by
  unfold CompetitionCivilTerm.withinArt37IIITwoYearLimit; infer_instance

structure CompetitionExtension where
  equalToOriginalCivilPeriodCertified : Bool
  otherApplicableExtensionConditionsMetCertified : Bool
  deriving DecidableEq, Repr

structure PublicCompetitionValidityPlan where
  originalTerm : CompetitionCivilTerm
  extensions : List CompetitionExtension
  deriving DecidableEq, Repr

/-- III: um concurso originalmente menor que dois anos não ganha, por isso,
    dois anos de prorrogação. Igualdade de períodos é certificada civilmente. -/
def PublicCompetitionValidityPlan.meetsArt37III (plan : PublicCompetitionValidityPlan) : Prop :=
  plan.originalTerm.withinArt37IIITwoYearLimit ∧ plan.extensions.length ≤ 1 ∧
  ∀ extension ∈ plan.extensions, extension.equalToOriginalCivilPeriodCertified = true ∧
    extension.otherApplicableExtensionConditionsMetCertified = true

instance (plan : PublicCompetitionValidityPlan) : Decidable plan.meetsArt37III := by
  unfold PublicCompetitionValidityPlan.meetsArt37III; infer_instance

theorem competition_extension_cannot_occur_twice (term : CompetitionCivilTerm)
    (first second : CompetitionExtension) : ¬ (PublicCompetitionValidityPlan.mk term [first, second]).meetsArt37III := by
  simp [PublicCompetitionValidityPlan.meetsArt37III]

theorem two_years_plus_positive_remainder_exceeds_competition_initial_limit :
    ¬ (CompetitionCivilTerm.mk 2 true true).withinArt37IIITwoYearLimit := by decide

theorem valid_competition_extension_requires_same_original_period
    (plan : PublicCompetitionValidityPlan) (extension : CompetitionExtension)
    (member : extension ∈ plan.extensions) (h : plan.meetsArt37III) :
    extension.equalToOriginalCivilPeriodCertified = true := (h.2.2 extension member).1

def priorCompetitionCallPriorityMeetsArt37IV
    (oldCandidateApprovedCertified sameCareerAndComparableAppointmentScopeCertified
      withinRelevantEditalPriorityWindowCertified priorCallPriorityAssured : Bool) : Prop :=
  (oldCandidateApprovedCertified = true ∧ sameCareerAndComparableAppointmentScopeCertified = true ∧
    withinRelevantEditalPriorityWindowCertified = true) → priorCallPriorityAssured = true

instance (approved comparable window priority : Bool) :
    Decidable (priorCompetitionCallPriorityMeetsArt37IV approved comparable window priority) := by
  unfold priorCompetitionCallPriorityMeetsArt37IV; infer_instance

inductive CommissionOrConfidenceDuty where
  | direction
  | management
  | advising
  | other
  deriving DecidableEq, Repr

def confidenceFunctionMeetsArt37V (duty : CommissionOrConfidenceDuty)
    (effectivePositionHolderCertified applicableLegalConditionsMetCertified : Bool) : Prop :=
  duty ≠ .other ∧ effectivePositionHolderCertified = true ∧ applicableLegalConditionsMetCertified = true

def commissionedAppointmentMeetsArt37IIAndV (duty : CommissionOrConfidenceDuty)
    (freeAppointmentAndDismissalDeclaredInLawCertified careerReservationsAndMinimumsUnderLawMetCertified : Bool) : Prop :=
  duty ≠ .other ∧ freeAppointmentAndDismissalDeclaredInLawCertified = true ∧
    careerReservationsAndMinimumsUnderLawMetCertified = true

instance (duty : CommissionOrConfidenceDuty) (effective conditions : Bool) :
    Decidable (confidenceFunctionMeetsArt37V duty effective conditions) := by
  unfold confidenceFunctionMeetsArt37V; infer_instance

instance (duty : CommissionOrConfidenceDuty) (freeAppointment reservations : Bool) :
    Decidable (commissionedAppointmentMeetsArt37IIAndV duty freeAppointment reservations) := by
  unfold commissionedAppointmentMeetsArt37IIAndV; infer_instance

theorem confidence_function_cannot_be_filled_without_effective_position
    (duty : CommissionOrConfidenceDuty) (conditions : Bool) :
    ¬ confidenceFunctionMeetsArt37V duty false conditions := by
  simp [confidenceFunctionMeetsArt37V]

theorem free_appointment_label_does_not_allow_routine_operational_commission_job :
    ¬ commissionedAppointmentMeetsArt37IIAndV .other true true := by decide

structure TemporaryPublicContract where
  caseDefinedByLawCertified : Bool
  fixedTermEstablishedCertified : Bool
  temporaryNeedLegallyQualifiedCertified : Bool
  exceptionalPublicInterestCertified : Bool
  deriving DecidableEq, Repr

def TemporaryPublicContract.meetsArt37IX (contract : TemporaryPublicContract) : Prop :=
  contract.caseDefinedByLawCertified = true ∧ contract.fixedTermEstablishedCertified = true ∧
  contract.temporaryNeedLegallyQualifiedCertified = true ∧ contract.exceptionalPublicInterestCertified = true

instance (contract : TemporaryPublicContract) : Decidable contract.meetsArt37IX := by
  unfold TemporaryPublicContract.meetsArt37IX; infer_instance

theorem short_contract_term_does_not_substitute_temporary_need :
    ¬ (TemporaryPublicContract.mk true true false true).meetsArt37IX := by decide

def recruitmentViolationResponseMeetsArt37Paragraph2
    (qualifiedViolationOfIIOrIIICertified actNullityRecognized responsibleAuthoritySanctionTreatmentUnderLawCertified : Bool) : Prop :=
  qualifiedViolationOfIIOrIIICertified = true →
    actNullityRecognized = true ∧ responsibleAuthoritySanctionTreatmentUnderLawCertified = true

instance (violation nullity sanctions : Bool) :
    Decidable (recruitmentViolationResponseMeetsArt37Paragraph2 violation nullity sanctions) := by
  unfold recruitmentViolationResponseMeetsArt37Paragraph2; infer_instance

end Leis.Constitution
