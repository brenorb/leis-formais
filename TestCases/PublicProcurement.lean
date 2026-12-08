import Leis

namespace Leis.Tests.PublicProcurement
open Constitution

def technical : ProcurementQualificationRequirement := ⟨1, .technical, true⟩
def economic : ProcurementQualificationRequirement := ⟨2, .economic, true⟩
def first : ProcurementCompetitor := ⟨10, 0, [1, 2]⟩
def second : ProcurementCompetitor := ⟨20, 0, [2, 1]⟩
def tender : PublicTenderAssessment := ⟨true, true, true, [technical, economic], [first, second]⟩
def proposal : SelectedProcurementProposal := ⟨100, 10, true⟩
def exception : StatutoryTenderException := ⟨"hipótese legal certificada", true, true, true⟩
def contract : PublicContractConstitutionalAssessment := ⟨.work, true, .tender tender proposal, 100, true, true⟩

example : tender.meetsArt37XXIRecut := by decide
example : tender.comparableCompetitorsHaveEqualQualificationRules := by decide
example : ({ tender with competitors := [first, { second with requiredQualificationIds := [1] }] }).wellScopedQualificationRequirements := by decide
example : ¬ ({ tender with competitors := [first, { second with requiredQualificationIds := [1] }] }).meetsArt37XXIRecut := by decide
example : ({ tender with competitors := [first,
    { second with legallyQualifiedComparisonClass := 1, requiredQualificationIds := [1] }] }).meetsArt37XXIRecut := by decide
example : ¬ ({ tender with
    comparisonClassesAndDifferentiatedTreatmentLegallyQualifiedCertified := false
    competitors := [first, { second with legallyQualifiedComparisonClass := 1, requiredQualificationIds := [1] }]
  }).meetsArt37XXIRecut := by decide
example : ¬ ({ tender with requirements := [technical, { economic with indispensableToGuaranteePerformanceCertified := false }] }).meetsArt37XXIRecut := by decide
example : ¬ ({ tender with competitors := [first, { second with requiredQualificationIds := [1, 2, 99] }] }).meetsArt37XXIRecut := by decide
example : ¬ ({ tender with competitors := [first, { second with identity := 10 }] }).meetsArt37XXIRecut := by decide
example : ¬ ({ tender with requirements := [technical, technical, economic] }).meetsArt37XXIRecut := by decide
example : ¬ ({ tender with publicProcedureEstablishedCertified := false }).meetsArt37XXIRecut := by decide
example : ¬ ({ tender with otherEqualCompetitionConditionsMetCertified := false }).meetsArt37XXIRecut := by decide
example : 2 ∈ second.requiredQualificationIds :=
  equal_qualification_rule_transfers_to_comparable_competitor tender first second
    (by decide) (by decide) rfl 2 (by decide) (by decide)

example : (PublicContractingRoute.tender tender proposal).meetsArt37XXIRoute := by decide
example : ¬ (PublicContractingRoute.tender tender { proposal with competitorIdentity := 99 }).meetsArt37XXIRoute := by decide
example : ¬ (PublicContractingRoute.tender { tender with competitors := [] } proposal).meetsArt37XXIRoute := by decide
example : ¬ (PublicContractingRoute.tender tender { proposal with originAndSelectionUnderApplicableRulesCertified := false }).meetsArt37XXIRoute := by decide
example : (PublicContractingRoute.direct exception proposal).meetsArt37XXIRoute := by decide
example : ¬ (PublicContractingRoute.direct { exception with legallyEffectiveExceptionSpecifiedByLegislationCertified := false } proposal).meetsArt37XXIRoute := by decide
example : ¬ (PublicContractingRoute.direct { exception with concreteFactsWithinStatutoryExceptionCertified := false } proposal).meetsArt37XXIRoute := by decide
example : ¬ (PublicContractingRoute.direct { exception with otherApplicableDirectContractingConditionsMetCertified := false } proposal).meetsArt37XXIRoute := by decide
example : ¬ (PublicContractingRoute.direct exception { proposal with originAndSelectionUnderApplicableRulesCertified := false }).meetsArt37XXIRoute := by decide

example : contract.meetsArt37XXIRecut := by decide
example : ({ contract with objectKind := .alienation }).meetsArt37XXIRecut := by decide
example : ({ contract with objectKind := .service }).meetsArt37XXIRecut := by decide
example : ({ contract with objectKind := .purchase, route := .direct exception proposal }).meetsArt37XXIRecut := by decide
example : ¬ ({ contract with contractReferenceProposalIdentity := 101 }).meetsArt37XXIRecut := by decide
example : ¬ ({ contract with paymentObligationsExpresslyEstablishedCertified := false }).meetsArt37XXIRecut := by decide
example : ¬ ({ contract with effectiveProposalConditionsMaintainedUnderLawCertified := false }).meetsArt37XXIRecut := by decide
example : ¬ ({ contract with applicableConstitutionalContractingScopeCertified := false }).meetsArt37XXIRecut := by decide

end Leis.Tests.PublicProcurement
