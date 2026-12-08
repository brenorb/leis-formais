import Leis.Constitution.FederalInterventionGrounds
import Leis.Constitution.Sanction

/-!
Art. 36 e art. 84 X: recorte federal de provocação, decreto e submissão.
Identidade/competência das autoridades, efetividade do pedido, suficiência
de medidas e impedimentos legais são certificados. O resultado não valida
integralmente uma intervenção concreta nem executa medida em qualquer ente.
-/
namespace Leis.Constitution

inductive InterventionRequisitionCourt where
  | supremeFederalCourt
  | superiorCourtOfJustice
  | superiorElectoralCourt
  | other
  deriving DecidableEq, Repr

inductive ConstitutionalInterventionTrigger where
  | presidentialInitiative
  | coercedPowerSolicitation (requestingPower : IntervenedPower) (qualifiedEffectiveRequestCertified : Bool)
  | courtRequisition (court : InterventionRequisitionCourt) (competentEffectiveRequisitionCertified : Bool)
  | PGRRepresentationToSTF (filedByPGRCertified upheldBySTFCertified : Bool)
  | applicableArt35IVCourtRelief (effectiveReliefCertified : Bool)
  deriving DecidableEq, Repr

def powerRestorationTriggerMeetsArt36I (power : IntervenedPower)
    (trigger : ConstitutionalInterventionTrigger) : Prop :=
  match trigger with
  | .coercedPowerSolicitation requester qualified =>
    requester = power ∧ power ≠ .judiciary ∧ qualified = true
  | .courtRequisition court qualified =>
    power = .judiciary ∧ court = .supremeFederalCourt ∧ qualified = true
  | _ => False

def judicialExecutionTriggerMeetsArt36II (trigger : ConstitutionalInterventionTrigger) : Prop :=
  match trigger with
  | .courtRequisition court qualified => court ≠ .other ∧ qualified = true
  | _ => False

def PGRRepresentationTriggerMeetsArt36III (trigger : ConstitutionalInterventionTrigger) : Prop :=
  match trigger with
  | .PGRRepresentationToSTF pgr upheld => pgr = true ∧ upheld = true
  | _ => False

instance (power : IntervenedPower) (trigger : ConstitutionalInterventionTrigger) :
    Decidable (powerRestorationTriggerMeetsArt36I power trigger) := by
  unfold powerRestorationTriggerMeetsArt36I
  cases trigger <;> infer_instance

instance (trigger : ConstitutionalInterventionTrigger) :
    Decidable (judicialExecutionTriggerMeetsArt36II trigger) := by
  unfold judicialExecutionTriggerMeetsArt36II
  cases trigger <;> infer_instance

instance (trigger : ConstitutionalInterventionTrigger) :
    Decidable (PGRRepresentationTriggerMeetsArt36III trigger) := by
  unfold PGRRepresentationTriggerMeetsArt36III
  cases trigger <;> infer_instance

def FederalInterventionGround.priorTriggerEstablished
    (ground : FederalInterventionGround) (trigger : ConstitutionalInterventionTrigger) : Prop :=
  match ground with
  | .stateOrDistrict (.freeExerciseOfPower power _) => powerRestorationTriggerMeetsArt36I power trigger
  | .stateOrDistrict (.disobedienceToJudicialOrderOrDecision _) => judicialExecutionTriggerMeetsArt36II trigger
  | .stateOrDistrict (.refusalToExecuteFederalLaw _)
  | .stateOrDistrict (.sensitivePrincipleViolation _ _) => PGRRepresentationTriggerMeetsArt36III trigger
  | .territoryMunicipality (.applicableCourtReliefUnderArt35IV _) =>
    match trigger with
    | .applicableArt35IVCourtRelief qualified => qualified = true
    | _ => False
  | _ => trigger = .presidentialInitiative

instance (ground : FederalInterventionGround) (trigger : ConstitutionalInterventionTrigger) :
    Decidable (ground.priorTriggerEstablished trigger) := by
  unfold FederalInterventionGround.priorTriggerEstablished
  cases ground with
  | stateOrDistrict basis => cases basis <;> infer_instance
  | territoryMunicipality basis => cases basis <;> cases trigger <;> infer_instance

def FederalInterventionGround.withinArt36Paragraph3SuspensionAlternative : FederalInterventionGround → Bool
  | .stateOrDistrict (.refusalToExecuteFederalLaw _)
  | .stateOrDistrict (.disobedienceToJudicialOrderOrDecision _)
  | .stateOrDistrict (.sensitivePrincipleViolation _ _)
  | .territoryMunicipality (.applicableCourtReliefUnderArt35IV _) => true
  | _ => false

inductive FederalInterventionIssuingAuthority where
  /-- Titular ou substituto constitucional no exercício da Presidência. -/
  | presidency
  | governor
  | other
  deriving DecidableEq, Repr

structure FederalInterventionDecree where
  target : FederalInterventionTarget
  ground : FederalInterventionGround
  trigger : ConstitutionalInterventionTrigger
  issuingAuthority : FederalInterventionIssuingAuthority
  amplitudeSpecified : Bool
  periodSpecified : Bool
  executionConditionsSpecified : Bool
  interventorAppointmentApplicableCertified : Bool
  interventorAppointed : Bool
  suspensionAloneSufficesForNormalityCertified : Bool
  limitedToSuspendingChallengedAct : Bool
  congressFunctioning : Bool
  submittedToCongressAfterIssue : Option ElapsedHours
  extraordinaryConvocationAfterIssue : Option ElapsedHours
  deriving DecidableEq, Repr

def submissionWithinArt36TwentyFourHours (submission : Option ElapsedHours) : Prop :=
  match submission with
  | none => False
  | some elapsed => elapsed.value ≤ 24

instance (submission : Option ElapsedHours) : Decidable (submissionWithinArt36TwentyFourHours submission) := by
  unfold submissionWithinArt36TwentyFourHours
  cases submission <;> infer_instance

/-- Via limitada do § 3º: fundamento pertinente, suficiência e limitação ao ato.
    Esta alternativa é distinta de uma intervenção ampla requisitada por tribunal. -/
def FederalInterventionDecree.limitedSuspensionAlternativeEstablished
    (decree : FederalInterventionDecree) : Prop :=
  decree.ground.withinArt36Paragraph3SuspensionAlternative = true ∧
  decree.suspensionAloneSufficesForNormalityCertified = true ∧ decree.limitedToSuspendingChallengedAct = true

instance (decree : FederalInterventionDecree) : Decidable decree.limitedSuspensionAlternativeEstablished := by
  unfold FederalInterventionDecree.limitedSuspensionAlternativeEstablished; infer_instance

def FederalInterventionDecree.submissionConditionsMeetArt36Paragraphs1To3
    (decree : FederalInterventionDecree) : Prop :=
  if decree.limitedSuspensionAlternativeEstablished then True
  else submissionWithinArt36TwentyFourHours decree.submittedToCongressAfterIssue ∧
    (decree.congressFunctioning = false →
      submissionWithinArt36TwentyFourHours decree.extraordinaryConvocationAfterIssue)

instance (decree : FederalInterventionDecree) :
    Decidable decree.submissionConditionsMeetArt36Paragraphs1To3 := by
  unfold FederalInterventionDecree.submissionConditionsMeetArt36Paragraphs1To3; infer_instance

def FederalInterventionDecree.meetsSpecifiedIssueAndSubmissionConditions
    (decree : FederalInterventionDecree) : Prop :=
  federalInterventionGroundEstablished decree.target decree.ground ∧
  decree.ground.priorTriggerEstablished decree.trigger ∧ decree.issuingAuthority = .presidency ∧
  decree.amplitudeSpecified = true ∧ decree.periodSpecified = true ∧ decree.executionConditionsSpecified = true ∧
  (decree.interventorAppointmentApplicableCertified = true → decree.interventorAppointed = true) ∧
  ((decree.ground.withinArt36Paragraph3SuspensionAlternative = true ∧
    decree.suspensionAloneSufficesForNormalityCertified = true) →
      decree.limitedToSuspendingChallengedAct = true) ∧
  decree.submissionConditionsMeetArt36Paragraphs1To3

instance (decree : FederalInterventionDecree) :
    Decidable decree.meetsSpecifiedIssueAndSubmissionConditions := by
  unfold FederalInterventionDecree.meetsSpecifiedIssueAndSubmissionConditions; infer_instance

theorem judiciary_power_restoration_requires_STF_requisition
    (trigger : ConstitutionalInterventionTrigger) (h : powerRestorationTriggerMeetsArt36I .judiciary trigger) :
    trigger = .courtRequisition .supremeFederalCourt true := by
  cases trigger <;> simp_all [powerRestorationTriggerMeetsArt36I]

theorem filing_PGR_representation_alone_does_not_meet_art36III :
    ¬ PGRRepresentationTriggerMeetsArt36III (.PGRRepresentationToSTF true false) := by decide

theorem federal_intervention_decree_requires_presidential_authority (decree : FederalInterventionDecree)
    (h : decree.meetsSpecifiedIssueAndSubmissionConditions) : decree.issuingAuthority = .presidency := h.2.2.1

theorem ordinary_intervention_requires_timely_congress_submission (decree : FederalInterventionDecree)
    (notLimitedAlternative : ¬ decree.limitedSuspensionAlternativeEstablished)
    (h : decree.submissionConditionsMeetArt36Paragraphs1To3) :
    submissionWithinArt36TwentyFourHours decree.submittedToCongressAfterIssue := by
  have ordinary : submissionWithinArt36TwentyFourHours decree.submittedToCongressAfterIssue ∧
      (decree.congressFunctioning = false →
        submissionWithinArt36TwentyFourHours decree.extraordinaryConvocationAfterIssue) := by
    simpa [FederalInterventionDecree.submissionConditionsMeetArt36Paragraphs1To3, notLimitedAlternative] using h
  exact ordinary.1

theorem congress_not_functioning_requires_timely_extraordinary_convocation
    (decree : FederalInterventionDecree) (notLimitedAlternative : ¬ decree.limitedSuspensionAlternativeEstablished)
    (notFunctioning : decree.congressFunctioning = false)
    (h : decree.submissionConditionsMeetArt36Paragraphs1To3) :
    submissionWithinArt36TwentyFourHours decree.extraordinaryConvocationAfterIssue := by
  have ordinary : submissionWithinArt36TwentyFourHours decree.submittedToCongressAfterIssue ∧
      (decree.congressFunctioning = false →
        submissionWithinArt36TwentyFourHours decree.extraordinaryConvocationAfterIssue) := by
    simpa [FederalInterventionDecree.submissionConditionsMeetArt36Paragraphs1To3, notLimitedAlternative] using h
  exact ordinary.2 notFunctioning

theorem mere_judicial_requisition_not_always_a_limited_suspension_case :
    (FederalInterventionGround.stateOrDistrict
      (.freeExerciseOfPower .judiciary true)).withinArt36Paragraph3SuspensionAlternative = false := by decide

theorem submission_after_twenty_four_hours_not_timely (elapsed : ElapsedHours)
    (late : 24 < elapsed.value) : ¬ submissionWithinArt36TwentyFourHours (some elapsed) := by
  unfold submissionWithinArt36TwentyFourHours
  omega

def authorityReturnMeetsArt36Paragraph4
    (interventionReasonsCeasedCertified authoritiesRemovedCertified legalReturnImpedimentCertified
      authoritiesReturned : Bool) : Prop :=
  (interventionReasonsCeasedCertified = true ∧ authoritiesRemovedCertified = true ∧
    legalReturnImpedimentCertified = false) → authoritiesReturned = true

instance (ceased removed impediment returned : Bool) :
    Decidable (authorityReturnMeetsArt36Paragraph4 ceased removed impediment returned) := by
  unfold authorityReturnMeetsArt36Paragraph4; infer_instance

theorem ceased_reasons_require_return_absent_legal_impediment :
    ¬ authorityReturnMeetsArt36Paragraph4 true true false false := by decide

end Leis.Constitution
