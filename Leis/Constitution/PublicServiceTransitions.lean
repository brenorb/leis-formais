import Std

/-!
Art. 37 XII e §§ 7º, 14–15, com arts. 6º–7º da EC 103/2019.
As ordens civis, uso de contribuição e incidência das regras são certificados.
Rompimento por este fundamento não decide todas as causas de vacância.
-/
namespace Leis.Constitution

def comparableBranchWagesMeetArt37XII (comparisonAndConstitutionalScopeQualifiedCertified : Bool)
    (legislativeOrJudicialWage executiveReferenceWage : Nat) : Prop :=
  comparisonAndConstitutionalScopeQualifiedCertified = true ∧ legislativeOrJudicialWage ≤ executiveReferenceWage

instance (qualified : Bool) (compared reference : Nat) : Decidable (comparableBranchWagesMeetArt37XII qualified compared reference) := by
  unfold comparableBranchWagesMeetArt37XII; infer_instance

theorem comparable_branch_wage_above_executive_reference_fails_art37XII
    (compared reference : Nat) (above : reference < compared) :
    ¬ comparableBranchWagesMeetArt37XII true compared reference := by
  simp [comparableBranchWagesMeetArt37XII]; omega

structure PrivilegedPublicInformationAccess where
  directOrIndirectPublicPositionOrEmploymentScopeQualifiedCertified : Bool
  positionOrEmploymentEnablesPrivilegedInformationAccessCertified : Bool
  requirementsDefinedByApplicableLawCertified : Bool
  restrictionsDefinedByApplicableLawCertified : Bool
  applicableRequirementsAndRestrictionsMetCertified : Bool
  deriving DecidableEq, Repr

def PrivilegedPublicInformationAccess.meetsArt37Paragraph7Recut (access : PrivilegedPublicInformationAccess) : Prop :=
  access.directOrIndirectPublicPositionOrEmploymentScopeQualifiedCertified = true ∧
  (access.positionOrEmploymentEnablesPrivilegedInformationAccessCertified = true →
    access.requirementsDefinedByApplicableLawCertified = true ∧ access.restrictionsDefinedByApplicableLawCertified = true ∧
    access.applicableRequirementsAndRestrictionsMetCertified = true)

instance (access : PrivilegedPublicInformationAccess) : Decidable access.meetsArt37Paragraph7Recut := by
  unfold PrivilegedPublicInformationAccess.meetsArt37Paragraph7Recut; infer_instance

theorem privileged_access_requirements_do_not_replace_legal_restrictions
    (access : PrivilegedPublicInformationAccess)
    (enabled : access.positionOrEmploymentEnablesPrivilegedInformationAccessCertified = true)
    (h : access.meetsArt37Paragraph7Recut) : access.restrictionsDefinedByApplicableLawCertified = true := (h.2 enabled).2.1

inductive RetirementGrantRegime where
  | generalSocialSecurity
  | other
  deriving DecidableEq, Repr

structure RetirementContributionOrigin where
  bondIdentity : Nat
  originatedInPublicPositionEmploymentOrFunctionCertified : Bool
  contributionTimeActuallyUsedInGrantedBenefitCertified : Bool
  deriving DecidableEq, Repr

structure RetirementBondTerminationCase where
  regime : RetirementGrantRegime
  benefitGrantCivilOrderIndex : Nat
  ec103EntryIntoForceCivilOrderIndex : Nat
  grantedBenefitOriginsAndTemporalFactsQualifiedCertified : Bool
  paragraph14OtherTemporalIncidenceConditionsMetCertified : Bool
  contributionOrigins : List RetirementContributionOrigin
  deriving DecidableEq, Repr

def RetirementBondTerminationCase.exceptedByEC103Article6 (context : RetirementBondTerminationCase) : Prop :=
  context.regime = .generalSocialSecurity ∧ context.benefitGrantCivilOrderIndex ≤ context.ec103EntryIntoForceCivilOrderIndex

def RetirementBondTerminationCase.terminationRequiredUnderArt37Paragraph14
    (context : RetirementBondTerminationCase) (bondIdentity : Nat) : Prop :=
  context.grantedBenefitOriginsAndTemporalFactsQualifiedCertified = true ∧
  context.paragraph14OtherTemporalIncidenceConditionsMetCertified = true ∧ ¬ context.exceptedByEC103Article6 ∧
  ∃ origin ∈ context.contributionOrigins, origin.bondIdentity = bondIdentity ∧
    origin.originatedInPublicPositionEmploymentOrFunctionCertified = true ∧ origin.contributionTimeActuallyUsedInGrantedBenefitCertified = true

instance (context : RetirementBondTerminationCase) : Decidable context.exceptedByEC103Article6 := by
  unfold RetirementBondTerminationCase.exceptedByEC103Article6; infer_instance
instance (context : RetirementBondTerminationCase) (bond : Nat) :
    Decidable (context.terminationRequiredUnderArt37Paragraph14 bond) := by
  unfold RetirementBondTerminationCase.terminationRequiredUnderArt37Paragraph14; infer_instance

def retirementBondResponseMeetsArt37Paragraph14 (context : RetirementBondTerminationCase)
    (bondsTerminatedSolelyUnderParagraph14 : List Nat) : Prop :=
  context.grantedBenefitOriginsAndTemporalFactsQualifiedCertified = true ∧ bondsTerminatedSolelyUnderParagraph14.Nodup ∧
  (∀ bond ∈ bondsTerminatedSolelyUnderParagraph14, context.terminationRequiredUnderArt37Paragraph14 bond) ∧
  (∀ origin ∈ context.contributionOrigins, context.terminationRequiredUnderArt37Paragraph14 origin.bondIdentity →
    origin.bondIdentity ∈ bondsTerminatedSolelyUnderParagraph14)

instance (context : RetirementBondTerminationCase) (terminated : List Nat) :
    Decidable (retirementBondResponseMeetsArt37Paragraph14 context terminated) := by
  unfold retirementBondResponseMeetsArt37Paragraph14; infer_instance

theorem old_rgps_retirement_does_not_require_bond_termination_under_paragraph14
    (context : RetirementBondTerminationCase) (rgps : context.regime = .generalSocialSecurity)
    (oldGrant : context.benefitGrantCivilOrderIndex ≤ context.ec103EntryIntoForceCivilOrderIndex) (bond : Nat) :
    ¬ context.terminationRequiredUnderArt37Paragraph14 bond := by
  simp [RetirementBondTerminationCase.terminationRequiredUnderArt37Paragraph14,
    RetirementBondTerminationCase.exceptedByEC103Article6, rgps, oldGrant]

theorem paragraph14_termination_response_cannot_target_unrelated_bond
    (context : RetirementBondTerminationCase) (terminated : List Nat) (bond : Nat)
    (unrelated : bond ∉ context.contributionOrigins.map (·.bondIdentity))
    (member : bond ∈ terminated) (h : retirementBondResponseMeetsArt37Paragraph14 context terminated) : False := by
  obtain ⟨origin, originMember, same, _, _⟩ := (h.2.2.1 bond member).2.2.2
  exact unrelated (List.mem_map.mpr ⟨origin, originMember, same⟩)

theorem paragraph14_response_must_include_every_required_origin_bond
    (context : RetirementBondTerminationCase) (terminated : List Nat) (bond : Nat)
    (required : context.terminationRequiredUnderArt37Paragraph14 bond)
    (h : retirementBondResponseMeetsArt37Paragraph14 context terminated) : bond ∈ terminated := by
  obtain ⟨origin, member, same, _, _⟩ := required.2.2.2
  have requiredOrigin : context.terminationRequiredUnderArt37Paragraph14 origin.bondIdentity := by simpa [same] using required
  simpa [same] using h.2.2.2 origin member requiredOrigin

inductive PublicPensionSupplementBasis where
  | article40Paragraphs14To16ComplementaryRegime
  | lawExtinguishingOwnPensionRegime
  | other
  deriving DecidableEq, Repr

structure PublicPensionSupplement where
  coveredRetirementOrDependentDeathPensionAndTemporalScopeQualifiedCertified : Bool
  supplementAlreadyGrantedCertified : Bool
  supplementGrantCivilOrderIndex : Nat
  ec103EntryIntoForceCivilOrderIndex : Nat
  basis : PublicPensionSupplementBasis
  basisConcreteLegalConditionsMetCertified : Bool
  entitlementAndOtherApplicableConditionsLegallyEstablishedCertified : Bool
  deriving DecidableEq, Repr

def PublicPensionSupplement.meetsArt37Paragraph15AndEC103Article7Recut (supplement : PublicPensionSupplement) : Prop :=
  supplement.coveredRetirementOrDependentDeathPensionAndTemporalScopeQualifiedCertified = true ∧
  supplement.entitlementAndOtherApplicableConditionsLegallyEstablishedCertified = true ∧
  ((supplement.supplementAlreadyGrantedCertified = true ∧
      supplement.supplementGrantCivilOrderIndex ≤ supplement.ec103EntryIntoForceCivilOrderIndex) ∨
    ((supplement.basis = .article40Paragraphs14To16ComplementaryRegime ∨ supplement.basis = .lawExtinguishingOwnPensionRegime) ∧
      supplement.basisConcreteLegalConditionsMetCertified = true))

instance (supplement : PublicPensionSupplement) : Decidable supplement.meetsArt37Paragraph15AndEC103Article7Recut := by
  unfold PublicPensionSupplement.meetsArt37Paragraph15AndEC103Article7Recut; infer_instance

theorem new_public_pension_supplement_requires_qualified_constitutional_basis
    (supplement : PublicPensionSupplement) (notAlreadyGranted : supplement.supplementAlreadyGrantedCertified = false)
    (h : supplement.meetsArt37Paragraph15AndEC103Article7Recut) :
    (supplement.basis = .article40Paragraphs14To16ComplementaryRegime ∨ supplement.basis = .lawExtinguishingOwnPensionRegime) ∧
    supplement.basisConcreteLegalConditionsMetCertified = true := by
  simpa [notAlreadyGranted] using h.2.2

end Leis.Constitution
