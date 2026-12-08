import Leis.Constitution.LawInitiative

/-!
Art. 37 XIX–XX: efeitos legais e constituição de entidades. Natureza jurídica,
especificidade, escopo e eficácia são certificados, ligados ao texto promulgado
de um histórico federal. Não se verifica integralmente a constituição societária.
-/
namespace Leis.Constitution

inductive AdministrativeEntityForm where
  | autarchyIncludingAutarchicFoundation
  | publicEnterprise
  | mixedEconomyCompany
  | privateLawPublicFoundation
  deriving DecidableEq, Repr

inductive AdministrativeLegislativeEffect where
  | createAutarchy (entity : Nat)
  | authorizeInstitution (entity : Nat) (form : AdministrativeEntityForm)
  | authorizeSubsidiariesOf (parent : Nat)
  | authorizePrivateParticipationOf (parent : Nat)
  deriving DecidableEq, Repr

structure FederalAdministrativeStatute where
  configuration : BillConfiguration
  originalText : String
  promulgatedState : BillState
  history : IntroducedBillHistory 27 configuration originalText promulgatedState
  promulgated : promulgatedState.stage = .promulgated
  effectivenessAndOtherFormationRequirementsCertified : Bool
  effectsFaithfullyExtractedFromPromulgatedTextCertified : Bool
  specificLawForEntityInstitutionCertified : Bool
  effects : List AdministrativeLegislativeEffect

def FederalAdministrativeStatute.effectiveAuthority (law : FederalAdministrativeStatute) : Prop :=
  law.effectivenessAndOtherFormationRequirementsCertified = true ∧
  law.effectsFaithfullyExtractedFromPromulgatedTextCertified = true

def FederalAdministrativeStatute.specificInstitutionAuthority (law : FederalAdministrativeStatute) : Prop :=
  law.effectiveAuthority ∧ law.specificLawForEntityInstitutionCertified = true

instance (law : FederalAdministrativeStatute) : Decidable law.effectiveAuthority := by
  unfold FederalAdministrativeStatute.effectiveAuthority; infer_instance
instance (law : FederalAdministrativeStatute) : Decidable law.specificInstitutionAuthority := by
  unfold FederalAdministrativeStatute.specificInstitutionAuthority; infer_instance

theorem federal_administrative_statute_text_approved_by_both_houses (law : FederalAdministrativeStatute) :
    law.promulgatedState.sameTextApprovedByBoth :=
  introduced_promulgated_bill_preserves_bicameral_approval law.configuration law.originalText
    law.promulgatedState law.history law.promulgated

def FederalAdministrativeStatute.supportsEntityInstitution (law : FederalAdministrativeStatute)
    (form : AdministrativeEntityForm) (entity : Nat) : Prop :=
  match form with
  | .autarchyIncludingAutarchicFoundation => .createAutarchy entity ∈ law.effects
  | _ => .authorizeInstitution entity form ∈ law.effects

instance (law : FederalAdministrativeStatute) (form : AdministrativeEntityForm) (entity : Nat) :
    Decidable (law.supportsEntityInstitution form entity) := by
  unfold FederalAdministrativeStatute.supportsEntityInstitution; cases form <;> infer_instance

inductive FoundationAreaInstrument where
  | complementaryLaw
  | preconstitutionalLegislationReceivedWithComplementaryForce
  | ordinaryLawWithoutComplementaryForce
  | other
  deriving DecidableEq, Repr

structure FoundationActivityAreaFramework where
  instrument : FoundationAreaInstrument
  legallyEffectiveAndApplicableCertified : Bool
  proposedFoundationActivityCoveredCertified : Bool
  deriving DecidableEq, Repr

def FoundationActivityAreaFramework.meetsArt37XIXAreaRequirement (framework : FoundationActivityAreaFramework) : Prop :=
  (framework.instrument = .complementaryLaw ∨
    framework.instrument = .preconstitutionalLegislationReceivedWithComplementaryForce) ∧
  framework.legallyEffectiveAndApplicableCertified = true ∧ framework.proposedFoundationActivityCoveredCertified = true

instance (framework : FoundationActivityAreaFramework) : Decidable framework.meetsArt37XIXAreaRequirement := by
  unfold FoundationActivityAreaFramework.meetsArt37XIXAreaRequirement; infer_instance

def foundationAreaRequirementForInstitution (form : AdministrativeEntityForm)
    (framework : Option FoundationActivityAreaFramework) : Prop :=
  if form = .privateLawPublicFoundation then
    match framework with
    | some area => area.meetsArt37XIXAreaRequirement
    | none => False
  else True

instance (form : AdministrativeEntityForm) (framework : Option FoundationActivityAreaFramework) :
    Decidable (foundationAreaRequirementForInstitution form framework) := by
  unfold foundationAreaRequirementForInstitution
  split <;> cases framework <;> infer_instance

theorem ordinary_law_alone_does_not_meet_foundation_area_complementary_requirement
    (effective covered : Bool) :
    ¬ (FoundationActivityAreaFramework.mk .ordinaryLawWithoutComplementaryForce effective covered).meetsArt37XIXAreaRequirement := by
  simp [FoundationActivityAreaFramework.meetsArt37XIXAreaRequirement]

theorem private_foundation_institution_requires_area_framework :
    ¬ foundationAreaRequirementForInstitution .privateLawPublicFoundation none := by decide

inductive AdministrativeEntityCreationPhase where
  | absent
  | institutionAuthorized
  | legalPersonConstituted
  deriving DecidableEq, Repr

inductive AdministrativeEntityCreationStep (form : AdministrativeEntityForm) (entity : Nat) :
    AdministrativeEntityCreationPhase → AdministrativeEntityCreationPhase → Prop where
  | createAutarchy (law : FederalAdministrativeStatute)
      (autarchic : form = .autarchyIncludingAutarchicFoundation)
      (authority : law.specificInstitutionAuthority) (effect : law.supportsEntityInstitution form entity) :
      AdministrativeEntityCreationStep form entity .absent .legalPersonConstituted
  | authorizePrivateInstitution (law : FederalAdministrativeStatute)
      (privateForm : form ≠ .autarchyIncludingAutarchicFoundation)
      (authority : law.specificInstitutionAuthority) (effect : law.supportsEntityInstitution form entity) :
      AdministrativeEntityCreationStep form entity .absent .institutionAuthorized
  | constituteAuthorizedPrivateEntity (privateForm : form ≠ .autarchyIncludingAutarchicFoundation)
      (constitutiveActsAndRequiredRegistrationCompletedCertified : Bool)
      (completed : constitutiveActsAndRequiredRegistrationCompletedCertified = true)
      (area : Option FoundationActivityAreaFramework) (areaMet : foundationAreaRequirementForInstitution form area) :
      AdministrativeEntityCreationStep form entity .institutionAuthorized .legalPersonConstituted

inductive AdministrativeEntityCreationReachable (form : AdministrativeEntityForm) (entity : Nat) :
    AdministrativeEntityCreationPhase → Prop where
  | initial : AdministrativeEntityCreationReachable form entity .absent
  | advance {before after : AdministrativeEntityCreationPhase}
      (history : AdministrativeEntityCreationReachable form entity before)
      (step : AdministrativeEntityCreationStep form entity before after) :
      AdministrativeEntityCreationReachable form entity after

theorem administrative_entity_history_retains_specific_legislative_basis
    (form : AdministrativeEntityForm) (entity : Nat) (phase : AdministrativeEntityCreationPhase)
    (history : AdministrativeEntityCreationReachable form entity phase) (started : phase ≠ .absent) :
    ∃ law : FederalAdministrativeStatute, law.specificInstitutionAuthority ∧ law.supportsEntityInstitution form entity := by
  induction history with
  | initial => exact False.elim (started rfl)
  | advance history step ih =>
    cases step with
    | createAutarchy law autarchic authority effect => exact ⟨law, authority, effect⟩
    | authorizePrivateInstitution law privateForm authority effect => exact ⟨law, authority, effect⟩
    | constituteAuthorizedPrivateEntity privateForm completedFlag completed area areaMet => exact ih (by decide)

theorem private_entity_authorization_not_direct_constitution
    (form : AdministrativeEntityForm) (entity : Nat)
    (privateForm : form ≠ .autarchyIncludingAutarchicFoundation) :
    ¬ AdministrativeEntityCreationStep form entity .absent .legalPersonConstituted := by
  intro step
  cases step with
  | createAutarchy law autarchic authority effect => exact privateForm autarchic

theorem constituted_entity_legislative_basis_has_bicameral_text
    (form : AdministrativeEntityForm) (entity : Nat)
    (history : AdministrativeEntityCreationReachable form entity .legalPersonConstituted) :
    ∃ law : FederalAdministrativeStatute, law.specificInstitutionAuthority ∧
      law.supportsEntityInstitution form entity ∧ law.promulgatedState.sameTextApprovedByBoth := by
  obtain ⟨law, authority, effect⟩ := administrative_entity_history_retains_specific_legislative_basis
    form entity .legalPersonConstituted history (by decide)
  exact ⟨law, authority, effect, federal_administrative_statute_text_approved_by_both_houses law⟩

theorem constituted_entity_has_no_creation_successor (form : AdministrativeEntityForm) (entity : Nat)
    (after : AdministrativeEntityCreationPhase) :
    ¬ AdministrativeEntityCreationStep form entity .legalPersonConstituted after := by
  intro step; cases step

inductive IndirectAdministrationExpansion where
  | subsidiaryCreation
  | privateCompanyParticipation
  deriving DecidableEq, Repr

/-- XX: a general parental-law authorization may cover a concretely qualified case.
    The target must actually lie within its legally extracted material scope. -/
def expansionAuthorityMeetsArt37XX (law : FederalAdministrativeStatute)
    (operation : IndirectAdministrationExpansion) (parent : Nat)
    (parentEntityUnderXIXCertified proposedCaseWithinLegislativeAuthorizationScopeCertified : Bool) : Prop :=
  law.effectiveAuthority ∧ parentEntityUnderXIXCertified = true ∧
  proposedCaseWithinLegislativeAuthorizationScopeCertified = true ∧
  (match operation with
  | .subsidiaryCreation => .authorizeSubsidiariesOf parent ∈ law.effects
  | .privateCompanyParticipation => .authorizePrivateParticipationOf parent ∈ law.effects)

instance (law : FederalAdministrativeStatute) (operation : IndirectAdministrationExpansion)
    (parent : Nat) (qualified covered : Bool) :
    Decidable (expansionAuthorityMeetsArt37XX law operation parent qualified covered) := by
  unfold expansionAuthorityMeetsArt37XX; cases operation <;> infer_instance

theorem subsidiary_authority_requires_matching_parent_effect (law : FederalAdministrativeStatute)
    (parent : Nat) (qualified covered : Bool)
    (h : expansionAuthorityMeetsArt37XX law .subsidiaryCreation parent qualified covered) :
    .authorizeSubsidiariesOf parent ∈ law.effects := h.2.2.2

theorem creation_of_parent_not_itself_subsidiary_authorization (law : FederalAdministrativeStatute)
    (parent : Nat) (onlyParentCreation : law.effects = [.createAutarchy parent]) :
    ¬ expansionAuthorityMeetsArt37XX law .subsidiaryCreation parent true true := by
  simp [expansionAuthorityMeetsArt37XX, onlyParentCreation]

end Leis.Constitution
