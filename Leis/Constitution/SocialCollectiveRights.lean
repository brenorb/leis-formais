import Std

/-!
CF arts. 6º e 8º–11. Reconhecimento de direitos, vulnerabilidade, registro,
base territorial, falta grave, essencialidade e demais qualificações são fatos
jurídicos certificados. Não se resolve benefício concreto ou conflito coletivo.
-/

namespace Leis.Constitution

inductive SocialRightCatalogEntry where
  | education
  | health
  | food
  | work
  | housing
  | transport
  | leisure
  | safety
  | socialSecurity
  | maternityProtection
  | childhoodProtection
  | assistanceToDestitute
  deriving DecidableEq, Repr

def socialRightsCatalog : List SocialRightCatalogEntry :=
  [.education, .health, .food, .work, .housing, .transport, .leisure, .safety,
   .socialSecurity, .maternityProtection, .childhoodProtection, .assistanceToDestitute]

theorem social_rights_catalog_complete (right : SocialRightCatalogEntry) : right ∈ socialRightsCatalog := by
  cases right <;> simp [socialRightsCatalog]

def socialRightsCatalogRecognizedUnderArt6 (recognized : SocialRightCatalogEntry → Bool) : Prop :=
  ∀ right ∈ socialRightsCatalog, recognized right = true

instance (recognized : SocialRightCatalogEntry → Bool) : Decidable (socialRightsCatalogRecognizedUnderArt6 recognized) := by
  unfold socialRightsCatalogRecognizedUnderArt6
  infer_instance

theorem art6_catalog_requires_housing_recognition (recognized : SocialRightCatalogEntry → Bool)
    (h : socialRightsCatalogRecognizedUnderArt6 recognized) : recognized .housing = true :=
  h _ (social_rights_catalog_complete _)

/-- Âmbito do parágrafo único; não determina acesso a programa regulamentado. -/
def familyIncomeTargetScopeUnderArt6 (brazilian socialVulnerability : Bool) : Prop :=
  brazilian = true ∧ socialVulnerability = true

instance (brazilian vulnerable : Bool) : Decidable (familyIncomeTargetScopeUnderArt6 brazilian vulnerable) := by
  unfold familyIncomeTargetScopeUnderArt6
  infer_instance

structure FamilyIncomeProgramFacts where
  publiclyGuaranteed : Bool
  permanentProgram : Bool
  normsAndAccessRequirementsDeterminedByLaw : Bool
  fiscalAndBudgetLegislationObserved : Bool
  deriving DecidableEq, Repr

def familyIncomeProgramMeetsArt6SoleParagraph (facts : FamilyIncomeProgramFacts) : Prop :=
  facts.publiclyGuaranteed = true ∧ facts.permanentProgram = true ∧
  facts.normsAndAccessRequirementsDeterminedByLaw = true ∧ facts.fiscalAndBudgetLegislationObserved = true

instance (facts : FamilyIncomeProgramFacts) : Decidable (familyIncomeProgramMeetsArt6SoleParagraph facts) := by
  unfold familyIncomeProgramMeetsArt6SoleParagraph
  infer_instance

theorem temporary_income_program_does_not_meet_permanence (facts : FamilyIncomeProgramFacts)
    (temporary : facts.permanentProgram = false) : ¬ familyIncomeProgramMeetsArt6SoleParagraph facts := by
  simp [familyIncomeProgramMeetsArt6SoleParagraph, temporary]

structure UnionInstitutionalFacts where
  priorStateAuthorizationDemanded : Bool
  applicableRegistrationRequirementsSatisfied : Bool
  publicInterferenceOrIntervention : Bool
  territorialBaseAtLeastMunicipalityCertified : Bool
  forbiddenCompetingOrganizationEstablished : Bool
  deriving DecidableEq, Repr

/-- Arts. 8º I–II: conformidade do arranjo institucional, não ato de concessão
    de registro. Unicidade e abrangência territorial são certificadas. -/
def unionInstitutionalRegimeMeetsArt8IAndII (facts : UnionInstitutionalFacts) : Prop :=
  facts.priorStateAuthorizationDemanded = false ∧ facts.applicableRegistrationRequirementsSatisfied = true ∧
  facts.publicInterferenceOrIntervention = false ∧ facts.territorialBaseAtLeastMunicipalityCertified = true ∧
  facts.forbiddenCompetingOrganizationEstablished = false

instance (facts : UnionInstitutionalFacts) : Decidable (unionInstitutionalRegimeMeetsArt8IAndII facts) := by
  unfold unionInstitutionalRegimeMeetsArt8IAndII
  infer_instance

theorem prior_state_authorization_demand_violates_union_rule (facts : UnionInstitutionalFacts)
    (demand : facts.priorStateAuthorizationDemanded = true) : ¬ unionInstitutionalRegimeMeetsArt8IAndII facts := by
  simp [unionInstitutionalRegimeMeetsArt8IAndII, demand]

structure UnionCategoryDefenseFacts where
  belongsToRepresentedCategory : Bool
  affiliatedToUnion : Bool
  deriving DecidableEq, Repr

/-- III: âmbito da categoria, sem exigir filiação para a representação categorial.
    Não esgota pressupostos processuais de ações específicas. -/
def unionCategoryDefenseScopeUnderArt8III (facts : UnionCategoryDefenseFacts) : Prop :=
  facts.belongsToRepresentedCategory = true

instance (facts : UnionCategoryDefenseFacts) : Decidable (unionCategoryDefenseScopeUnderArt8III facts) := by
  unfold unionCategoryDefenseScopeUnderArt8III
  infer_instance

theorem union_category_defense_does_not_require_affiliation :
    unionCategoryDefenseScopeUnderArt8III ⟨true, false⟩ := by decide

def unionMembershipRuleMeetsArt8V (joiningRequired remainingRequired : Bool) : Prop :=
  joiningRequired = false ∧ remainingRequired = false

instance (joining remaining : Bool) : Decidable (unionMembershipRuleMeetsArt8V joining remaining) := by
  unfold unionMembershipRuleMeetsArt8V
  infer_instance

theorem forced_remaining_in_union_forbidden (joining : Bool) : ¬ unionMembershipRuleMeetsArt8V joining true := by
  simp [unionMembershipRuleMeetsArt8V]

def collectiveNegotiationMeetsArt8VI (unionParticipationRecognized : Bool) : Prop :=
  unionParticipationRecognized = true

instance (participation : Bool) : Decidable (collectiveNegotiationMeetsArt8VI participation) := by
  unfold collectiveNegotiationMeetsArt8VI
  infer_instance

def retiredUnionMemberTreatmentMeetsArt8VII (retired affiliated voteRightRecognized standingRightRecognized : Bool) : Prop :=
  (retired = true ∧ affiliated = true) → (voteRightRecognized = true ∧ standingRightRecognized = true)

instance (retired affiliated vote standing : Bool) :
    Decidable (retiredUnionMemberTreatmentMeetsArt8VII retired affiliated vote standing) := by
  unfold retiredUnionMemberTreatmentMeetsArt8VII
  infer_instance

theorem retirement_cannot_remove_affiliated_members_vote (standing : Bool) :
    ¬ retiredUnionMemberTreatmentMeetsArt8VII true true false standing := by
  simp [retiredUnionMemberTreatmentMeetsArt8VII]

structure UnionProtectionTimeline where
  candidacyRegistration : Nat
  electionResult : Nat
  termEnd : Nat
  oneYearAfterTermEnd : Nat
  registrationBeforeResult : candidacyRegistration ≤ electionResult
  resultBeforeTermEnd : electionResult ≤ termEnd
  termEndBeforeAnniversary : termEnd < oneYearAfterTermEnd

inductive UnionElectionOutcome where
  | notElected
  | elected
  | electedAlternate
  deriving DecidableEq, Repr

def UnionElectionOutcome.extendsProtection : UnionElectionOutcome → Bool
  | .notElected => false
  | _ => true

/-- VIII: proteção desde a candidatura, inclusive suplente eleito; após resultado
    negativo cessa esse ramo de proteção. Outros impedimentos à dispensa persistem. -/
def unionDismissalBarUnderArt8VIII (timeline : UnionProtectionTimeline) (dismissalTime : Nat)
    (outcome : UnionElectionOutcome) (unionizedEmployee graveMisconductEstablishedUnderLaw : Bool) : Prop :=
  unionizedEmployee = true ∧ timeline.candidacyRegistration ≤ dismissalTime ∧
  (dismissalTime < timeline.electionResult ∨
    (outcome.extendsProtection = true ∧ dismissalTime ≤ timeline.oneYearAfterTermEnd)) ∧
  graveMisconductEstablishedUnderLaw = false

instance (timeline : UnionProtectionTimeline) (time : Nat) (outcome : UnionElectionOutcome)
    (unionized grave : Bool) : Decidable (unionDismissalBarUnderArt8VIII timeline time outcome unionized grave) := by
  unfold unionDismissalBarUnderArt8VIII
  infer_instance

theorem union_candidate_protected_before_election_result (timeline : UnionProtectionTimeline) (time : Nat)
    (outcome : UnionElectionOutcome) (registered : timeline.candidacyRegistration ≤ time)
    (beforeResult : time < timeline.electionResult) : unionDismissalBarUnderArt8VIII timeline time outcome true false := by
  exact ⟨rfl, registered, Or.inl beforeResult, rfl⟩

theorem elected_union_alternate_protected_until_anniversary (timeline : UnionProtectionTimeline) (time : Nat)
    (registered : timeline.candidacyRegistration ≤ time) (beforeEnd : time ≤ timeline.oneYearAfterTermEnd) :
    unionDismissalBarUnderArt8VIII timeline time .electedAlternate true false := by
  exact ⟨rfl, registered, Or.inr ⟨rfl, beforeEnd⟩, rfl⟩

theorem union_specific_dismissal_bar_ends_after_anniversary (timeline : UnionProtectionTimeline) (time : Nat)
    (outcome : UnionElectionOutcome) (unionized grave : Bool) (afterEnd : timeline.oneYearAfterTermEnd < time) :
    ¬ unionDismissalBarUnderArt8VIII timeline time outcome unionized grave := by
  intro bar
  have window := bar.2.2.1
  have := timeline.resultBeforeTermEnd
  have := timeline.termEndBeforeAnniversary
  cases window with
  | inl h => omega
  | inr h => have := h.2; omega

structure StrikeExerciseFacts where
  timingChosenByWorkers : Bool
  defendedInterestsChosenByWorkers : Bool
  essentialActivityEstablishedUnderLaw : Bool
  urgentCommunityNeedsAttendedUnderLaw : Bool
  publicAuthorizationObtained : Bool
  deriving DecidableEq, Repr

def strikeExerciseMeetsModeledArt9 (facts : StrikeExerciseFacts) : Prop :=
  facts.timingChosenByWorkers = true ∧ facts.defendedInterestsChosenByWorkers = true ∧
  (facts.essentialActivityEstablishedUnderLaw = false ∨ facts.urgentCommunityNeedsAttendedUnderLaw = true)

instance (facts : StrikeExerciseFacts) : Decidable (strikeExerciseMeetsModeledArt9 facts) := by
  unfold strikeExerciseMeetsModeledArt9
  infer_instance

theorem essential_strike_needs_urgent_community_services (facts : StrikeExerciseFacts)
    (essential : facts.essentialActivityEstablishedUnderLaw = true) (met : strikeExerciseMeetsModeledArt9 facts) :
    facts.urgentCommunityNeedsAttendedUnderLaw = true := by
  have services := met.2.2
  simpa [essential] using services

def strikeAbuseLiabilityPrerequisitesUnderArt9Paragraph2 (abuseEstablished responsibleIdentified legalSanctionBasis : Bool) : Prop :=
  abuseEstablished = true ∧ responsibleIdentified = true ∧ legalSanctionBasis = true

instance (abuse responsible basis : Bool) :
    Decidable (strikeAbuseLiabilityPrerequisitesUnderArt9Paragraph2 abuse responsible basis) := by
  unfold strikeAbuseLiabilityPrerequisitesUnderArt9Paragraph2
  infer_instance

theorem strike_abuse_penalty_needs_legal_basis (abuse responsible : Bool) :
    ¬ strikeAbuseLiabilityPrerequisitesUnderArt9Paragraph2 abuse responsible false := by
  simp [strikeAbuseLiabilityPrerequisitesUnderArt9Paragraph2]

def publicCollegiateParticipationMeetsArt10 (publicBody relevantProfessionalOrPensionInterests
    workerParticipationRecognized employerParticipationRecognized : Bool) : Prop :=
  (publicBody = true ∧ relevantProfessionalOrPensionInterests = true) →
    (workerParticipationRecognized = true ∧ employerParticipationRecognized = true)

instance (publicBody relevant workers employers : Bool) :
    Decidable (publicCollegiateParticipationMeetsArt10 publicBody relevant workers employers) := by
  unfold publicCollegiateParticipationMeetsArt10
  infer_instance

theorem relevant_public_body_cannot_omit_employer_participation (workers : Bool) :
    ¬ publicCollegiateParticipationMeetsArt10 true true workers false := by
  simp [publicCollegiateParticipationMeetsArt10]

def companyRepresentationMeetsArt11 (employees : Nat) (representativeElectionGuaranteed exclusiveDirectUnderstandingPurpose : Bool) : Prop :=
  200 < employees → (representativeElectionGuaranteed = true ∧ exclusiveDirectUnderstandingPurpose = true)

instance (employees : Nat) (election purpose : Bool) : Decidable (companyRepresentationMeetsArt11 employees election purpose) := by
  unfold companyRepresentationMeetsArt11
  infer_instance

theorem above_two_hundred_requires_election_guarantee (employees : Nat) (election purpose : Bool)
    (above : 200 < employees) (met : companyRepresentationMeetsArt11 employees election purpose) : election = true :=
  (met above).1

theorem company_representative_does_not_waive_union_participation (employees : Nat) (election purpose : Bool) :
    ¬ (companyRepresentationMeetsArt11 employees election purpose ∧ collectiveNegotiationMeetsArt8VI false) := by
  simp [collectiveNegotiationMeetsArt8VI]

end Leis.Constitution
