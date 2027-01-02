import Leis.Constitution.Nationality
import Leis.Constitution.Sanction

/-!
CF arts. 14–16: recortes de voto, elegibilidade, reeleição, parentesco,
impugnação, restrição de direitos políticos e anterioridade eleitoral.
Idades são anos completos na data legal de aferição, certificada externamente.
Prazos civis, reconhecimento de paridade portuguesa, parentesco e causas de
inelegibilidade dependem de prova e enquadramento externos a este módulo.
-/

namespace Leis.Constitution

inductive ElectoralNationality where
  | brazilianNative
  | brazilianNaturalized
  | portuguesePoliticalParityCertified
  | foreignWithoutParity
  deriving DecidableEq, Repr

def ElectoralNationality.admitsPoliticalParticipation : ElectoralNationality → Prop
  | .foreignWithoutParity => False
  | _ => True

instance (nationality : ElectoralNationality) : Decidable nationality.admitsPoliticalParticipation := by
  cases nationality <;> unfold ElectoralNationality.admitsPoliticalParticipation <;> infer_instance

structure ElectoralPerson where
  nationality : ElectoralNationality
  ageAtLegalReferenceDate : Nat
  literate : Bool
  conscriptDuringMandatoryService : Bool
  politicalRightsEnabled : Bool
  deriving DecidableEq, Repr

inductive VotingDuty where
  | unavailableUnderModeledConditions
  | optional
  | mandatory
  deriving DecidableEq, Repr

/-- Art. 14 §§ 1º–2º: voto, não a inscrição antecipada no cadastro eleitoral.
    A faixa facultativa começa em 70 anos completos, conforme orientação da JE. -/
def votingDutyUnderArt14 (person : ElectoralPerson) : VotingDuty :=
  if ¬ person.nationality.admitsPoliticalParticipation ∨
      person.conscriptDuringMandatoryService = true ∨ person.politicalRightsEnabled = false ∨
      person.ageAtLegalReferenceDate < 16 then .unavailableUnderModeledConditions
  else if person.literate = false ∨ person.ageAtLegalReferenceDate < 18 ∨
      70 ≤ person.ageAtLegalReferenceDate then .optional
  else .mandatory

theorem mandatory_voting_requires_age_range (person : ElectoralPerson)
    (mandatory : votingDutyUnderArt14 person = .mandatory) :
    18 ≤ person.ageAtLegalReferenceDate ∧ person.ageAtLegalReferenceDate < 70 := by
  unfold votingDutyUnderArt14 at mandatory
  split at mandatory
  · contradiction
  · split at mandatory
    · contradiction
    · rename_i notOptional
      have lower : ¬ person.ageAtLegalReferenceDate < 18 := fun h => notOptional (.inr (.inl h))
      have upper : ¬ 70 ≤ person.ageAtLegalReferenceDate := fun h => notOptional (.inr (.inr h))
      omega

theorem illiterate_person_never_has_mandatory_vote (person : ElectoralPerson)
    (illiterate : person.literate = false) : votingDutyUnderArt14 person ≠ .mandatory := by
  unfold votingDutyUnderArt14
  split <;> simp_all

theorem conscript_vote_unavailable (person : ElectoralPerson)
    (conscript : person.conscriptDuringMandatoryService = true) :
    votingDutyUnderArt14 person = .unavailableUnderModeledConditions := by
  simp [votingDutyUnderArt14, conscript]

inductive ElectiveOffice where
  | president
  | vicePresident
  | senator
  | governor
  | viceGovernor
  | federalDeputy
  | stateDeputy
  | districtDeputy
  | mayor
  | viceMayor
  | justiceOfPeace
  | councilor
  deriving DecidableEq, Repr

def ElectiveOffice.minimumAge : ElectiveOffice → Nat
  | .president | .vicePresident | .senator => 35
  | .governor | .viceGovernor => 30
  | .councilor => 18
  | _ => 21

def ElectiveOffice.nativeNationalityRequired : ElectiveOffice → Bool
  | .president | .vicePresident => true
  | _ => false

structure CandidateConditions where
  person : ElectoralPerson
  electorallyEnrolled : Bool
  electoralDomicileInConstituency : Bool
  partyAffiliationRequirementSatisfied : Bool
  otherApplicableIneligibilityBarsAbsent : Bool
  deriving DecidableEq, Repr

/-- Art. 14 §§ 3º–4º combinado com art. 12 § 3º. A filiação é condição jurídica
    certificada, incluindo eventual exceção aplicável; regras militares pendem. -/
def candidateEligibilityMeetsModeledConditions (office : ElectiveOffice) (candidate : CandidateConditions) : Prop :=
  candidate.person.nationality.admitsPoliticalParticipation ∧
  candidate.person.politicalRightsEnabled = true ∧ candidate.person.literate = true ∧
  candidate.person.conscriptDuringMandatoryService = false ∧ candidate.electorallyEnrolled = true ∧
  candidate.electoralDomicileInConstituency = true ∧ candidate.partyAffiliationRequirementSatisfied = true ∧
  office.minimumAge ≤ candidate.person.ageAtLegalReferenceDate ∧
  candidate.otherApplicableIneligibilityBarsAbsent = true ∧
  (office.nativeNationalityRequired = false ∨ candidate.person.nationality = .brazilianNative)

instance (office : ElectiveOffice) (candidate : CandidateConditions) :
    Decidable (candidateEligibilityMeetsModeledConditions office candidate) := by
  unfold candidateEligibilityMeetsModeledConditions
  infer_instance

theorem presidential_candidate_requires_native_nationality (candidate : CandidateConditions)
    (h : candidateEligibilityMeetsModeledConditions .president candidate) :
    candidate.person.nationality = .brazilianNative := by
  have native := h.2.2.2.2.2.2.2.2.2
  simpa [ElectiveOffice.nativeNationalityRequired] using native

theorem unregistered_candidate_blocked (office : ElectiveOffice) (candidate : CandidateConditions)
    (unregistered : candidate.electorallyEnrolled = false) :
    ¬ candidateEligibilityMeetsModeledConditions office candidate := by
  simp [candidateEligibilityMeetsModeledConditions, unregistered]

theorem illiterate_candidate_blocked (office : ElectiveOffice) (candidate : CandidateConditions)
    (illiterate : candidate.person.literate = false) :
    ¬ candidateEligibilityMeetsModeledConditions office candidate := by
  simp [candidateEligibilityMeetsModeledConditions, illiterate]

/-- § 5º: períodos consecutivos qualificáveis são contados externamente,
    incluindo a análise jurídica de sucessão e substituição. -/
def executiveHeadNextTermMeetsArt14Paragraph5 (qualifyingConsecutivePeriods : Nat) : Prop :=
  qualifyingConsecutivePeriods < 2

instance (periods : Nat) : Decidable (executiveHeadNextTermMeetsArt14Paragraph5 periods) := by
  unfold executiveHeadNextTermMeetsArt14Paragraph5
  infer_instance

theorem third_consecutive_executive_period_blocked (periods : Nat) (alreadyTwo : 2 ≤ periods) :
    ¬ executiveHeadNextTermMeetsArt14Paragraph5 periods := by
  unfold executiveHeadNextTermMeetsArt14Paragraph5
  omega

/-- § 6º: chefes do Executivo que concorrem a outro cargo precisam renunciar
    com antecedência de seis meses. Calendário e enquadramento são externos. -/
def executiveResignationMeetsArt14Paragraph6 (coveredExecutiveHead runsForDifferentOffice resigned : Bool)
    (completedMonthsBeforeElection : Nat) : Prop :=
  coveredExecutiveHead = false ∨ runsForDifferentOffice = false ∨
    (resigned = true ∧ 6 ≤ completedMonthsBeforeElection)

instance (head different resigned : Bool) (months : Nat) :
    Decidable (executiveResignationMeetsArt14Paragraph6 head different resigned months) := by
  unfold executiveResignationMeetsArt14Paragraph6
  infer_instance

theorem five_month_resignation_insufficient :
    ¬ executiveResignationMeetsArt14Paragraph6 true true true 5 := by decide

inductive ElectoralFamilyRelationship where
  | spouse
  | relative (degree : Nat)
  | none
  deriving DecidableEq, Repr

/-- O grau é civil, incluindo consanguinidade, afinidade e adoção. -/
def ElectoralFamilyRelationship.coveredUnderArt14Paragraph7 : ElectoralFamilyRelationship → Prop
  | .spouse => True
  | .relative degree => 1 ≤ degree ∧ degree ≤ 2
  | .none => False

instance (relationship : ElectoralFamilyRelationship) : Decidable relationship.coveredUnderArt14Paragraph7 := by
  cases relationship <;> unfold ElectoralFamilyRelationship.coveredUnderArt14Paragraph7 <;> infer_instance

structure ElectoralFamilyContext where
  relationship : ElectoralFamilyRelationship
  withinHolderTerritorialJurisdiction : Bool
  coveredExecutiveHolderOrRecentSubstitute : Bool
  alreadyHoldsElectiveMandate : Bool
  candidateForReelection : Bool
  deriving DecidableEq, Repr

def familyIneligibilityTriggeredUnderArt14Paragraph7 (ctx : ElectoralFamilyContext) : Prop :=
  ctx.relationship.coveredUnderArt14Paragraph7 ∧ ctx.withinHolderTerritorialJurisdiction = true ∧
  ctx.coveredExecutiveHolderOrRecentSubstitute = true ∧
  ¬ (ctx.alreadyHoldsElectiveMandate = true ∧ ctx.candidateForReelection = true)

instance (ctx : ElectoralFamilyContext) : Decidable (familyIneligibilityTriggeredUnderArt14Paragraph7 ctx) := by
  unfold familyIneligibilityTriggeredUnderArt14Paragraph7
  infer_instance

theorem existing_mandate_reelection_exception (relationship : ElectoralFamilyRelationship)
    (jurisdiction holder : Bool) :
    ¬ familyIneligibilityTriggeredUnderArt14Paragraph7 ⟨relationship, jurisdiction, holder, true, true⟩ := by
  simp [familyIneligibilityTriggeredUnderArt14Paragraph7]

theorem third_degree_relative_outside_modeled_family_bar (jurisdiction holder incumbent reelection : Bool) :
    ¬ familyIneligibilityTriggeredUnderArt14Paragraph7 ⟨.relative 3, jurisdiction, holder, incumbent, reelection⟩ := by
  simp [familyIneligibilityTriggeredUnderArt14Paragraph7, ElectoralFamilyRelationship.coveredUnderArt14Paragraph7]

/-- § 10: condições de prazo e instrução, sem antecipar o julgamento do mérito. -/
def electoralMandateChallengeMeetsArt14Paragraph10 (afterCertification : CivilDayIndex)
    (evidenceOfEconomicAbuse corruptionEvidence fraudEvidence : Bool) : Prop :=
  afterCertification.value ≤ 15 ∧
    (evidenceOfEconomicAbuse = true ∨ corruptionEvidence = true ∨ fraudEvidence = true)

instance (clock : CivilDayIndex) (abuse corruption fraud : Bool) :
    Decidable (electoralMandateChallengeMeetsArt14Paragraph10 clock abuse corruption fraud) := by
  unfold electoralMandateChallengeMeetsArt14Paragraph10
  infer_instance

theorem mandate_challenge_requires_evidence (clock : CivilDayIndex) :
    ¬ electoralMandateChallengeMeetsArt14Paragraph10 clock false false false := by
  simp [electoralMandateChallengeMeetsArt14Paragraph10]

inductive PoliticalRightsRestrictionMode where
  | cassation
  | loss
  | suspension
  deriving DecidableEq, Repr

structure PoliticalRightsRestrictionFacts where
  naturalizationCancelledByFinalJudgment : Bool
  absoluteCivilIncapacityLegallyEstablished : Bool
  criminalConvictionFinal : Bool
  criminalConvictionEffectsOngoing : Bool
  refusalUnderArt5VIII : Bool
  administrativeImprobityUnderArt37Paragraph4 : Bool
  hasDisability : Bool
  deriving DecidableEq, Repr

/-- Art. 15: fundamentos necessários; não escolhe entre perda e suspensão.
    Deficiência, isoladamente, não é incapacidade civil absoluta certificada. -/
def politicalRightsRestrictionMeetsModeledArt15 (mode : PoliticalRightsRestrictionMode)
    (facts : PoliticalRightsRestrictionFacts) : Prop :=
  mode ≠ .cassation ∧
    (facts.naturalizationCancelledByFinalJudgment = true ∨ facts.absoluteCivilIncapacityLegallyEstablished = true ∨
    (facts.criminalConvictionFinal = true ∧ facts.criminalConvictionEffectsOngoing = true) ∨
    facts.refusalUnderArt5VIII = true ∨ facts.administrativeImprobityUnderArt37Paragraph4 = true)

instance (mode : PoliticalRightsRestrictionMode) (facts : PoliticalRightsRestrictionFacts) :
    Decidable (politicalRightsRestrictionMeetsModeledArt15 mode facts) := by
  unfold politicalRightsRestrictionMeetsModeledArt15
  infer_instance

theorem political_rights_cassation_always_forbidden (facts : PoliticalRightsRestrictionFacts) :
    ¬ politicalRightsRestrictionMeetsModeledArt15 .cassation facts := by
  simp [politicalRightsRestrictionMeetsModeledArt15]

theorem disability_alone_not_a_political_rights_loss_ground (mode : PoliticalRightsRestrictionMode)
    (disability : Bool) :
    ¬ politicalRightsRestrictionMeetsModeledArt15 mode ⟨false, false, false, false, false, false, disability⟩ := by
  simp [politicalRightsRestrictionMeetsModeledArt15]

theorem criminal_effects_without_final_judgment_insufficient (mode : PoliticalRightsRestrictionMode) :
    ¬ politicalRightsRestrictionMeetsModeledArt15 mode ⟨false, false, false, true, false, false, false⟩ := by
  simp [politicalRightsRestrictionMeetsModeledArt15]

/-- Complemento da EC 142/2026. A classificação da prisão e a permanência
    em recolhimento na data de avaliação são certificações independentes.
    Para o inciso III-A isolado, modela-se apenas a suspensão. -/
def politicalRightsRestrictionAfterEC142 (mode : PoliticalRightsRestrictionMode)
    (facts : PoliticalRightsRestrictionFacts) (provisionalDetention inCustody : Bool) : Prop :=
  politicalRightsRestrictionMeetsModeledArt15 mode facts ∨
    (mode = .suspension ∧ provisionalDetention = true ∧ inCustody = true)

instance (mode : PoliticalRightsRestrictionMode) (facts : PoliticalRightsRestrictionFacts)
    (provisionalDetention inCustody : Bool) :
    Decidable (politicalRightsRestrictionAfterEC142 mode facts provisionalDetention inCustody) := by
  unfold politicalRightsRestrictionAfterEC142
  infer_instance

theorem ec142_without_custody_preserves_other_grounds (mode : PoliticalRightsRestrictionMode)
    (facts : PoliticalRightsRestrictionFacts) (provisionalDetention : Bool) :
    politicalRightsRestrictionAfterEC142 mode facts provisionalDetention false ↔
      politicalRightsRestrictionMeetsModeledArt15 mode facts := by
  simp [politicalRightsRestrictionAfterEC142]

theorem ec142_only_new_ground_iff (mode : PoliticalRightsRestrictionMode)
    (facts : PoliticalRightsRestrictionFacts) (provisionalDetention inCustody : Bool)
    (noOther : ¬ politicalRightsRestrictionMeetsModeledArt15 mode facts) :
    politicalRightsRestrictionAfterEC142 mode facts provisionalDetention inCustody ↔
      mode = .suspension ∧ provisionalDetention = true ∧ inCustody = true := by
  simp [politicalRightsRestrictionAfterEC142, noOther]

theorem ec142_cassation_forbidden (facts : PoliticalRightsRestrictionFacts)
    (provisionalDetention inCustody : Bool) :
    ¬ politicalRightsRestrictionAfterEC142 .cassation facts provisionalDetention inCustody := by
  simp [politicalRightsRestrictionAfterEC142, political_rights_cassation_always_forbidden]

structure ElectoralProcessLawTiming where
  publicationTime : Nat
  electionTime : Nat
  electionWithinConstitutionalOneYearWindow : Bool
  deriving DecidableEq, Repr

/-- Art. 16: vigência desde a publicação. Revogação não integra este recorte. -/
def electoralProcessLawInForceUnderArt16 (facts : ElectoralProcessLawTiming) (time : Nat) : Prop :=
  facts.publicationTime ≤ time

/-- Aplicabilidade no pleito é diferente de vigência. O enquadramento na janela
    constitucional de um ano é certificado, sem converter ano em 365 dias. -/
def electoralProcessLawApplicationMeetsArt16 (facts : ElectoralProcessLawTiming) : Prop :=
  facts.publicationTime ≤ facts.electionTime ∧ facts.electionWithinConstitutionalOneYearWindow = false

instance (facts : ElectoralProcessLawTiming) (time : Nat) :
    Decidable (electoralProcessLawInForceUnderArt16 facts time) := by
  unfold electoralProcessLawInForceUnderArt16
  infer_instance

instance (facts : ElectoralProcessLawTiming) : Decidable (electoralProcessLawApplicationMeetsArt16 facts) := by
  unfold electoralProcessLawApplicationMeetsArt16
  infer_instance

theorem in_force_does_not_entail_electoral_applicability :
    ∃ facts : ElectoralProcessLawTiming, electoralProcessLawInForceUnderArt16 facts facts.electionTime ∧
      ¬ electoralProcessLawApplicationMeetsArt16 facts := by
  exact ⟨⟨10, 20, true⟩, by decide, by decide⟩

theorem law_within_one_year_window_not_applicable (facts : ElectoralProcessLawTiming)
    (within : facts.electionWithinConstitutionalOneYearWindow = true) :
    ¬ electoralProcessLawApplicationMeetsArt16 facts := by
  simp [electoralProcessLawApplicationMeetsArt16, within]

end Leis.Constitution
