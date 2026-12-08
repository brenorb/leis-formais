import Std

/-!
Art. 37 XXI: recorte de via de contratação, qualificações técnicas/econômicas,
igualdade entre concorrentes comparáveis e referência à proposta contratada.
Classes de comparação, indispensabilidade e exceções legais são certificados;
não se implementam integralmente as leis 14.133/2021 e 13.303/2016.
-/
namespace Leis.Constitution

inductive PublicContractObject where
  | work
  | service
  | purchase
  | alienation
  deriving DecidableEq, Repr

inductive ProcurementQualificationKind where
  | technical
  | economic
  deriving DecidableEq, Repr

structure ProcurementQualificationRequirement where
  identity : Nat
  kind : ProcurementQualificationKind
  indispensableToGuaranteePerformanceCertified : Bool
  deriving DecidableEq, Repr

structure ProcurementCompetitor where
  identity : Nat
  legallyQualifiedComparisonClass : Nat
  requiredQualificationIds : List Nat
  deriving DecidableEq, Repr

structure PublicTenderAssessment where
  publicProcedureEstablishedCertified : Bool
  comparisonClassesAndDifferentiatedTreatmentLegallyQualifiedCertified : Bool
  otherEqualCompetitionConditionsMetCertified : Bool
  requirements : List ProcurementQualificationRequirement
  competitors : List ProcurementCompetitor
  deriving DecidableEq, Repr

def PublicTenderAssessment.wellScopedQualificationRequirements (tender : PublicTenderAssessment) : Prop :=
  (tender.requirements.map (·.identity)).Nodup ∧ (tender.competitors.map (·.identity)).Nodup ∧
  ∀ competitor ∈ tender.competitors, ∀ identity ∈ competitor.requiredQualificationIds,
    identity ∈ tender.requirements.map (·.identity)

def PublicTenderAssessment.comparableCompetitorsHaveEqualQualificationRules (tender : PublicTenderAssessment) : Prop :=
  ∀ first ∈ tender.competitors, ∀ second ∈ tender.competitors,
    first.legallyQualifiedComparisonClass = second.legallyQualifiedComparisonClass →
    ∀ requirement ∈ tender.requirements,
      (requirement.identity ∈ first.requiredQualificationIds ↔ requirement.identity ∈ second.requiredQualificationIds)

def PublicTenderAssessment.meetsArt37XXIRecut (tender : PublicTenderAssessment) : Prop :=
  tender.publicProcedureEstablishedCertified = true ∧
  tender.comparisonClassesAndDifferentiatedTreatmentLegallyQualifiedCertified = true ∧
  tender.otherEqualCompetitionConditionsMetCertified = true ∧
  tender.wellScopedQualificationRequirements ∧
  (∀ requirement ∈ tender.requirements, requirement.indispensableToGuaranteePerformanceCertified = true) ∧
  tender.comparableCompetitorsHaveEqualQualificationRules

instance (tender : PublicTenderAssessment) : Decidable tender.wellScopedQualificationRequirements := by
  unfold PublicTenderAssessment.wellScopedQualificationRequirements; infer_instance
instance (tender : PublicTenderAssessment) : Decidable tender.comparableCompetitorsHaveEqualQualificationRules := by
  unfold PublicTenderAssessment.comparableCompetitorsHaveEqualQualificationRules; infer_instance
instance (tender : PublicTenderAssessment) : Decidable tender.meetsArt37XXIRecut := by
  unfold PublicTenderAssessment.meetsArt37XXIRecut; infer_instance

theorem tender_cannot_include_dispensable_technical_or_economic_requirement
    (tender : PublicTenderAssessment) (requirement : ProcurementQualificationRequirement)
    (member : requirement ∈ tender.requirements)
    (dispensable : requirement.indispensableToGuaranteePerformanceCertified = false) :
    ¬ tender.meetsArt37XXIRecut := by
  intro h
  have indispensable := h.2.2.2.2.1 requirement member
  simp [dispensable] at indispensable

theorem equal_qualification_rule_transfers_to_comparable_competitor
    (tender : PublicTenderAssessment) (first second : ProcurementCompetitor)
    (firstMember : first ∈ tender.competitors) (secondMember : second ∈ tender.competitors)
    (comparable : first.legallyQualifiedComparisonClass = second.legallyQualifiedComparisonClass)
    (identity : Nat) (requiredForFirst : identity ∈ first.requiredQualificationIds)
    (h : tender.meetsArt37XXIRecut) : identity ∈ second.requiredQualificationIds := by
  have known := h.2.2.2.1.2.2 first firstMember identity requiredForFirst
  obtain ⟨requirement, member, sameId⟩ := List.mem_map.mp known
  have equalRules := h.2.2.2.2.2 first firstMember second secondMember comparable requirement member
  rw [sameId] at equalRules
  exact equalRules.mp requiredForFirst

theorem unlisted_qualification_cannot_be_imposed_on_tender_competitor
    (tender : PublicTenderAssessment) (competitor : ProcurementCompetitor) (identity : Nat)
    (member : competitor ∈ tender.competitors) (required : identity ∈ competitor.requiredQualificationIds)
    (h : tender.meetsArt37XXIRecut) : identity ∈ tender.requirements.map (·.identity) :=
  h.2.2.2.1.2.2 competitor member identity required

structure StatutoryTenderException where
  statutoryBasisIdentity : String
  legallyEffectiveExceptionSpecifiedByLegislationCertified : Bool
  concreteFactsWithinStatutoryExceptionCertified : Bool
  otherApplicableDirectContractingConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def StatutoryTenderException.qualifiedForArt37XXI (exception : StatutoryTenderException) : Prop :=
  exception.legallyEffectiveExceptionSpecifiedByLegislationCertified = true ∧
  exception.concreteFactsWithinStatutoryExceptionCertified = true ∧
  exception.otherApplicableDirectContractingConditionsMetCertified = true

instance (exception : StatutoryTenderException) : Decidable exception.qualifiedForArt37XXI := by
  unfold StatutoryTenderException.qualifiedForArt37XXI; infer_instance

structure SelectedProcurementProposal where
  identity : Nat
  competitorIdentity : Nat
  originAndSelectionUnderApplicableRulesCertified : Bool
  deriving DecidableEq, Repr

inductive PublicContractingRoute where
  | tender (assessment : PublicTenderAssessment) (selected : SelectedProcurementProposal)
  | direct (exception : StatutoryTenderException) (selected : SelectedProcurementProposal)
  deriving DecidableEq, Repr

def PublicContractingRoute.selectedProposal : PublicContractingRoute → SelectedProcurementProposal
  | .tender _ selected | .direct _ selected => selected

def PublicContractingRoute.meetsArt37XXIRoute (route : PublicContractingRoute) : Prop :=
  match route with
  | .tender assessment selected => assessment.meetsArt37XXIRecut ∧
      selected.competitorIdentity ∈ assessment.competitors.map (·.identity) ∧
      selected.originAndSelectionUnderApplicableRulesCertified = true
  | .direct exception selected => exception.qualifiedForArt37XXI ∧
      selected.originAndSelectionUnderApplicableRulesCertified = true

instance (route : PublicContractingRoute) : Decidable route.meetsArt37XXIRoute := by
  unfold PublicContractingRoute.meetsArt37XXIRoute; cases route <;> infer_instance

theorem direct_contracting_requires_concretely_qualified_legal_exception
    (exception : StatutoryTenderException) (selected : SelectedProcurementProposal)
    (outside : exception.concreteFactsWithinStatutoryExceptionCertified = false) :
    ¬ (PublicContractingRoute.direct exception selected).meetsArt37XXIRoute := by
  simp [PublicContractingRoute.meetsArt37XXIRoute, StatutoryTenderException.qualifiedForArt37XXI, outside]

theorem tender_cannot_award_to_unlisted_competitor (assessment : PublicTenderAssessment)
    (selected : SelectedProcurementProposal) (unlisted : selected.competitorIdentity ∉ assessment.competitors.map (·.identity)) :
    ¬ (PublicContractingRoute.tender assessment selected).meetsArt37XXIRoute := by
  intro h
  exact unlisted h.2.1

structure PublicContractConstitutionalAssessment where
  objectKind : PublicContractObject
  applicableConstitutionalContractingScopeCertified : Bool
  route : PublicContractingRoute
  contractReferenceProposalIdentity : Nat
  paymentObligationsExpresslyEstablishedCertified : Bool
  effectiveProposalConditionsMaintainedUnderLawCertified : Bool
  deriving DecidableEq, Repr

def PublicContractConstitutionalAssessment.meetsArt37XXIRecut
    (contract : PublicContractConstitutionalAssessment) : Prop :=
  contract.applicableConstitutionalContractingScopeCertified = true ∧ contract.route.meetsArt37XXIRoute ∧
  contract.contractReferenceProposalIdentity = contract.route.selectedProposal.identity ∧
  contract.paymentObligationsExpresslyEstablishedCertified = true ∧
  contract.effectiveProposalConditionsMaintainedUnderLawCertified = true

instance (contract : PublicContractConstitutionalAssessment) : Decidable contract.meetsArt37XXIRecut := by
  unfold PublicContractConstitutionalAssessment.meetsArt37XXIRecut; infer_instance

theorem procurement_contract_must_reference_selected_proposal
    (contract : PublicContractConstitutionalAssessment) (h : contract.meetsArt37XXIRecut) :
    contract.contractReferenceProposalIdentity = contract.route.selectedProposal.identity := h.2.2.1

theorem explicit_payment_clause_does_not_replace_effective_proposal_conditions
    (contract : PublicContractConstitutionalAssessment) :
    ¬ ({ contract with effectiveProposalConditionsMaintainedUnderLawCertified := false }).meetsArt37XXIRecut := by
  simp [PublicContractConstitutionalAssessment.meetsArt37XXIRecut]

end Leis.Constitution
