import Std

/-!
Art. 5º XXVII–XXIX e XXXII. Garantias institucionais e recortes temporais.
Autoria, sucessão, titularidade, prazos legais e qualificações de proteção são
certificados externamente. Não são formalizadas as leis autoral, industrial
e consumerista integrais, nem se concedem registros ou patentes.
-/
namespace Leis.Constitution

structure AuthorEconomicRightsGuarantees where
  exclusiveUtilizationRightAssured : Bool
  exclusivePublicationRightAssured : Bool
  exclusiveReproductionRightAssured : Bool
  transmissibilityToHeirsWithinStatutoryTermAssured : Bool
  deriving DecidableEq, Repr

def AuthorEconomicRightsGuarantees.meetsArt5XXVII (rights : AuthorEconomicRightsGuarantees) : Prop :=
  rights.exclusiveUtilizationRightAssured = true ∧ rights.exclusivePublicationRightAssured = true ∧
  rights.exclusiveReproductionRightAssured = true ∧
  rights.transmissibilityToHeirsWithinStatutoryTermAssured = true

instance (rights : AuthorEconomicRightsGuarantees) : Decidable rights.meetsArt5XXVII := by
  unfold AuthorEconomicRightsGuarantees.meetsArt5XXVII; infer_instance

theorem publication_right_does_not_replace_reproduction_right (useRight inheritance : Bool) :
    ¬ (AuthorEconomicRightsGuarantees.mk useRight true false inheritance).meetsArt5XXVII := by
  simp [AuthorEconomicRightsGuarantees.meetsArt5XXVII]

structure HeirEconomicRightsWindow where
  successionToClaimedEconomicRightsEstablishedCertified : Bool
  applicableStatutoryTermCertified : Bool
  termStart : Nat
  firstInstantAfterStatutoryTerm : Nat
  termOrdered : termStart ≤ firstInstantAfterStatutoryTerm
  deriving DecidableEq, Repr

/-- Janela jurídica certificada da sucessão patrimonial. O último campo marca
    o primeiro instante sem a proteção temporal aqui modelada; não são anos
    fictícios e não se decide a duração dos direitos morais do autor. -/
def HeirEconomicRightsWindow.protectionEstablishedAt (window : HeirEconomicRightsWindow)
    (now : Nat) : Prop :=
  window.successionToClaimedEconomicRightsEstablishedCertified = true ∧
  window.applicableStatutoryTermCertified = true ∧ window.termStart ≤ now ∧
  now < window.firstInstantAfterStatutoryTerm

instance (window : HeirEconomicRightsWindow) (now : Nat) : Decidable (window.protectionEstablishedAt now) := by
  unfold HeirEconomicRightsWindow.protectionEstablishedAt; infer_instance

theorem inherited_economic_right_window_excludes_first_instant_after_term
    (window : HeirEconomicRightsWindow) :
    ¬ window.protectionEstablishedAt window.firstInstantAfterStatutoryTerm := by
  simp [HeirEconomicRightsWindow.protectionEstablishedAt]

theorem inherited_economic_right_window_excludes_before_start
    (window : HeirEconomicRightsWindow) (now : Nat) (before : now < window.termStart) :
    ¬ window.protectionEstablishedAt now := by
  unfold HeirEconomicRightsWindow.protectionEstablishedAt
  omega

theorem unestablished_succession_cannot_support_heir_economic_right_claim
    (window : HeirEconomicRightsWindow) (now : Nat)
    (unestablished : window.successionToClaimedEconomicRightsEstablishedCertified = false) :
    ¬ window.protectionEstablishedAt now := by
  intro h
  have := h.1
  simp_all

inductive ImageVoiceActivityContext where
  | sports
  | other
  deriving DecidableEq, Repr

structure CreativeParticipationProtection where
  individualParticipationInCollectiveWorksProtectedUnderLaw : Bool
  humanImageReproductionProtectedUnderLaw : Bool
  humanVoiceReproductionProtectedUnderLaw : Bool
  deriving DecidableEq, Repr

/-- XXVIII a: atividades desportivas estão incluídas, sem dispensa da proteção
    da voz ou da imagem. Não constitui autorização de reprodução. -/
def CreativeParticipationProtection.meetsArt5XXVIIIa (protection : CreativeParticipationProtection)
    (_activity : ImageVoiceActivityContext) : Prop :=
  protection.individualParticipationInCollectiveWorksProtectedUnderLaw = true ∧
  protection.humanImageReproductionProtectedUnderLaw = true ∧
  protection.humanVoiceReproductionProtectedUnderLaw = true

instance (protection : CreativeParticipationProtection) (activity : ImageVoiceActivityContext) :
    Decidable (protection.meetsArt5XXVIIIa activity) := by
  unfold CreativeParticipationProtection.meetsArt5XXVIIIa; infer_instance

theorem sports_context_does_not_remove_image_and_voice_guarantees
    (protection : CreativeParticipationProtection) :
    protection.meetsArt5XXVIIIa .sports ↔ protection.meetsArt5XXVIIIa .other := Iff.rfl

theorem sports_image_protection_does_not_replace_voice_protection (participation : Bool) :
    ¬ (CreativeParticipationProtection.mk participation true false).meetsArt5XXVIIIa .sports := by
  simp [CreativeParticipationProtection.meetsArt5XXVIIIa]

inductive EconomicExploitationOversightBeneficiary where
  | creator
  | interpreter
  | respectiveUnionRepresentation
  | respectiveAssociationRepresentation
  deriving DecidableEq, Repr

/-- XXVIII b: qualificação legal da obra e do titular/representante certificada;
    o direito de fiscalização não é autorização para explorar a obra alheia. -/
def economicExploitationOversightMeetsArt5XXVIIIb
    (_beneficiary : EconomicExploitationOversightBeneficiary)
    (legallyQualifiedBeneficiaryAndWorkCertified oversightRightAssured : Bool) : Prop :=
  legallyQualifiedBeneficiaryAndWorkCertified = true → oversightRightAssured = true

instance (beneficiary : EconomicExploitationOversightBeneficiary) (qualified assured : Bool) :
    Decidable (economicExploitationOversightMeetsArt5XXVIIIb beneficiary qualified assured) := by
  unfold economicExploitationOversightMeetsArt5XXVIIIb; infer_instance

theorem qualified_interpreter_cannot_be_denied_exploitation_oversight :
    ¬ economicExploitationOversightMeetsArt5XXVIIIb .interpreter true false := by decide

structure IndustrialPropertyPolicy where
  inventorsTemporaryPrivilegeAssuredUnderLawCertified : Bool
  industrialCreationsProtectionAssured : Bool
  trademarkOwnershipProtectionAssured : Bool
  companyNamesProtectionAssured : Bool
  otherDistinctiveSignsProtectionAssured : Bool
  socialInterestConsideredCertified : Bool
  technologicalDevelopmentPursuedCertified : Bool
  economicDevelopmentPursuedCertified : Bool
  deriving DecidableEq, Repr

/-- XXIX: objetivos perseguidos não são afirmações de resultados alcançados.
    Temporariedade do privilégio de invento não impõe o mesmo termo a marcas. -/
def IndustrialPropertyPolicy.meetsArt5XXIX (policy : IndustrialPropertyPolicy) : Prop :=
  policy.inventorsTemporaryPrivilegeAssuredUnderLawCertified = true ∧
  policy.industrialCreationsProtectionAssured = true ∧ policy.trademarkOwnershipProtectionAssured = true ∧
  policy.companyNamesProtectionAssured = true ∧ policy.otherDistinctiveSignsProtectionAssured = true ∧
  policy.socialInterestConsideredCertified = true ∧ policy.technologicalDevelopmentPursuedCertified = true ∧
  policy.economicDevelopmentPursuedCertified = true

instance (policy : IndustrialPropertyPolicy) : Decidable policy.meetsArt5XXIX := by
  unfold IndustrialPropertyPolicy.meetsArt5XXIX; infer_instance

theorem industrial_policy_cannot_omit_social_interest (policy : IndustrialPropertyPolicy)
    (omitted : policy.socialInterestConsideredCertified = false) : ¬ policy.meetsArt5XXIX := by
  intro h
  have := h.2.2.2.2.2.1
  simp_all

structure IndustrialInventionPrivilege where
  qualifiedInventionAndLawfulGrantCertified : Bool
  lawfulTermCertified : Bool
  termStart : Nat
  expiresAt : Option Nat
  deriving DecidableEq, Repr

/-- Recorte de privilégio temporário de invento com duração positiva certificada.
    `none` significa pretensão de duração ilimitada, não simples dado ausente.
    A duração específica e os efeitos de nulidade/caducidade são externos. -/
def IndustrialInventionPrivilege.meetsSpecifiedArt5XXIXTemporaryRequirement
    (privilege : IndustrialInventionPrivilege) : Prop :=
  privilege.qualifiedInventionAndLawfulGrantCertified = true ∧ privilege.lawfulTermCertified = true ∧
  match privilege.expiresAt with
  | none => False
  | some expiry => privilege.termStart < expiry

instance (privilege : IndustrialInventionPrivilege) :
    Decidable privilege.meetsSpecifiedArt5XXIXTemporaryRequirement := by
  unfold IndustrialInventionPrivilege.meetsSpecifiedArt5XXIXTemporaryRequirement
  cases privilege.expiresAt <;> infer_instance

theorem unlimited_industrial_invention_privilege_fails_temporary_requirement
    (qualified lawfulTerm : Bool) (start : Nat) :
    ¬ (IndustrialInventionPrivilege.mk qualified lawfulTerm start none).meetsSpecifiedArt5XXIXTemporaryRequirement := by
  simp [IndustrialInventionPrivilege.meetsSpecifiedArt5XXIXTemporaryRequirement]

theorem industrial_invention_temporary_privilege_has_finite_end
    (privilege : IndustrialInventionPrivilege) (h : privilege.meetsSpecifiedArt5XXIXTemporaryRequirement) :
    ∃ expiry, privilege.expiresAt = some expiry ∧ privilege.termStart < expiry := by
  cases expiryCase : privilege.expiresAt with
  | none => simp [IndustrialInventionPrivilege.meetsSpecifiedArt5XXIXTemporaryRequirement, expiryCase] at h
  | some expiry =>
    refine ⟨expiry, rfl, ?_⟩
    simpa [expiryCase] using h.2.2

def consumerDefensePromotionMeetsArt5XXXII
    (statePromotesConsumerDefense formPrescribedByLawCertified : Bool) : Prop :=
  statePromotesConsumerDefense = true ∧ formPrescribedByLawCertified = true

instance (promotion law : Bool) : Decidable (consumerDefensePromotionMeetsArt5XXXII promotion law) := by
  unfold consumerDefensePromotionMeetsArt5XXXII; infer_instance

theorem legal_form_alone_does_not_replace_state_consumer_defense_promotion :
    ¬ consumerDefensePromotionMeetsArt5XXXII false true := by decide

end Leis.Constitution
