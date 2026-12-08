import Leis

namespace Leis.Tests.FederalInterventionProcedure
open Constitution

def ordinary : FederalInterventionDecree where
  target := .state
  ground := .stateOrDistrict (.gravePublicOrderCompromise true)
  trigger := .presidentialInitiative
  issuingAuthority := .presidency
  amplitudeSpecified := true
  periodSpecified := true
  executionConditionsSpecified := true
  interventorAppointmentApplicableCertified := true
  interventorAppointed := true
  suspensionAloneSufficesForNormalityCertified := false
  limitedToSuspendingChallengedAct := false
  congressFunctioning := true
  submittedToCongressAfterIssue := some ⟨24⟩
  extraordinaryConvocationAfterIssue := none

example : ordinary.meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ ordinary with submittedToCongressAfterIssue := some ⟨25⟩ } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ ordinary with congressFunctioning := false } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ({ ordinary with
    congressFunctioning := false
    extraordinaryConvocationAfterIssue := some ⟨24⟩ } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ ordinary with
    congressFunctioning := false
    extraordinaryConvocationAfterIssue := some ⟨25⟩ } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ ordinary with issuingAuthority := .governor } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ ordinary with periodSpecified := false } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ({ ordinary with
    interventorAppointmentApplicableCertified := false
    interventorAppointed := false } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide

def judiciaryRestoration : FederalInterventionDecree := { ordinary with
  ground := .stateOrDistrict (.freeExerciseOfPower .judiciary true)
  trigger := .courtRequisition .supremeFederalCourt true }
example : judiciaryRestoration.meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ judiciaryRestoration with trigger := .courtRequisition .superiorCourtOfJustice true } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ judiciaryRestoration with submittedToCongressAfterIssue := none } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ powerRestorationTriggerMeetsArt36I .legislative (.coercedPowerSolicitation .executive true) := by decide

def limitedRefusalResponse : FederalInterventionDecree := { ordinary with
  ground := .stateOrDistrict (.refusalToExecuteFederalLaw true)
  trigger := .PGRRepresentationToSTF true true
  interventorAppointmentApplicableCertified := false
  interventorAppointed := false
  suspensionAloneSufficesForNormalityCertified := true
  limitedToSuspendingChallengedAct := true
  congressFunctioning := false
  submittedToCongressAfterIssue := none }

example : limitedRefusalResponse.meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ limitedRefusalResponse with trigger := .PGRRepresentationToSTF true false } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ¬ ({ limitedRefusalResponse with suspensionAloneSufficesForNormalityCertified := false } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
-- Submissão não sana medida ampla quando o recorte exige limitar-se à suspensão.
example : ¬ ({ limitedRefusalResponse with
    limitedToSuspendingChallengedAct := false
    congressFunctioning := true
    submittedToCongressAfterIssue := some ⟨24⟩ } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide
example : ({ limitedRefusalResponse with
    target := .municipalityInFederalTerritory
    ground := .territoryMunicipality (.applicableCourtReliefUnderArt35IV true)
    trigger := .applicableArt35IVCourtRelief true } :
    FederalInterventionDecree).meetsSpecifiedIssueAndSubmissionConditions := by decide

example : authorityReturnMeetsArt36Paragraph4 true true false true := by decide
example : ¬ authorityReturnMeetsArt36Paragraph4 true true false false := by decide
example : authorityReturnMeetsArt36Paragraph4 true true true false := by decide

end Leis.Tests.FederalInterventionProcedure
