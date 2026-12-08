import Leis.Constitution.FundamentalRights

/-!
Art. 5º LXVIII–LXXIV, LXXVI–LXXVII e distinção do XXI.
Recortes constitucionais, não algoritmos de admissibilidade processual completa.
As qualificações de direitos, atos e sujeitos são certificadas externamente.
-/
namespace Leis.Constitution

structure HabeasCorpusIssue where
  locomotionLibertyAffected : Bool
  actualCoercion : Bool
  threatenedCoercion : Bool
  illegality : Bool
  abuseOfPower : Bool
  deriving DecidableEq, Repr

/-- LXVIII: tutela repressiva ou preventiva. Não se exige coator estatal. -/
def HabeasCorpusIssue.meetsArt5LXVIII (issue : HabeasCorpusIssue) : Prop :=
  issue.locomotionLibertyAffected = true ∧
  (issue.actualCoercion = true ∨ issue.threatenedCoercion = true) ∧
  (issue.illegality = true ∨ issue.abuseOfPower = true)

instance (issue : HabeasCorpusIssue) : Decidable issue.meetsArt5LXVIII := by
  unfold HabeasCorpusIssue.meetsArt5LXVIII; infer_instance

theorem threatened_locomotion_coercion_suffices_for_HC (actual abuse : Bool) :
    (HabeasCorpusIssue.mk true actual true true abuse).meetsArt5LXVIII := by
  simp [HabeasCorpusIssue.meetsArt5LXVIII]

theorem HC_requires_locomotion_scope (actual threat illegal abuse : Bool) :
    ¬ (HabeasCorpusIssue.mk false actual threat illegal abuse).meetsArt5LXVIII := by
  simp [HabeasCorpusIssue.meetsArt5LXVIII]

inductive HabeasDataPurpose where
  | knowledge
  | rectification
  deriving DecidableEq, Repr

structure HabeasDataIssue where
  purpose : HabeasDataPurpose
  informationAboutPetitioner : Bool
  governmentDatabase : Bool
  publicCharacterDatabase : Bool
  prefersConfidentialJudicialOrAdministrativeRectification : Bool
  deriving DecidableEq, Repr

/-- LXXII: a preferência alternativa é relevante à retificação, não à consulta.
    Resistência administrativa e outros requisitos legais ficam fora deste recorte. -/
def HabeasDataIssue.meetsArt5LXXII (issue : HabeasDataIssue) : Prop :=
  issue.informationAboutPetitioner = true ∧
  (issue.governmentDatabase = true ∨ issue.publicCharacterDatabase = true) ∧
  match issue.purpose with
  | .knowledge => True
  | .rectification => issue.prefersConfidentialJudicialOrAdministrativeRectification = false

instance (issue : HabeasDataIssue) : Decidable issue.meetsArt5LXXII := by
  unfold HabeasDataIssue.meetsArt5LXXII
  cases issue.purpose <;> infer_instance

theorem HD_does_not_cover_only_third_party_information (purpose : HabeasDataPurpose)
    (government publicCharacter preference : Bool) :
    ¬ (HabeasDataIssue.mk purpose false government publicCharacter preference).meetsArt5LXXII := by
  simp [HabeasDataIssue.meetsArt5LXXII]

theorem private_nonpublic_database_outside_HD_clause (purpose : HabeasDataPurpose)
    (own preference : Bool) :
    ¬ (HabeasDataIssue.mk purpose own false false preference).meetsArt5LXXII := by
  simp [HabeasDataIssue.meetsArt5LXXII]

inductive SecurityWritRespondent where
  | publicAuthority
  | legalEntityAgentExercisingPublicFunctions
  | other
  deriving DecidableEq, Repr

structure SecurityWritIssue where
  clearAndCertainRightCertified : Bool
  legallyCoveredByHabeasCorpus : Bool
  legallyCoveredByHabeasData : Bool
  illegality : Bool
  abuseOfPower : Bool
  respondent : SecurityWritRespondent
  deriving DecidableEq, Repr

/-- LXIX: a exclusão refere-se ao âmbito jurídico de HC/HD, não ao mero
    insucesso de uma ação. O predicado não prova liquidez e certeza dos fatos. -/
def SecurityWritIssue.meetsArt5LXIX (issue : SecurityWritIssue) : Prop :=
  issue.clearAndCertainRightCertified = true ∧
  issue.legallyCoveredByHabeasCorpus = false ∧
  issue.legallyCoveredByHabeasData = false ∧
  (issue.illegality = true ∨ issue.abuseOfPower = true) ∧
  issue.respondent ≠ .other

instance (issue : SecurityWritIssue) : Decidable issue.meetsArt5LXIX := by
  unfold SecurityWritIssue.meetsArt5LXIX; infer_instance

theorem HC_coverage_excludes_security_writ (issue : SecurityWritIssue)
    (covered : issue.legallyCoveredByHabeasCorpus = true) : ¬ issue.meetsArt5LXIX := by
  intro h; have := h.2.1; simp_all

theorem HD_coverage_excludes_security_writ (issue : SecurityWritIssue)
    (covered : issue.legallyCoveredByHabeasData = true) : ¬ issue.meetsArt5LXIX := by
  intro h; have := h.2.2.1; simp_all

inductive CollectiveSecurityWritEntity where
  | politicalParty (representedInChamber representedInSenate : Bool)
  | union (qualifiedOrganizationCertified : Bool)
  | classEntity (qualifiedOrganizationCertified : Bool)
  | association (legallyConstituted operatingAtLeastOneYearCertified : Bool)
  deriving DecidableEq, Repr

/-- LXX: representação em uma das Casas basta para o recorte partidário.
    O prazo de um ano é aplicado à associação. Qualificações das demais
    organizações e pertinência do objeto continuam certificadas. -/
def CollectiveSecurityWritEntity.hasConstitutionalStanding
    (entity : CollectiveSecurityWritEntity) (defendsMembersOrAssociates : Bool) : Prop :=
  match entity with
  | .politicalParty chamber senate => chamber = true ∨ senate = true
  | .union qualified | .classEntity qualified =>
    qualified = true ∧ defendsMembersOrAssociates = true
  | .association legal oneYear =>
    legal = true ∧ oneYear = true ∧ defendsMembersOrAssociates = true

instance (entity : CollectiveSecurityWritEntity) (members : Bool) :
    Decidable (entity.hasConstitutionalStanding members) := by
  unfold CollectiveSecurityWritEntity.hasConstitutionalStanding
  cases entity <;> infer_instance

/-- A autorização especial e a abrangência de toda a categoria não são
    requisitos adicionais (Súmulas 629/630). Pertinência jurídica é certificada,
    inclusive nas demandas de partidos; não é deduzida de representação parlamentar. -/
def collectiveSecurityWritMeetsModeledConditions (entity : CollectiveSecurityWritEntity)
    (issue : SecurityWritIssue) (defendsMembersOrAssociates objectScopeCertified
      _individualAuthorization _coversEntireCategory : Bool) : Prop :=
  entity.hasConstitutionalStanding defendsMembersOrAssociates ∧
  objectScopeCertified = true ∧ issue.meetsArt5LXIX

instance (entity : CollectiveSecurityWritEntity) (issue : SecurityWritIssue)
    (members scope authorization entire : Bool) :
    Decidable (collectiveSecurityWritMeetsModeledConditions entity issue members scope
      authorization entire) := by
  unfold collectiveSecurityWritMeetsModeledConditions; infer_instance

/-- XXI: representação associativa geral, distinta da substituição no MSC. -/
def generalAssociationalRepresentationMeetsArt5XXI
    (associationQualified expressAuthorizationCertified : Bool) : Prop :=
  associationQualified = true ∧ expressAuthorizationCertified = true

instance (qualified authorization : Bool) :
    Decidable (generalAssociationalRepresentationMeetsArt5XXI qualified authorization) := by
  unfold generalAssociationalRepresentationMeetsArt5XXI; infer_instance

theorem collective_security_writ_independent_of_member_authorization
    (entity : CollectiveSecurityWritEntity) (issue : SecurityWritIssue)
    (members scope entire : Bool) :
    collectiveSecurityWritMeetsModeledConditions entity issue members scope true entire ↔
    collectiveSecurityWritMeetsModeledConditions entity issue members scope false entire := Iff.rfl

theorem collective_security_writ_can_protect_subset
    (entity : CollectiveSecurityWritEntity) (issue : SecurityWritIssue)
    (members scope authorization : Bool) :
    collectiveSecurityWritMeetsModeledConditions entity issue members scope authorization true ↔
    collectiveSecurityWritMeetsModeledConditions entity issue members scope authorization false := Iff.rfl

theorem association_under_one_year_lacks_collective_writ_standing (legal members : Bool) :
    ¬ (CollectiveSecurityWritEntity.association legal false).hasConstitutionalStanding members := by
  simp [CollectiveSecurityWritEntity.hasConstitutionalStanding]

theorem general_associational_representation_needs_express_authorization (qualified : Bool) :
    ¬ generalAssociationalRepresentationMeetsArt5XXI qualified false := by
  simp [generalAssociationalRepresentationMeetsArt5XXI]

inductive InjunctionProtectedExercise where
  | constitutionalRightOrLiberty
  | nationalityPrerogative
  | sovereigntyPrerogative
  | citizenshipPrerogative
  | other
  deriving DecidableEq, Repr

/-- LXXI: nexo causal certificado entre omissão regulamentar e inviabilidade. -/
def injunctionWritMeetsArt5LXXI (exercise : InjunctionProtectedExercise)
    (missingRegulatoryNorm resultingExerciseInviabilityCertified : Bool) : Prop :=
  exercise ≠ .other ∧ missingRegulatoryNorm = true ∧
  resultingExerciseInviabilityCertified = true

instance (exercise : InjunctionProtectedExercise) (missing inviability : Bool) :
    Decidable (injunctionWritMeetsArt5LXXI exercise missing inviability) := by
  unfold injunctionWritMeetsArt5LXXI; infer_instance

theorem missing_norm_alone_insufficient_for_injunction (exercise : InjunctionProtectedExercise) :
    ¬ injunctionWritMeetsArt5LXXI exercise true false := by
  simp [injunctionWritMeetsArt5LXXI]

inductive PopularActionProtectedInterest where
  | publicOrStateParticipatedEntityProperty
  | administrativeMorality
  | environment
  | historicalAndCulturalHeritage
  | other
  deriving DecidableEq, Repr

structure PopularActionIssue where
  citizenStandingCertified : Bool
  seeksAnnulment : Bool
  harmfulActCertified : Bool
  interest : PopularActionProtectedInterest
  deriving DecidableEq, Repr

def PopularActionIssue.meetsArt5LXXIII (issue : PopularActionIssue) : Prop :=
  issue.citizenStandingCertified = true ∧ issue.seeksAnnulment = true ∧
  issue.harmfulActCertified = true ∧ issue.interest ≠ .other

instance (issue : PopularActionIssue) : Decidable issue.meetsArt5LXXIII := by
  unfold PopularActionIssue.meetsArt5LXXIII; infer_instance

theorem popular_action_requires_citizen_standing (issue : PopularActionIssue)
    (h : issue.meetsArt5LXXIII) : issue.citizenStandingCertified = true := h.1

/-- Garantia constitucional específica; sua ausência não determina cobrança.
    Na ação popular, má-fé comprovada afasta esta isenção, não a legitimidade. -/
inductive ConstitutionalFeeAct where
  | habeasCorpus
  | habeasData
  | popularAction
  | birthRegistration
  | deathCertificate
  | necessaryCitizenshipAct
  | other
  deriving DecidableEq, Repr

def feeExemptionGuaranteedByArt5 (act : ConstitutionalFeeAct)
    (recognizedPoorUnderLaw establishedPopularActionBadFaith citizenshipActUnderLaw : Bool) : Prop :=
  match act with
  | .habeasCorpus | .habeasData => True
  | .popularAction => establishedPopularActionBadFaith = false
  | .birthRegistration | .deathCertificate => recognizedPoorUnderLaw = true
  | .necessaryCitizenshipAct => citizenshipActUnderLaw = true
  | .other => False

instance (act : ConstitutionalFeeAct) (poor badFaith citizenship : Bool) :
    Decidable (feeExemptionGuaranteedByArt5 act poor badFaith citizenship) := by
  cases act <;> unfold feeExemptionGuaranteedByArt5 <;> infer_instance

def integralFreeLegalAssistanceGuaranteedByArt5LXXIV (resourceInsufficiencyProven : Bool) : Prop :=
  resourceInsufficiencyProven = true

instance (proven : Bool) : Decidable (integralFreeLegalAssistanceGuaranteedByArt5LXXIV proven) := by
  unfold integralFreeLegalAssistanceGuaranteedByArt5LXXIV; infer_instance

theorem HC_free_without_resource_insufficiency_proof (badFaith citizenship : Bool) :
    feeExemptionGuaranteedByArt5 .habeasCorpus false badFaith citizenship := by trivial

theorem HD_free_without_resource_insufficiency_proof (badFaith citizenship : Bool) :
    feeExemptionGuaranteedByArt5 .habeasData false badFaith citizenship := by trivial

theorem popular_action_bad_faith_removes_specific_fee_exemption (poor citizenship : Bool) :
    ¬ feeExemptionGuaranteedByArt5 .popularAction poor true citizenship := by
  simp [feeExemptionGuaranteedByArt5]

end Leis.Constitution
