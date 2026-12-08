import Leis.Constitution.PublicRecruitment

/-!
Arts. 37 XVI–XVII e § 10 e 38. Redação pós-EC 138/2025. Este módulo
verifica recortes de acumulação e mandato, não a validade integral dos vínculos.
Horários, enquadramento profissional e bases do teto exigem qualificação externa.
-/
namespace Leis.Constitution

inductive PublicEmploymentForm where
  | position
  | employment
  | function
  deriving DecidableEq, Repr

inductive PublicEmployerClass where
  | directAdministration
  | autarchy
  | foundation
  | publicEnterprise
  | mixedEconomyCompany
  | subsidiary
  | directlyOrIndirectlyPubliclyControlledCompany
  deriving DecidableEq, Repr

structure PublicAccumulationBond where
  identity : Nat
  employmentForm : PublicEmploymentForm
  employerClass : PublicEmployerClass
  teacherPositionQualifiedCertified : Bool
  privativeHealthPositionOrEmploymentCertified : Bool
  healthProfessionRegulatedCertified : Bool
  amountSubjectToCeiling : Nat
  applicableCeiling : Nat
  ceilingAndTaxableBaseLegallyQualifiedCertified : Bool
  deriving DecidableEq, Repr

def PublicAccumulationBond.regulatedHealthRoute (bond : PublicAccumulationBond) : Prop :=
  bond.privativeHealthPositionOrEmploymentCertified = true ∧ bond.healthProfessionRegulatedCertified = true

def PublicAccumulationBond.withinIndividualCeiling (bond : PublicAccumulationBond) : Prop :=
  bond.ceilingAndTaxableBaseLegallyQualifiedCertified = true ∧ bond.amountSubjectToCeiling ≤ bond.applicableCeiling

instance (bond : PublicAccumulationBond) : Decidable bond.regulatedHealthRoute := by
  unfold PublicAccumulationBond.regulatedHealthRoute; infer_instance
instance (bond : PublicAccumulationBond) : Decidable bond.withinIndividualCeiling := by
  unfold PublicAccumulationBond.withinIndividualCeiling; infer_instance

/-- XVI a–c: a teacher pair is included in the post-138 teacher/any-other route. -/
def accumulationPairCategoryMeetsArt37XVI (first second : PublicAccumulationBond) : Prop :=
  first.teacherPositionQualifiedCertified = true ∨ second.teacherPositionQualifiedCertified = true ∨
  (first.regulatedHealthRoute ∧ second.regulatedHealthRoute)

instance (first second : PublicAccumulationBond) :
    Decidable (accumulationPairCategoryMeetsArt37XVI first second) := by
  unfold accumulationPairCategoryMeetsArt37XVI; infer_instance

/-- Exactly the two-bond exception of XVI; other constitutional routes are separate.
    No aggregate salary ceiling or fixed sixty-hour cutoff is introduced. -/
def accumulationMeetsArt37XVIAndXVII (bonds : List PublicAccumulationBond)
    (concreteScheduleCompatibilityCertified : Bool) : Prop :=
  match bonds with
  | [first, second] => first.identity ≠ second.identity ∧
      accumulationPairCategoryMeetsArt37XVI first second ∧ concreteScheduleCompatibilityCertified = true ∧
      first.withinIndividualCeiling ∧ second.withinIndividualCeiling
  | _ => False

instance (bonds : List PublicAccumulationBond) (compatible : Bool) :
    Decidable (accumulationMeetsArt37XVIAndXVII bonds compatible) := by
  unfold accumulationMeetsArt37XVIAndXVII
  split <;> infer_instance

theorem teacher_and_other_category_passes_post_ec138
    (teacher other : PublicAccumulationBond) (h : teacher.teacherPositionQualifiedCertified = true) :
    accumulationPairCategoryMeetsArt37XVI teacher other := Or.inl h

theorem accumulation_pair_category_symmetric (first second : PublicAccumulationBond) :
    accumulationPairCategoryMeetsArt37XVI first second ↔ accumulationPairCategoryMeetsArt37XVI second first := by
  simp [accumulationPairCategoryMeetsArt37XVI, or_left_comm, and_comm]

theorem nonteacher_pair_requires_both_regulated_health_roles (first second : PublicAccumulationBond)
    (firstNotTeacher : first.teacherPositionQualifiedCertified = false)
    (secondNotTeacher : second.teacherPositionQualifiedCertified = false)
    (h : accumulationPairCategoryMeetsArt37XVI first second) :
    first.regulatedHealthRoute ∧ second.regulatedHealthRoute := by
  simpa [accumulationPairCategoryMeetsArt37XVI, firstNotTeacher, secondNotTeacher] using h

theorem three_bonds_do_not_pass_two_bond_accumulation_route
    (first second third : PublicAccumulationBond) (compatible : Bool) :
    ¬ accumulationMeetsArt37XVIAndXVII [first, second, third] compatible := by
  simp [accumulationMeetsArt37XVIAndXVII]

theorem accumulation_requires_distinct_bond_identities (first second : PublicAccumulationBond)
    (compatible : Bool) (h : accumulationMeetsArt37XVIAndXVII [first, second] compatible) :
    first.identity ≠ second.identity := h.1

theorem permitted_category_does_not_replace_schedule_compatibility (first second : PublicAccumulationBond) :
    ¬ accumulationMeetsArt37XVIAndXVII [first, second] false := by
  simp [accumulationMeetsArt37XVIAndXVII]

theorem valid_accumulation_respects_each_bond_ceiling (first second : PublicAccumulationBond)
    (compatible : Bool) (h : accumulationMeetsArt37XVIAndXVII [first, second] compatible) :
    first.amountSubjectToCeiling ≤ first.applicableCeiling ∧
    second.amountSubjectToCeiling ≤ second.applicableCeiling := ⟨h.2.2.2.1.2, h.2.2.2.2.2⟩

inductive RetirementSource where
  | article40
  | article42
  | article142
  | otherIncludingGeneralRegime
  deriving DecidableEq, Repr

inductive RetirementConcurrentPublicRole where
  | ordinary
  | elective
  | commissionDeclaredInLawFreeAppointmentAndDismissal
  deriving DecidableEq, Repr

/-- § 10 only; pension, transition and other impediments are not decided here. -/
def retiredPublicPayMeetsArt37Paragraph10 (source : RetirementSource)
    (publicRemunerationSimultaneouslyReceived : Bool) (role : RetirementConcurrentPublicRole)
    (constitutionallyAccumulablePositionsCertified roleExceptionLegallyQualifiedCertified : Bool) : Prop :=
  (source ≠ .otherIncludingGeneralRegime ∧ publicRemunerationSimultaneouslyReceived = true) →
    (constitutionallyAccumulablePositionsCertified = true ∨
      (role ≠ .ordinary ∧ roleExceptionLegallyQualifiedCertified = true))

instance (source : RetirementSource) (simultaneous : Bool) (role : RetirementConcurrentPublicRole)
    (accumulable qualified : Bool) :
    Decidable (retiredPublicPayMeetsArt37Paragraph10 source simultaneous role accumulable qualified) := by
  unfold retiredPublicPayMeetsArt37Paragraph10; infer_instance

theorem ordinary_rpps_retirement_plus_nonaccumulable_public_pay_blocked :
    ¬ retiredPublicPayMeetsArt37Paragraph10 .article40 true .ordinary false true := by decide

theorem general_regime_retirement_not_automatically_under_paragraph10_bar
    (simultaneous : Bool) (role : RetirementConcurrentPublicRole) (accumulable qualified : Bool) :
    retiredPublicPayMeetsArt37Paragraph10 .otherIncludingGeneralRegime simultaneous role accumulable qualified := by
  simp [retiredPublicPayMeetsArt37Paragraph10]

inductive Article38Mandate where
  | federal
  | state
  | district
  | mayor
  | councilor
  deriving DecidableEq, Repr

inductive MandatePublicPayRule where
  | notDeterminedByThisProvision
  | choiceBetweenRemunerations
  | publicJobAdvantagesAndElectiveRemuneration
  deriving DecidableEq, Repr

structure Article38Outcome where
  leavePublicJob : Bool
  payRule : MandatePublicPayRule
  deriving DecidableEq, Repr

/-- Applied to a qualified servant of direct, autarchic or foundational administration. -/
def article38RequiredOutcome (mandate : Article38Mandate) (schedulesCompatibleCertified : Bool) : Article38Outcome :=
  match mandate with
  | .federal | .state | .district => ⟨true, .notDeterminedByThisProvision⟩
  | .mayor => ⟨true, .choiceBetweenRemunerations⟩
  | .councilor => if schedulesCompatibleCertified then ⟨false, .publicJobAdvantagesAndElectiveRemuneration⟩
      else ⟨true, .choiceBetweenRemunerations⟩

theorem mayor_mandate_requires_leave_despite_schedule_compatibility (compatible : Bool) :
    (article38RequiredOutcome .mayor compatible).leavePublicJob = true := rfl

theorem incompatible_councilor_has_mayor_leave_and_pay_choice :
    article38RequiredOutcome .councilor false = article38RequiredOutcome .mayor false := rfl

theorem compatible_councilor_keeps_public_job_and_both_remunerations :
    article38RequiredOutcome .councilor true = ⟨false, .publicJobAdvantagesAndElectiveRemuneration⟩ := rfl

inductive ServiceTimeEffect where
  | meritPromotion
  | otherLegalEffect
  deriving DecidableEq, Repr

def mandateLeaveTimeCountsUnderArt38IV (leaveRequiredCertified : Bool) (effect : ServiceTimeEffect) : Prop :=
  leaveRequiredCertified = true ∧ effect ≠ .meritPromotion

instance (leave : Bool) (effect : ServiceTimeEffect) : Decidable (mandateLeaveTimeCountsUnderArt38IV leave effect) := by
  unfold mandateLeaveTimeCountsUnderArt38IV; infer_instance

theorem elected_mandate_leave_does_not_count_for_merit_promotion (leave : Bool) :
    ¬ mandateLeaveTimeCountsUnderArt38IV leave .meritPromotion := by
  simp [mandateLeaveTimeCountsUnderArt38IV]

def mandatePensionAffiliationMeetsArt38V (originRppsInsuredCertified remainsOriginRppsInsuredCertified : Bool) : Prop :=
  originRppsInsuredCertified = true → remainsOriginRppsInsuredCertified = true

instance (origin remains : Bool) : Decidable (mandatePensionAffiliationMeetsArt38V origin remains) := by
  unfold mandatePensionAffiliationMeetsArt38V; infer_instance

theorem election_does_not_authorize_switching_origin_rpps :
    ¬ mandatePensionAffiliationMeetsArt38V true false := by decide

end Leis.Constitution
