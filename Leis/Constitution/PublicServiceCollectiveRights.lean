import Leis.Constitution.SocialCollectiveRights

/-!
Art. 37 VI–VII, art. 142 § 3º IV e Temas 531/541 do STF. Classificação
funcional, regime legal/judicial e fatos da paralisação são certificados.
Associação sindical, greve, mediação e tratamento remuneratório são distintos.
-/
namespace Leis.Constitution

inductive PublicServiceCollectiveRole where
  | ordinaryCivilServant
  | civilServantDirectlyInPublicSecurity
  | armedForcesMilitary
  deriving DecidableEq, Repr

structure PublicServiceCollectiveCase where
  role : PublicServiceCollectiveRole
  concreteRoleAndConstitutionalScopeQualifiedCertified : Bool
  deriving DecidableEq, Repr

def civilServantUnionAssociationMeetsArt37VI (context : PublicServiceCollectiveCase)
    (freeAssociationAssured joiningRequired remainingRequired : Bool) : Prop :=
  context.concreteRoleAndConstitutionalScopeQualifiedCertified = true ∧ context.role ≠ .armedForcesMilitary ∧
  freeAssociationAssured = true ∧ unionMembershipRuleMeetsArt8V joiningRequired remainingRequired

instance (context : PublicServiceCollectiveCase) (free joining remaining : Bool) :
    Decidable (civilServantUnionAssociationMeetsArt37VI context free joining remaining) := by
  unfold civilServantUnionAssociationMeetsArt37VI; infer_instance

inductive PublicServiceStrikeRegime where
  | specificPublicServiceLaw
  | legallyQualifiedJudicialApplicationOfLaw7783
  | unqualifiedPrivateSectorLawApplication
  | noneEstablished
  deriving DecidableEq, Repr

structure PublicServiceStrikeAssessment where
  context : PublicServiceCollectiveCase
  regime : PublicServiceStrikeRegime
  applicableTermsAndLimitsMetCertified : Bool
  applicableServiceContinuityAndEssentialNeedsConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def PublicServiceStrikeAssessment.meetsModeledArt37VII (assessment : PublicServiceStrikeAssessment) : Prop :=
  assessment.context.concreteRoleAndConstitutionalScopeQualifiedCertified = true ∧
  assessment.context.role = .ordinaryCivilServant ∧
  (assessment.regime = .specificPublicServiceLaw ∨ assessment.regime = .legallyQualifiedJudicialApplicationOfLaw7783) ∧
  assessment.applicableTermsAndLimitsMetCertified = true ∧
  assessment.applicableServiceContinuityAndEssentialNeedsConditionsMetCertified = true

instance (assessment : PublicServiceStrikeAssessment) : Decidable assessment.meetsModeledArt37VII := by
  unfold PublicServiceStrikeAssessment.meetsModeledArt37VII; infer_instance

theorem unqualified_private_strike_law_application_does_not_establish_public_service_regime
    (assessment : PublicServiceStrikeAssessment) :
    ¬ ({ assessment with regime := .unqualifiedPrivateSectorLawApplication }).meetsModeledArt37VII := by
  simp [PublicServiceStrikeAssessment.meetsModeledArt37VII]

theorem civil_security_union_association_does_not_establish_strike_permission :
    civilServantUnionAssociationMeetsArt37VI ⟨.civilServantDirectlyInPublicSecurity, true⟩ true false false ∧
    ¬ (PublicServiceStrikeAssessment.mk ⟨.civilServantDirectlyInPublicSecurity, true⟩
      .specificPublicServiceLaw true true).meetsModeledArt37VII := by decide

def publicSecurityMediationParticipationMeetsTema541 (context : PublicServiceCollectiveCase)
    (mediationInitiatedBySecurityCareerClassBodyUnderCpc165Certified publicPowerParticipates : Bool) : Prop :=
  (context.concreteRoleAndConstitutionalScopeQualifiedCertified = true ∧
    context.role = .civilServantDirectlyInPublicSecurity ∧
    mediationInitiatedBySecurityCareerClassBodyUnderCpc165Certified = true) → publicPowerParticipates = true

instance (context : PublicServiceCollectiveCase) (initiated participates : Bool) :
    Decidable (publicSecurityMediationParticipationMeetsTema541 context initiated participates) := by
  unfold publicSecurityMediationParticipationMeetsTema541; infer_instance

theorem public_security_strike_bar_does_not_remove_qualified_mediation_duty :
    ¬ publicSecurityMediationParticipationMeetsTema541 ⟨.civilServantDirectlyInPublicSecurity, true⟩ true false := by decide

def militaryCollectiveConductMeetsArt142Paragraph3IV (context : PublicServiceCollectiveCase)
    (unionizationOccurs strikeOccurs : Bool) : Prop :=
  (context.concreteRoleAndConstitutionalScopeQualifiedCertified = true ∧ context.role = .armedForcesMilitary) →
    unionizationOccurs = false ∧ strikeOccurs = false

instance (context : PublicServiceCollectiveCase) (unionization strike : Bool) :
    Decidable (militaryCollectiveConductMeetsArt142Paragraph3IV context unionization strike) := by
  unfold militaryCollectiveConductMeetsArt142Paragraph3IV; infer_instance

theorem armed_forces_military_unionization_and_strike_both_barred :
    ¬ militaryCollectiveConductMeetsArt142Paragraph3IV ⟨.armedForcesMilitary, true⟩ true false ∧
    ¬ militaryCollectiveConductMeetsArt142Paragraph3IV ⟨.armedForcesMilitary, true⟩ false true := by decide

structure PublicStrikeWageAssessment where
  civilServiceUnworkedStrikePayScopeAndAmountsQualifiedCertified : Bool
  unworkedPeriodPayAmount : Nat
  deductedAmount : Nat
  compensationPayEquivalentAmount : Nat
  compensationUnderAgreementLegallyValidatedCertified : Bool
  strikeCausedByUnlawfulPublicPowerConductDemonstratedCertified : Bool
  deriving DecidableEq, Repr

/-- Money-equivalent accounting in the qualified Tema 531 case. The illegal-state
    exception does not require compensation as a condition for zero deduction. -/
def PublicStrikeWageAssessment.meetsTema531Recut (assessment : PublicStrikeWageAssessment) : Prop :=
  assessment.civilServiceUnworkedStrikePayScopeAndAmountsQualifiedCertified = true ∧
  assessment.compensationPayEquivalentAmount ≤ assessment.unworkedPeriodPayAmount ∧
  (0 < assessment.compensationPayEquivalentAmount → assessment.compensationUnderAgreementLegallyValidatedCertified = true) ∧
  (if assessment.strikeCausedByUnlawfulPublicPowerConductDemonstratedCertified then assessment.deductedAmount = 0
    else assessment.deductedAmount + assessment.compensationPayEquivalentAmount = assessment.unworkedPeriodPayAmount)

instance (assessment : PublicStrikeWageAssessment) : Decidable assessment.meetsTema531Recut := by
  unfold PublicStrikeWageAssessment.meetsTema531Recut; infer_instance

theorem state_illegality_caused_strike_blocks_wage_deduction (assessment : PublicStrikeWageAssessment)
    (caused : assessment.strikeCausedByUnlawfulPublicPowerConductDemonstratedCertified = true)
    (h : assessment.meetsTema531Recut) : assessment.deductedAmount = 0 := by
  simpa [caused] using h.2.2.2

theorem strike_deduction_cannot_exceed_qualified_unworked_pay (assessment : PublicStrikeWageAssessment)
    (h : assessment.meetsTema531Recut) : assessment.deductedAmount ≤ assessment.unworkedPeriodPayAmount := by
  have treatment := h.2.2.2
  cases cause : assessment.strikeCausedByUnlawfulPublicPowerConductDemonstratedCertified <;>
    simp [cause] at treatment <;> omega

theorem ordinary_strike_without_qualified_compensation_retains_deduction
    (assessment : PublicStrikeWageAssessment)
    (ordinary : assessment.strikeCausedByUnlawfulPublicPowerConductDemonstratedCertified = false)
    (noAgreement : assessment.compensationUnderAgreementLegallyValidatedCertified = false)
    (h : assessment.meetsTema531Recut) : assessment.deductedAmount = assessment.unworkedPeriodPayAmount := by
  have agreement := h.2.2.1
  have accounting := h.2.2.2
  simp [noAgreement] at agreement
  simp [ordinary] at accounting
  omega

end Leis.Constitution
