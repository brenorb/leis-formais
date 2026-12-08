import Leis

namespace Leis.Tests.FederativeOrganization
open Constitution

example : (OfficialLanguagePolicy.mk true true).meetsArt13 := by decide
example : ownSymbolsAuthorizedByArt13Paragraph2 .municipality := by decide
example : ownSymbolsAuthorizedByArt13Paragraph2 .federalDistrict := by decide
example : federativeAutonomyGuaranteeMeetsArt18 (fun _ => true) := by decide
example : ¬ federativeAutonomyGuaranteeMeetsArt18 (fun entity => entity != .municipality) := by decide
example : capitalDesignationMeetsArt18Paragraph1 .brasilia := by decide
example : ¬ capitalDesignationMeetsArt18Paragraph1 .other := by decide
example : federalTerritoryStatusMeetsArt18Paragraph2 true false := by decide
example : ¬ federalTerritoryStatusMeetsArt18Paragraph2 true true := by decide
example : federalTerritoryChangeMeetsArt18Paragraph2 .transformationIntoState true := by decide
example : ¬ federalTerritoryChangeMeetsArt18Paragraph2 .reintegrationIntoOriginalState false := by decide
example : (StateReorganizationApproval.mk true true true).meetsArt18Paragraph3 := by decide
example : ¬ (StateReorganizationApproval.mk false true true).meetsArt18Paragraph3 := by decide
example : ¬ (StateReorganizationApproval.mk true false true).meetsArt18Paragraph3 := by decide
example : ¬ (StateReorganizationApproval.mk true true false).meetsArt18Paragraph3 := by decide

-- Marcos abstratos certificados, sem afirmar vigência de uma janela real.
def municipal : MunicipalReorganizationProcedure :=
  ⟨true, 100, 200, true, 150, true, 110, true, true, 120⟩
example : municipal.meetsSpecifiedArt18Paragraph4Conditions := by decide
example : ¬ ({ municipal with federalComplementaryLawPeriodEstablishedCertified := false } :
    MunicipalReorganizationProcedure).meetsSpecifiedArt18Paragraph4Conditions := by decide
example : ¬ ({ municipal with stateLawTime := 200 } :
    MunicipalReorganizationProcedure).meetsSpecifiedArt18Paragraph4Conditions := by decide
example : ¬ ({ municipal with studiesPublicationTime := 121 } :
    MunicipalReorganizationProcedure).meetsSpecifiedArt18Paragraph4Conditions := by decide
example : ¬ ({ municipal with plebisciteTime := 151 } :
    MunicipalReorganizationProcedure).meetsSpecifiedArt18Paragraph4Conditions := by decide
example : ¬ ({ municipal with allInvolvedMunicipalityPopulationsConsultedCertified := false } :
    MunicipalReorganizationProcedure).meetsSpecifiedArt18Paragraph4Conditions := by decide
example : ({ municipal with stateLawTime := 100, studiesPublicationTime := 80, plebisciteTime := 90 } :
    MunicipalReorganizationProcedure).meetsSpecifiedArt18Paragraph4Conditions := by decide

def publicServiceCollaboration : PublicAuthorityReligionConduct :=
  ⟨false, false, false, false, true, true, true⟩
example : publicServiceCollaboration.meetsArt19I .union := by decide
example : publicServiceCollaboration.meetsArt19I .municipality := by decide
example : ¬ ({ publicServiceCollaboration with establishesCultOrChurch := true } :
    PublicAuthorityReligionConduct).meetsArt19I .union := by decide
example : ¬ ({ publicServiceCollaboration with subsidizesReligiousWorshipAsSuchCertified := true } :
    PublicAuthorityReligionConduct).meetsArt19I .state := by decide
example : ¬ ({ publicServiceCollaboration with collaborationLegalFormCertified := false } :
    PublicAuthorityReligionConduct).meetsArt19I .federalDistrict := by decide
example : ¬ ({ publicServiceCollaboration with collaborationPublicInterestCertified := false } :
    PublicAuthorityReligionConduct).meetsArt19I .union := by decide
example : ¬ publicDocumentFaithTreatmentMeetsArt19II .state true true := by decide
example : publicDocumentFaithTreatmentMeetsArt19II .union true false := by decide
example : ¬ federativeEqualityTreatmentMeetsArt19III .union true false := by decide
example : ¬ federativeEqualityTreatmentMeetsArt19III .municipality false true := by decide

end Leis.Tests.FederativeOrganization
