import Leis.Constitution.ProceduralGuarantees

/-!
Art. 5º caput, I e §§ 1º, 2º e 4º. Garantias institucionais e condições
necessárias, com qualificações jurídicas externas. O § 3º tem protocolo
parlamentar próprio em HumanRightsTreaties.lean.
-/
namespace Leis.Constitution

inductive Art5CoreRight where
  | life
  | liberty
  | equality
  | security
  | property
  deriving DecidableEq, Repr

def art5CoreRights : List Art5CoreRight := [.life, .liberty, .equality, .security, .property]

theorem art5_core_rights_catalogue_complete (right : Art5CoreRight) : right ∈ art5CoreRights := by
  cases right <;> decide

structure Art5InstitutionalProtection where
  equalityBeforeLawRecognized : Bool
  constitutionallyUnjustifiedDiscriminationCertified : Bool
  coreRightProtected : Art5CoreRight → Bool

def Art5InstitutionalProtection.meetsCaput (protection : Art5InstitutionalProtection) : Prop :=
  protection.equalityBeforeLawRecognized = true ∧
  protection.constitutionallyUnjustifiedDiscriminationCertified = false ∧
  ∀ right ∈ art5CoreRights, protection.coreRightProtected right = true

instance (protection : Art5InstitutionalProtection) : Decidable protection.meetsCaput := by
  unfold Art5InstitutionalProtection.meetsCaput; infer_instance

theorem art5_caput_guarantees_each_catalogued_right (protection : Art5InstitutionalProtection)
    (h : protection.meetsCaput) (right : Art5CoreRight) : protection.coreRightProtected right = true :=
  h.2.2 right (art5_core_rights_catalogue_complete right)

structure Art5PersonScopeFacts where
  brazilianCertified : Bool
  foreignResidentInBrazilCertified : Bool
  otherApplicableFundamentalProtectionScopeCertified : Bool
  deriving DecidableEq, Repr

/-- Brasileiros e estrangeiros residentes aparecem no caput; a formulação não
    é usada para excluir automaticamente outros titulares de direitos fundamentais. -/
def Art5PersonScopeFacts.protectionScopeEstablished (facts : Art5PersonScopeFacts) : Prop :=
  facts.brazilianCertified = true ∨ facts.foreignResidentInBrazilCertified = true ∨
  facts.otherApplicableFundamentalProtectionScopeCertified = true

instance (facts : Art5PersonScopeFacts) : Decidable facts.protectionScopeEstablished := by
  unfold Art5PersonScopeFacts.protectionScopeEstablished; infer_instance

theorem nonresident_foreigner_can_have_established_fundamental_protection_scope :
    (Art5PersonScopeFacts.mk false false true).protectionScopeEstablished := by decide

def art5PersonProtectionEstablished (facts : Art5PersonScopeFacts)
    (protection : Art5InstitutionalProtection) : Prop :=
  facts.protectionScopeEstablished ∧ protection.meetsCaput

instance (facts : Art5PersonScopeFacts) (protection : Art5InstitutionalProtection) :
    Decidable (art5PersonProtectionEstablished facts protection) := by
  unfold art5PersonProtectionEstablished; infer_instance

theorem established_person_protection_includes_every_core_right
    (facts : Art5PersonScopeFacts) (protection : Art5InstitutionalProtection)
    (h : art5PersonProtectionEstablished facts protection) (right : Art5CoreRight) :
    protection.coreRightProtected right = true :=
  art5_caput_guarantees_each_catalogued_right protection h.2 right

structure SexEqualityTreatment where
  differentRightsTreatmentBetweenMenAndWomen : Bool
  differentObligationsTreatmentBetweenMenAndWomen : Bool
  rightsDistinctionConstitutionallyJustifiedCertified : Bool
  obligationsDistinctionConstitutionallyJustifiedCertified : Bool
  deriving DecidableEq, Repr

/-- I: distinção constitucionalmente justificada não é equiparada a discriminação
    arbitrária. O modelo não verifica a justificativa por simples existência de lei. -/
def SexEqualityTreatment.meetsArt5I (treatment : SexEqualityTreatment) : Prop :=
  (treatment.differentRightsTreatmentBetweenMenAndWomen = true →
    treatment.rightsDistinctionConstitutionallyJustifiedCertified = true) ∧
  (treatment.differentObligationsTreatmentBetweenMenAndWomen = true →
    treatment.obligationsDistinctionConstitutionallyJustifiedCertified = true)

instance (treatment : SexEqualityTreatment) : Decidable treatment.meetsArt5I := by
  unfold SexEqualityTreatment.meetsArt5I; infer_instance

theorem equality_in_rights_does_not_excuse_unjustified_unequal_obligations :
    ¬ (SexEqualityTreatment.mk false true false false).meetsArt5I := by decide

structure FundamentalNormApplication where
  definesFundamentalRightsOrGuaranteesCertified : Bool
  immediateApplicabilityRecognized : Bool
  regulationNeededForSomeEffectsCertified : Bool
  deriving DecidableEq, Repr

def FundamentalNormApplication.meetsArt5Paragraph1 (application : FundamentalNormApplication) : Prop :=
  application.definesFundamentalRightsOrGuaranteesCertified = true →
    application.immediateApplicabilityRecognized = true

instance (application : FundamentalNormApplication) : Decidable application.meetsArt5Paragraph1 := by
  unfold FundamentalNormApplication.meetsArt5Paragraph1; infer_instance

theorem immediate_applicability_compatible_with_need_for_regulation :
    (FundamentalNormApplication.mk true true true).meetsArt5Paragraph1 := by decide

theorem need_for_regulation_does_not_remove_immediate_applicability_requirement :
    ¬ (FundamentalNormApplication.mk true false true).meetsArt5Paragraph1 := by decide

inductive FundamentalRightSource where
  | expressConstitutionalText
  | constitutionalRegime
  | constitutionalPrinciples
  | internationalTreaty (brazilIsPartyCertified : Bool)
  deriving DecidableEq, Repr

structure OpenCatalogueRightClaim where
  source : FundamentalRightSource
  fundamentalRightDerivedFromSourceCertified : Bool
  deriving DecidableEq, Repr

/-- § 2º: a condição de parte do tratado é independente da certificação de
    derivação. Não se atribui equivalência de emenda sem o rito do § 3º. -/
def OpenCatalogueRightClaim.qualifiedForArt5Paragraph2 (claim : OpenCatalogueRightClaim) : Prop :=
  claim.fundamentalRightDerivedFromSourceCertified = true ∧
  match claim.source with
  | .internationalTreaty party => party = true
  | _ => True

instance (claim : OpenCatalogueRightClaim) : Decidable claim.qualifiedForArt5Paragraph2 := by
  unfold OpenCatalogueRightClaim.qualifiedForArt5Paragraph2
  cases claim.source <;> infer_instance

def openCatalogueTreatmentMeetsArt5Paragraph2 (claim : OpenCatalogueRightClaim)
    (excludedSolelyBecauseNotExpresslyWrittenInConstitution : Bool) : Prop :=
  claim.qualifiedForArt5Paragraph2 → excludedSolelyBecauseNotExpresslyWrittenInConstitution = false

instance (claim : OpenCatalogueRightClaim) (excluded : Bool) :
    Decidable (openCatalogueTreatmentMeetsArt5Paragraph2 claim excluded) := by
  unfold openCatalogueTreatmentMeetsArt5Paragraph2; infer_instance

theorem principle_derived_fundamental_right_cannot_be_excluded_solely_for_not_being_written :
    ¬ openCatalogueTreatmentMeetsArt5Paragraph2 ⟨.constitutionalPrinciples, true⟩ true := by decide

theorem treaty_not_binding_brazil_does_not_establish_this_open_catalogue_basis :
    ¬ (OpenCatalogueRightClaim.mk (.internationalTreaty false) true).qualifiedForArt5Paragraph2 := by decide

structure InternationalCriminalCourtRecognition where
  institutionIsInternationalCriminalCourtCertified : Bool
  brazilAdheredToItsCreationCertified : Bool
  submissionToJurisdictionRecognized : Bool
  deriving DecidableEq, Repr

/-- § 4º: reconhecimento de submissão à jurisdição, não decisão de competência,
    admissibilidade, entrega ou cumprimento de mandado em um caso concreto. -/
def InternationalCriminalCourtRecognition.meetsArt5Paragraph4
    (recognition : InternationalCriminalCourtRecognition) : Prop :=
  (recognition.institutionIsInternationalCriminalCourtCertified = true ∧
    recognition.brazilAdheredToItsCreationCertified = true) →
      recognition.submissionToJurisdictionRecognized = true

instance (recognition : InternationalCriminalCourtRecognition) : Decidable recognition.meetsArt5Paragraph4 := by
  unfold InternationalCriminalCourtRecognition.meetsArt5Paragraph4; infer_instance

theorem ICC_jurisdiction_recognition_does_not_negate_native_extradition_bar :
    (InternationalCriminalCourtRecognition.mk true true true).meetsArt5Paragraph4 ∧
    ¬ extraditionPassesArt5NationalityBars (.brazilian .native) true true false := by decide

end Leis.Constitution
