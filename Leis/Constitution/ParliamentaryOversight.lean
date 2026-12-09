import Leis.Constitution.ParliamentaryCommittees

/-!
CF art. 50 e art. 58 § 2º III: autoridade, via, comparecimento e informação.
Fundamentos constitucionais são recortes condicionados a fatos qualificados;
não são condenação nem um procedimento completo de crime de responsabilidade.
-/
namespace Leis.Constitution

inductive FederalOversightTarget where
  | ministerOfState
  | headOfBodyDirectlySubordinateToPresidency
  | presidentOfIBSManagementCommittee
  | outsideArt50Catalogue
  deriving DecidableEq, Repr

def FederalOversightTarget.withinArt50 : FederalOversightTarget → Bool
  | .outsideArt50Catalogue => false
  | _ => true

inductive ParliamentaryOversightBody where
  | house (house : House)
  | houseCommittee (house : House)
  | jointCommittee
  | houseBoard (house : House)
  | memberActingAlone (house : House)
  | outsideModeledBodies
  deriving DecidableEq, Repr

def ParliamentaryOversightBody.hasModeledSummoningRoute : ParliamentaryOversightBody → Bool
  | .house _ | .houseCommittee _ | .jointCommittee => true
  | _ => false

def ParliamentaryOversightBody.hasArt50WrittenRequestRoute : ParliamentaryOversightBody → Bool
  | .houseBoard _ => true
  | _ => false

structure ParliamentarySummons where
  issuer : ParliamentaryOversightBody
  target : FederalOversightTarget
  bodyTargetAndProcedureLegallyQualifiedCertified : Bool
  previouslyDeterminedSubjectWithinAttributionsCertified : Bool
  dulyIssuedAndServedCertified : Bool
  deriving DecidableEq, Repr

def ParliamentarySummons.meetsArt50CaputRecut (summons : ParliamentarySummons) : Prop :=
  summons.issuer.hasModeledSummoningRoute = true ∧ summons.target.withinArt50 = true ∧
  summons.bodyTargetAndProcedureLegallyQualifiedCertified = true ∧
  summons.previouslyDeterminedSubjectWithinAttributionsCertified = true ∧ summons.dulyIssuedAndServedCertified = true
instance (summons : ParliamentarySummons) : Decidable summons.meetsArt50CaputRecut := by
  unfold ParliamentarySummons.meetsArt50CaputRecut; infer_instance

inductive SummonsAppearance where
  | personallyAppeared
  | representativeOnly
  | absent
  deriving DecidableEq, Repr

structure ParliamentarySummonsOutcome where
  appearance : SummonsAppearance
  attendanceDueUnderLawfulSummonsCertified : Bool
  adequateAbsenceJustificationCertified : Bool
  outcomeFactsLegallyQualifiedCertified : Bool
  deriving DecidableEq, Repr

def ParliamentarySummonsOutcome.meetsAttendanceRecut (outcome : ParliamentarySummonsOutcome)
    (summons : ParliamentarySummons) : Prop :=
  summons.meetsArt50CaputRecut ∧ outcome.outcomeFactsLegallyQualifiedCertified = true ∧
  (outcome.attendanceDueUnderLawfulSummonsCertified = true →
    outcome.appearance = .personallyAppeared ∨ outcome.adequateAbsenceJustificationCertified = true)
instance (outcome : ParliamentarySummonsOutcome) (summons : ParliamentarySummons) :
    Decidable (outcome.meetsAttendanceRecut summons) := by
  unfold ParliamentarySummonsOutcome.meetsAttendanceRecut; infer_instance

/-- Ocorrência qualificada do fundamento de ausência, sem juízo condenatório. -/
def ParliamentarySummonsOutcome.unjustifiedAbsenceGround (outcome : ParliamentarySummonsOutcome)
    (summons : ParliamentarySummons) : Prop :=
  summons.meetsArt50CaputRecut ∧ outcome.outcomeFactsLegallyQualifiedCertified = true ∧
  outcome.attendanceDueUnderLawfulSummonsCertified = true ∧ outcome.appearance ≠ .personallyAppeared ∧
  outcome.adequateAbsenceJustificationCertified = false
instance (outcome : ParliamentarySummonsOutcome) (summons : ParliamentarySummons) :
    Decidable (outcome.unjustifiedAbsenceGround summons) := by
  unfold ParliamentarySummonsOutcome.unjustifiedAbsenceGround; infer_instance

theorem justified_absence_excludes_art50_absence_ground (outcome : ParliamentarySummonsOutcome)
    (summons : ParliamentarySummons) (justified : outcome.adequateAbsenceJustificationCertified = true) :
    ¬ outcome.unjustifiedAbsenceGround summons := by
  intro h; have := h.2.2.2.2; simp [justified] at this

theorem art50_unjustified_absence_fails_attendance_recut (outcome : ParliamentarySummonsOutcome)
    (summons : ParliamentarySummons) (ground : outcome.unjustifiedAbsenceGround summons) :
    ¬ outcome.meetsAttendanceRecut summons := by
  intro h
  rcases h.2.2 ground.2.2.1 with appeared | justified
  · exact ground.2.2.2.1 appeared
  · have := ground.2.2.2.2; simp [justified] at this

structure VoluntaryMinisterAppearance where
  target : FederalOversightTarget
  receivingBody : ParliamentaryOversightBody
  ministerInitiativeCertified : Bool
  agreementWithRespectiveBoardCertified : Bool
  ministryRelevantSubjectCertified : Bool
  identityCompetenceAndProcedureQualifiedCertified : Bool
  deriving DecidableEq, Repr

def VoluntaryMinisterAppearance.meetsArt50Paragraph1 (appearance : VoluntaryMinisterAppearance) : Prop :=
  appearance.target = .ministerOfState ∧ appearance.receivingBody.hasModeledSummoningRoute = true ∧
  appearance.ministerInitiativeCertified = true ∧ appearance.agreementWithRespectiveBoardCertified = true ∧
  appearance.ministryRelevantSubjectCertified = true ∧ appearance.identityCompetenceAndProcedureQualifiedCertified = true
instance (appearance : VoluntaryMinisterAppearance) : Decidable appearance.meetsArt50Paragraph1 := by
  unfold VoluntaryMinisterAppearance.meetsArt50Paragraph1; infer_instance

theorem voluntary_minister_initiative_does_not_replace_board_agreement (appearance : VoluntaryMinisterAppearance)
    (missing : appearance.agreementWithRespectiveBoardCertified = false) : ¬ appearance.meetsArt50Paragraph1 := by
  intro h; have := h.2.2.2.1; simp [missing] at this

structure ParliamentaryWrittenInformationRequest where
  issuer : ParliamentaryOversightBody
  target : FederalOversightTarget
  writtenAndDulyServedCertified : Bool
  subjectCompetenceAndApplicableProcedureQualifiedCertified : Bool
  deriving DecidableEq, Repr

def ParliamentaryWrittenInformationRequest.meetsArt50Paragraph2Route (request : ParliamentaryWrittenInformationRequest) : Prop :=
  request.issuer.hasArt50WrittenRequestRoute = true ∧ request.target.withinArt50 = true ∧
  request.writtenAndDulyServedCertified = true ∧ request.subjectCompetenceAndApplicableProcedureQualifiedCertified = true
instance (request : ParliamentaryWrittenInformationRequest) : Decidable request.meetsArt50Paragraph2Route := by
  unfold ParliamentaryWrittenInformationRequest.meetsArt50Paragraph2Route; infer_instance

inductive OversightInformationTruth where
  | notAssessed
  | truthfulQualified
  | falseQualified
  deriving DecidableEq, Repr

structure WrittenInformationResponse where
  elapsed : CivilDayIndex
  replyDay : Option CivilDayIndex
  adequateInformationProvidedCertified : Bool
  expressRefusalLegallyQualifiedCertified : Bool
  informationTruth : OversightInformationTruth
  responseFactsAndApplicableDeadlineClockQualifiedCertified : Bool
  deriving DecidableEq, Repr

def WrittenInformationResponse.chronologyConsistent (response : WrittenInformationResponse) : Prop :=
  ∀ day ∈ response.replyDay, day.value ≤ response.elapsed.value
instance (response : WrittenInformationResponse) : Decidable response.chronologyConsistent := by
  unfold WrittenInformationResponse.chronologyConsistent; infer_instance

def WrittenInformationResponse.hasTimelyAdequateInformation (response : WrittenInformationResponse) : Prop :=
  response.adequateInformationProvidedCertified = true ∧ ∃ day ∈ response.replyDay, day.value ≤ 30
instance (response : WrittenInformationResponse) : Decidable response.hasTimelyAdequateInformation := by
  unfold WrittenInformationResponse.hasTimelyAdequateInformation; infer_instance

def WrittenInformationResponse.groundUnderArt50Paragraph2Recut (response : WrittenInformationResponse)
    (request : ParliamentaryWrittenInformationRequest) : Prop :=
  request.meetsArt50Paragraph2Route ∧ response.responseFactsAndApplicableDeadlineClockQualifiedCertified = true ∧
  response.chronologyConsistent ∧
  (response.expressRefusalLegallyQualifiedCertified = true ∨
    (response.replyDay.isSome = true ∧ response.informationTruth = .falseQualified) ∨
    (30 < response.elapsed.value ∧ ¬ response.hasTimelyAdequateInformation))
instance (response : WrittenInformationResponse) (request : ParliamentaryWrittenInformationRequest) :
    Decidable (response.groundUnderArt50Paragraph2Recut request) := by
  unfold WrittenInformationResponse.groundUnderArt50Paragraph2Recut; infer_instance

def WrittenInformationResponse.fulfillsArt50Paragraph2Recut (response : WrittenInformationResponse)
    (request : ParliamentaryWrittenInformationRequest) : Prop :=
  request.meetsArt50Paragraph2Route ∧ response.responseFactsAndApplicableDeadlineClockQualifiedCertified = true ∧
  response.chronologyConsistent ∧ response.hasTimelyAdequateInformation ∧
  response.expressRefusalLegallyQualifiedCertified = false ∧ response.informationTruth = .truthfulQualified
instance (response : WrittenInformationResponse) (request : ParliamentaryWrittenInformationRequest) :
    Decidable (response.fulfillsArt50Paragraph2Recut request) := by
  unfold WrittenInformationResponse.fulfillsArt50Paragraph2Recut; infer_instance

theorem timely_truthful_information_excludes_art50_written_ground (response : WrittenInformationResponse)
    (request : ParliamentaryWrittenInformationRequest) (h : response.fulfillsArt50Paragraph2Recut request) :
    ¬ response.groundUnderArt50Paragraph2Recut request := by
  intro ground
  rcases ground.2.2.2 with refusal | falseInformation | overdue
  · have := h.2.2.2.2.1; simp [refusal] at this
  · have := h.2.2.2.2.2; simp [falseInformation.2] at this
  · exact overdue.2 h.2.2.2.1

theorem early_qualified_refusal_does_not_wait_for_thirty_days (response : WrittenInformationResponse)
    (request : ParliamentaryWrittenInformationRequest) (route : request.meetsArt50Paragraph2Route)
    (qualified : response.responseFactsAndApplicableDeadlineClockQualifiedCertified = true)
    (clock : response.chronologyConsistent) (refusal : response.expressRefusalLegallyQualifiedCertified = true) :
    response.groundUnderArt50Paragraph2Recut request := ⟨route, qualified, clock, Or.inl refusal⟩

theorem late_reply_does_not_supply_timely_information (response : WrittenInformationResponse)
    (day : CivilDayIndex) (reply : response.replyDay = some day) (late : 30 < day.value) :
    ¬ response.hasTimelyAdequateInformation := by
  intro h
  obtain ⟨recorded, member, timely⟩ := h.2
  have same : recorded = day := by
    symm; simpa [reply] using member
  subst recorded; omega

theorem overdue_unanswered_request_has_qualified_constitutional_ground (response : WrittenInformationResponse)
    (request : ParliamentaryWrittenInformationRequest) (route : request.meetsArt50Paragraph2Route)
    (qualified : response.responseFactsAndApplicableDeadlineClockQualifiedCertified = true)
    (clock : response.chronologyConsistent) (overdue : 30 < response.elapsed.value)
    (unanswered : response.replyDay = none) : response.groundUnderArt50Paragraph2Recut request := by
  refine ⟨route, qualified, clock, Or.inr (Or.inr ⟨overdue, ?_⟩)⟩
  simp [WrittenInformationResponse.hasTimelyAdequateInformation, unanswered]

end Leis.Constitution
