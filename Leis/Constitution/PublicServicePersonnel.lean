import Leis.Constitution.IndividualLabourRights
import Leis.Constitution.FederativeOrganization

/-!
Art. 39 §§ 1º–4º, 6º, 9º e art. 13 da EC 103/2019. Recortes de critérios,
direitos estendidos, subsídio, publicação e incorporação temporalmente qualificada.
Não se decide o caput/ADI 2135 nem o regime previdenciário integral.
-/
namespace Leis.Constitution

def personnelPayStandardsMeetArt39Paragraph1
    (natureResponsibilityAndComplexityConsideredCertified entryRequirementsConsideredCertified
      positionPeculiaritiesConsideredCertified : Bool) : Prop :=
  natureResponsibilityAndComplexityConsideredCertified = true ∧ entryRequirementsConsideredCertified = true ∧
  positionPeculiaritiesConsideredCertified = true

instance (nature entry peculiarities : Bool) : Decidable (personnelPayStandardsMeetArt39Paragraph1 nature entry peculiarities) := by
  unfold personnelPayStandardsMeetArt39Paragraph1; infer_instance

def governmentSchoolMaintenanceMeetsArt39Paragraph2 (entity : FederativeEntityClass)
    (formationAndDevelopmentSchoolMaintainedCertified : Bool) : Prop :=
  (entity = .union ∨ entity = .state ∨ entity = .federalDistrict) →
    formationAndDevelopmentSchoolMaintainedCertified = true

instance (entity : FederativeEntityClass) (maintained : Bool) :
    Decidable (governmentSchoolMaintenanceMeetsArt39Paragraph2 entity maintained) := by
  unfold governmentSchoolMaintenanceMeetsArt39Paragraph2; infer_instance

def governmentSchoolCoursePromotionMeetsArt39Paragraph2
    (coveredPromotionCaseQualifiedCertified courseParticipationRequirementMetCertified
      otherApplicablePromotionRequirementsMetCertified : Bool) : Prop :=
  coveredPromotionCaseQualifiedCertified = true ∧ courseParticipationRequirementMetCertified = true ∧
  otherApplicablePromotionRequirementsMetCertified = true

instance (covered course otherRequirements : Bool) :
    Decidable (governmentSchoolCoursePromotionMeetsArt39Paragraph2 covered course otherRequirements) := by
  unfold governmentSchoolCoursePromotionMeetsArt39Paragraph2; infer_instance

theorem school_course_alone_does_not_establish_all_promotion_requirements :
    ¬ governmentSchoolCoursePromotionMeetsArt39Paragraph2 true true false := by decide

def art39Paragraph3ExtendedArt7Clauses : List Nat := [4, 7, 8, 9, 12, 13, 15, 16, 17, 18, 19, 20, 22, 30]

def art7ClauseExpresslyExtendedByArt39Paragraph3 (clause : Nat) : Prop := clause ∈ art39Paragraph3ExtendedArt7Clauses

instance (clause : Nat) : Decidable (art7ClauseExpresslyExtendedByArt39Paragraph3 clause) := by
  unfold art7ClauseExpresslyExtendedByArt39Paragraph3; infer_instance

def publicServantOvertimeMeetsArt39Paragraph3 (coveredPublicPositionAndMonetaryBasesQualifiedCertified : Bool)
    (ordinaryUnitPay extraordinaryUnitPay : Nat) : Prop :=
  coveredPublicPositionAndMonetaryBasesQualifiedCertified = true ∧ overtimePayMeetsArt7XVI ordinaryUnitPay extraordinaryUnitPay

def publicServantVacationPayMeetsArt39Paragraph3 (coveredPublicPositionAndMonetaryBasesQualifiedCertified : Bool)
    (normalSalary vacationRemuneration : Nat) : Prop :=
  coveredPublicPositionAndMonetaryBasesQualifiedCertified = true ∧ vacationPayMeetsArt7XVII normalSalary vacationRemuneration

def publicServantMaternityMeetsArt39Paragraph3 (coveredPublicPositionCaseQualifiedCertified : Bool)
    (days : Nat) (positionPreserved payPreserved : Bool) : Prop :=
  coveredPublicPositionCaseQualifiedCertified = true ∧ maternityLeaveMeetsArt7XVIII days positionPreserved payPreserved

instance (covered : Bool) (ordinary extraordinary : Nat) : Decidable (publicServantOvertimeMeetsArt39Paragraph3 covered ordinary extraordinary) := by
  unfold publicServantOvertimeMeetsArt39Paragraph3; infer_instance
instance (covered : Bool) (normal vacation : Nat) : Decidable (publicServantVacationPayMeetsArt39Paragraph3 covered normal vacation) := by
  unfold publicServantVacationPayMeetsArt39Paragraph3; infer_instance
instance (covered : Bool) (days : Nat) (position pay : Bool) : Decidable (publicServantMaternityMeetsArt39Paragraph3 covered days position pay) := by
  unfold publicServantMaternityMeetsArt39Paragraph3; infer_instance

theorem public_service_vacation_pay_retains_constitutional_third
    (covered : Bool) (normal vacation : Nat) (h : publicServantVacationPayMeetsArt39Paragraph3 covered normal vacation) :
    4 * normal ≤ 3 * vacation := h.2

def differentiatedPublicAdmissionMeetsArt39Paragraph3 (differentiatedRequirementsImposed : Bool)
    (requirementsEstablishedByLawCertified positionNatureRequiresDifferentiationCertified : Bool) : Prop :=
  differentiatedRequirementsImposed = true → requirementsEstablishedByLawCertified = true ∧
    positionNatureRequiresDifferentiationCertified = true

instance (differentiated law nature : Bool) : Decidable (differentiatedPublicAdmissionMeetsArt39Paragraph3 differentiated law nature) := by
  unfold differentiatedPublicAdmissionMeetsArt39Paragraph3; infer_instance

structure MonthlyPublicSubsidy where
  coveredMonthlySubsidyScopeAndClassificationQualifiedCertified : Bool
  additionalOrdinaryMonthlyRemunerativeAmounts : List Nat
  applicableArt37XAndXILegalConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def MonthlyPublicSubsidy.meetsArt39Paragraph4MonthlyRecut (subsidy : MonthlyPublicSubsidy) : Prop :=
  subsidy.coveredMonthlySubsidyScopeAndClassificationQualifiedCertified = true ∧
  subsidy.additionalOrdinaryMonthlyRemunerativeAmounts.sum = 0 ∧
  subsidy.applicableArt37XAndXILegalConditionsMetCertified = true

instance (subsidy : MonthlyPublicSubsidy) : Decidable subsidy.meetsArt39Paragraph4MonthlyRecut := by
  unfold MonthlyPublicSubsidy.meetsArt39Paragraph4MonthlyRecut; infer_instance

theorem positive_monthly_gratification_does_not_fit_single_parcel_subsidy (amount : Nat) (positive : 0 < amount) :
    ¬ (MonthlyPublicSubsidy.mk true [amount] true).meetsArt39Paragraph4MonthlyRecut := by
  simp [MonthlyPublicSubsidy.meetsArt39Paragraph4MonthlyRecut]
  omega

inductive AnnualSubsidyCompatiblePayment where
  | thirteenthSalary
  | vacationThird
  | other
  deriving DecidableEq, Repr

def annualPaymentMeetsModeledTema484CompatibilityRoute (payment : AnnualSubsidyCompatiblePayment)
    (specificLegalEntitlementAndClassificationQualifiedCertified otherApplicableConditionsMetCertified : Bool) : Prop :=
  payment ≠ .other ∧ specificLegalEntitlementAndClassificationQualifiedCertified = true ∧
  otherApplicableConditionsMetCertified = true

instance (payment : AnnualSubsidyCompatiblePayment) (entitlement conditions : Bool) :
    Decidable (annualPaymentMeetsModeledTema484CompatibilityRoute payment entitlement conditions) := by
  unfold annualPaymentMeetsModeledTema484CompatibilityRoute; infer_instance

structure AnnualPublicPayValuesPublication where
  completePostAndEmploymentScopeQualifiedCertified : Bool
  requiredPostOrEmploymentIdentities : List Nat
  publishedPostOrEmploymentIdentities : List Nat
  valuesFaithfullyPublishedCertified : Bool
  publicationWithinApplicableCivilAnnualCycleCertified : Bool
  deriving DecidableEq, Repr

def AnnualPublicPayValuesPublication.meetsArt39Paragraph6 (publication : AnnualPublicPayValuesPublication) : Prop :=
  publication.completePostAndEmploymentScopeQualifiedCertified = true ∧
  publication.valuesFaithfullyPublishedCertified = true ∧ publication.publicationWithinApplicableCivilAnnualCycleCertified = true ∧
  ∀ identity ∈ publication.requiredPostOrEmploymentIdentities, identity ∈ publication.publishedPostOrEmploymentIdentities

instance (publication : AnnualPublicPayValuesPublication) : Decidable publication.meetsArt39Paragraph6 := by
  unfold AnnualPublicPayValuesPublication.meetsArt39Paragraph6; infer_instance

theorem annual_pay_publication_must_cover_every_qualified_post
    (publication : AnnualPublicPayValuesPublication) (identity : Nat)
    (required : identity ∈ publication.requiredPostOrEmploymentIdentities)
    (h : publication.meetsArt39Paragraph6) : identity ∈ publication.publishedPostOrEmploymentIdentities := h.2.2.2 identity required

structure PublicPayAdvantageIncorporation where
  incorporationIntoEffectivePositionPayOccurs : Bool
  temporaryAdvantageQualifiedCertified : Bool
  confidenceFunctionLinkedAdvantageQualifiedCertified : Bool
  commissionedPositionLinkedAdvantageQualifiedCertified : Bool
  incorporationEffectiveCivilOrderIndex : Nat
  ec103EntryIntoForceCivilOrderIndex : Nat
  temporalAndMaterialFactsLegallyQualifiedCertified : Bool
  priorIncorporationLegallyEstablishedCertified : Bool
  deriving DecidableEq, Repr

def PublicPayAdvantageIncorporation.meetsArt39Paragraph9AndEC103Article13Recut
    (incorporation : PublicPayAdvantageIncorporation) : Prop :=
  incorporation.temporalAndMaterialFactsLegallyQualifiedCertified = true ∧
  ((incorporation.incorporationIntoEffectivePositionPayOccurs = true ∧
    (incorporation.temporaryAdvantageQualifiedCertified = true ∨
      incorporation.confidenceFunctionLinkedAdvantageQualifiedCertified = true ∨
      incorporation.commissionedPositionLinkedAdvantageQualifiedCertified = true)) →
    incorporation.incorporationEffectiveCivilOrderIndex ≤ incorporation.ec103EntryIntoForceCivilOrderIndex ∧
    incorporation.priorIncorporationLegallyEstablishedCertified = true)

instance (incorporation : PublicPayAdvantageIncorporation) :
    Decidable incorporation.meetsArt39Paragraph9AndEC103Article13Recut := by
  unfold PublicPayAdvantageIncorporation.meetsArt39Paragraph9AndEC103Article13Recut; infer_instance

theorem temporary_advantage_incorporation_after_ec103_cutoff_blocked
    (incorporation : PublicPayAdvantageIncorporation)
    (occurs : incorporation.incorporationIntoEffectivePositionPayOccurs = true)
    (temporary : incorporation.temporaryAdvantageQualifiedCertified = true)
    (late : incorporation.ec103EntryIntoForceCivilOrderIndex < incorporation.incorporationEffectiveCivilOrderIndex) :
    ¬ incorporation.meetsArt39Paragraph9AndEC103Article13Recut := by
  intro h
  have before := (h.2 ⟨occurs, Or.inl temporary⟩).1
  omega

end Leis.Constitution
