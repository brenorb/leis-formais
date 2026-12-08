import Leis

namespace Leis.Tests.AdministrativeGovernance
open Constitution

def institutionalName : InstitutionalAdvertisingElement := ⟨.name, "identificação institucional qualificada", false⟩
def advertising : InstitutionalAdvertising := ⟨true, [.educational, .informative], [institutionalName], true⟩
example : advertising.meetsArt37Paragraph1 := by decide
example : ({ advertising with identifyingElements := [⟨.name, "nome sem promoção pessoal qualificada", false⟩] }).meetsArt37Paragraph1 := by decide
example : ¬ ({ advertising with identifyingElements := [⟨.name, "promoção pessoal", true⟩] }).meetsArt37Paragraph1 := by decide
example : ¬ ({ advertising with identifyingElements := [⟨.symbol, "slogan promocional", true⟩] }).meetsArt37Paragraph1 := by decide
example : ¬ ({ advertising with identifyingElements := [⟨.image, "imagem promocional", true⟩] }).meetsArt37Paragraph1 := by decide
example : ¬ ({ advertising with purposes := [] }).meetsArt37Paragraph1 := by decide
example : ¬ ({ advertising with purposes := [.educational, .other] }).meetsArt37Paragraph1 := by decide
example : ¬ ({ advertising with publicBodyAdvertisingScopeAndContentQualifiedCertified := false }).meetsArt37Paragraph1 := by decide

def userFramework : PublicServiceUserFramework := ⟨true, true, true, true, true, true, true⟩
example : userFramework.meetsArt37Paragraph3 := by decide
example : ¬ ({ userFramework with periodicExternalQualityAssessmentAssuredCertified := false }).meetsArt37Paragraph3 := by decide
example : ¬ ({ userFramework with periodicInternalQualityAssessmentAssuredCertified := false }).meetsArt37Paragraph3 := by decide
example : ¬ ({ userFramework with userAssistanceServicesMaintainedCertified := false }).meetsArt37Paragraph3 := by decide
example : ¬ ({ userFramework with negligentOrAbusiveExerciseRepresentationRegulatedCertified := false }).meetsArt37Paragraph3 := by decide
def request : PublicInformationRequest := ⟨true, .general, false, true, 10, 20, by decide⟩
def response : AdministrativeUserAccessResponse := ⟨true, request, true, 20⟩
example : response.meetsModeledArt37Paragraph3II := by decide
example : ¬ ({ response with informationProvided := false }).meetsModeledArt37Paragraph3II := by decide
example : ¬ ({ response with providedAt := 21 }).meetsModeledArt37Paragraph3II := by decide
example : ¬ ({ response with providedAt := 9 }).meetsModeledArt37Paragraph3II := by decide
example : ¬ ({ request with otherConstitutionalDisclosureGuardsSatisfiedCertified := false }).disclosureDutyEstablishedUnderArt5XXXIII := by decide
example : ¬ ({ request with secrecyIndispensableToSocietyAndStateSecurityCertified := true }).disclosureDutyEstablishedUnderArt5XXXIII := by decide

def management : ManagementAutonomyContract := ⟨true, true, ["meta de desempenho qualificada"], true, true, true, true, true, true⟩
example : management.meetsArt37Paragraph8Recut := by decide
example : ¬ ({ management with fixedPerformanceTargets := [] }).meetsArt37Paragraph8Recut := by decide
example : ¬ ({ management with agreementBetweenAdministratorsAndPublicPowerCertified := false }).meetsArt37Paragraph8Recut := by decide
example : ¬ ({ management with durationSetUnderApplicableLawCertified := false }).meetsArt37Paragraph8Recut := by decide
example : ¬ ({ management with performanceControlsAndAssessmentCriteriaSetUnderLawCertified := false }).meetsArt37Paragraph8Recut := by decide
example : ¬ ({ management with managementRightsObligationsAndResponsibilitySetUnderLawCertified := false }).meetsArt37Paragraph8Recut := by decide
example : ¬ ({ management with personnelRemunerationTreatmentSetUnderLawCertified := false }).meetsArt37Paragraph8Recut := by decide

def evaluation : PublicPolicyEvaluation := ⟨true, .individual, [1], true, true, true, true⟩
example : evaluation.meetsArt37Paragraph16Recut := by decide
example : ({ evaluation with mode := .joint, evaluatorIdentities := [1, 2] }).meetsArt37Paragraph16Recut := by decide
example : ¬ ({ evaluation with mode := .joint }).meetsArt37Paragraph16Recut := by decide
example : ¬ ({ evaluation with mode := .joint, evaluatorIdentities := [1, 1] }).meetsArt37Paragraph16Recut := by decide
example : ¬ ({ evaluation with evaluatorIdentities := [] }).meetsArt37Paragraph16Recut := by decide
example : ¬ ({ evaluation with evaluatorIdentities := [1, 2] }).meetsArt37Paragraph16Recut := by decide
example : ¬ ({ evaluation with assessmentObjectDisclosedUnderLawCertified := false }).meetsArt37Paragraph16Recut := by decide
example : ¬ ({ evaluation with resultsDisclosedUnderLawCertified := false }).meetsArt37Paragraph16Recut := by decide
example : ¬ ({ evaluation with constitutionalDisclosureSafeguardsMetCertified := false }).meetsArt37Paragraph16Recut := by decide

example : taxAdministrationPrecedenceMeetsArt37XVIII true true true := by decide
example : ¬ taxAdministrationPrecedenceMeetsArt37XVIII true true false := by decide
def taxFramework : IntegratedTaxAdministration := ⟨true, true, true, true, true, true⟩
example : taxFramework.meetsArt37XXIIRecut := by decide
example : ¬ ({ taxFramework with exercisedBySpecificCareerServantsCertified := false }).meetsArt37XXIIRecut := by decide
example : ¬ ({ taxFramework with priorityResourcesForActivitiesAssuredCertified := false }).meetsArt37XXIIRecut := by decide
example : ¬ ({ taxFramework with registryAndTaxInformationSharingMechanismsAssuredCertified := false }).meetsArt37XXIIRecut := by decide
example : ¬ ({ taxFramework with sharingUnderApplicableLawOrAgreementCertified := false }).meetsArt37XXIIRecut := by decide
example : ¬ ({ taxFramework with constitutionalAndLegalSecrecySafeguardsMetCertified := false }).meetsArt37XXIIRecut := by decide

end Leis.Tests.AdministrativeGovernance
