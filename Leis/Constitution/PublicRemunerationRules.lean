import Std

/-!
Art. 37 X, XIII–XV. Reserva de lei na via ordinária, revisão geral,
não vinculação, não cascata e irredutibilidade nominal qualificada.
Âmbito, iniciativa, bases monetárias e exceções são certificados externamente.
-/
namespace Leis.Constitution

inductive PublicPayFormationInstrument where
  | specificLaw
  | budgetLawAlone
  | administrativeAct
  | judicialIsonomyIncrease
  | other
  deriving DecidableEq, Repr

structure PublicPayLawAssessment where
  instrument : PublicPayFormationInstrument
  ordinarySpecificLawReservationApplicableCertified : Bool
  specificSubjectAndLegalEffectivenessCertified : Bool
  applicableReservedInitiativePreservedCertified : Bool
  otherConstitutionalAndBudgetConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def PublicPayLawAssessment.meetsOrdinaryArt37XLawRoute (assessment : PublicPayLawAssessment) : Prop :=
  assessment.instrument = .specificLaw ∧ assessment.ordinarySpecificLawReservationApplicableCertified = true ∧
  assessment.specificSubjectAndLegalEffectivenessCertified = true ∧
  assessment.applicableReservedInitiativePreservedCertified = true ∧
  assessment.otherConstitutionalAndBudgetConditionsMetCertified = true

instance (assessment : PublicPayLawAssessment) : Decidable assessment.meetsOrdinaryArt37XLawRoute := by
  unfold PublicPayLawAssessment.meetsOrdinaryArt37XLawRoute; infer_instance

theorem budget_appropriation_alone_does_not_supply_specific_pay_law
    (assessment : PublicPayLawAssessment) :
    ¬ ({ assessment with instrument := .budgetLawAlone }).meetsOrdinaryArt37XLawRoute := by
  simp [PublicPayLawAssessment.meetsOrdinaryArt37XLawRoute]

theorem specific_pay_law_requires_applicable_reserved_initiative
    (assessment : PublicPayLawAssessment) (h : assessment.meetsOrdinaryArt37XLawRoute) :
    assessment.applicableReservedInitiativePreservedCertified = true := h.2.2.2.1

theorem judicial_isonomy_increase_cannot_supply_specific_pay_law (assessment : PublicPayLawAssessment) :
    ¬ ({ assessment with instrument := .judicialIsonomyIncrease }).meetsOrdinaryArt37XLawRoute := by
  simp [PublicPayLawAssessment.meetsOrdinaryArt37XLawRoute]

structure PublicReviewRate where
  numerator : Nat
  denominator : Nat
  denominatorPositive : 0 < denominator
  deriving DecidableEq, Repr

def PublicReviewRate.sameRate (first second : PublicReviewRate) : Prop :=
  first.numerator * second.denominator = second.numerator * first.denominator

instance (first second : PublicReviewRate) : Decidable (first.sameRate second) := by
  unfold PublicReviewRate.sameRate; infer_instance

structure PublicAnnualReviewEntry where
  recipientIdentity : Nat
  effectiveCivilDateIdentity : String
  rate : PublicReviewRate
  deriving DecidableEq, Repr

structure PublicAnnualReviewBatch where
  law : PublicPayLawAssessment
  annualPeriodAndGeneralReviewScopeLegallyQualifiedCertified : Bool
  completeRecipientsAndCivilDatesFaithfullyRepresentedCertified : Bool
  entries : List PublicAnnualReviewEntry
  deriving DecidableEq, Repr

def PublicAnnualReviewBatch.uniformDateAndRate (batch : PublicAnnualReviewBatch) : Prop :=
  ∀ first ∈ batch.entries, ∀ second ∈ batch.entries,
    first.effectiveCivilDateIdentity = second.effectiveCivilDateIdentity ∧ first.rate.sameRate second.rate

def PublicAnnualReviewBatch.meetsArt37XReviewRecut (batch : PublicAnnualReviewBatch) : Prop :=
  batch.law.meetsOrdinaryArt37XLawRoute ∧ batch.annualPeriodAndGeneralReviewScopeLegallyQualifiedCertified = true ∧
  batch.completeRecipientsAndCivilDatesFaithfullyRepresentedCertified = true ∧ batch.entries ≠ [] ∧
  (batch.entries.map (·.recipientIdentity)).Nodup ∧ batch.uniformDateAndRate

instance (batch : PublicAnnualReviewBatch) : Decidable batch.uniformDateAndRate := by
  unfold PublicAnnualReviewBatch.uniformDateAndRate; infer_instance
instance (batch : PublicAnnualReviewBatch) : Decidable batch.meetsArt37XReviewRecut := by
  unfold PublicAnnualReviewBatch.meetsArt37XReviewRecut; infer_instance

theorem general_annual_review_cannot_distinguish_dates_or_indices
    (batch : PublicAnnualReviewBatch) (first second : PublicAnnualReviewEntry)
    (firstMember : first ∈ batch.entries) (secondMember : second ∈ batch.entries)
    (h : batch.meetsArt37XReviewRecut) :
    first.effectiveCivilDateIdentity = second.effectiveCivilDateIdentity ∧ first.rate.sameRate second.rate :=
  h.2.2.2.2.2 first firstMember second secondMember

inductive AnnualReviewJudicialAction where
  | compensationSolelyForMissingProposal
  | compelExecutiveToIntroduceProposal
  | judiciallySetReviewIndex
  | enforceExistingLegalEntitlement
  | other
  deriving DecidableEq, Repr

/-- Only the specific bars in Themes 19/624; passing does not grant relief. -/
def annualReviewJudicialActionMeetsThemes19And624 (missingProposalCaseQualifiedCertified : Bool)
    (action : AnnualReviewJudicialAction) : Prop :=
  missingProposalCaseQualifiedCertified = true → action ≠ .compensationSolelyForMissingProposal ∧
    action ≠ .compelExecutiveToIntroduceProposal ∧ action ≠ .judiciallySetReviewIndex

instance (missing : Bool) (action : AnnualReviewJudicialAction) :
    Decidable (annualReviewJudicialActionMeetsThemes19And624 missing action) := by
  unfold annualReviewJudicialActionMeetsThemes19And624; infer_instance

def annualReviewOmissionResponseMeetsTema19 (missingProposalCaseQualifiedCertified reasonedExecutiveStatementProvided : Bool) : Prop :=
  missingProposalCaseQualifiedCertified = true → reasonedExecutiveStatementProvided = true

instance (missing reasons : Bool) : Decidable (annualReviewOmissionResponseMeetsTema19 missing reasons) := by
  unfold annualReviewOmissionResponseMeetsTema19; infer_instance

theorem missing_annual_review_proposal_does_not_itself_authorize_indemnity :
    ¬ annualReviewJudicialActionMeetsThemes19And624 true .compensationSolelyForMissingProposal := by decide

theorem judicial_review_index_not_substitute_for_pay_legislation :
    ¬ annualReviewJudicialActionMeetsThemes19And624 true .judiciallySetReviewIndex := by decide

def publicPayLinkMeetsArt37XIII (prohibitedAutomaticLinkOrEqualizationQualifiedCertified constitutionalExceptionQualifiedCertified : Bool) : Prop :=
  prohibitedAutomaticLinkOrEqualizationQualifiedCertified = false ∨ constitutionalExceptionQualifiedCertified = true

instance (linked exception : Bool) : Decidable (publicPayLinkMeetsArt37XIII linked exception) := by
  unfold publicPayLinkMeetsArt37XIII; infer_instance

theorem ordinary_pay_equality_argument_does_not_authorize_automatic_link :
    ¬ publicPayLinkMeetsArt37XIII true false := by decide

structure NonCascadingPublicIncrement where
  ordinaryEligibleCalculationBase : Nat
  priorPecuniaryIncrements : Nat
  proposedCalculationBase : Nat
  monetaryBaseAndNoncascadeRuleApplicableCertified : Bool
  deriving DecidableEq, Repr

def NonCascadingPublicIncrement.meetsArt37XIV (calculation : NonCascadingPublicIncrement) : Prop :=
  calculation.monetaryBaseAndNoncascadeRuleApplicableCertified = true ∧
  calculation.proposedCalculationBase = calculation.ordinaryEligibleCalculationBase

instance (calculation : NonCascadingPublicIncrement) : Decidable calculation.meetsArt37XIV := by
  unfold NonCascadingPublicIncrement.meetsArt37XIV; infer_instance

theorem positive_prior_public_increments_cannot_cascade_into_new_base (base prior : Nat) (positive : 0 < prior) :
    ¬ (NonCascadingPublicIncrement.mk base prior (base + prior) true).meetsArt37XIV := by
  simp only [NonCascadingPublicIncrement.meetsArt37XIV, true_and]
  omega

inductive PublicPayReductionException where
  | article37XI
  | article37XIV
  | article39Paragraph4
  | article150II
  | article153III
  | article153Paragraph2I
  deriving DecidableEq, Repr

structure QualifiedPublicPayReductionException where
  provision : PublicPayReductionException
  concreteConstitutionalExceptionAppliesCertified : Bool
  deriving DecidableEq, Repr

def publicPayAmountMeetsArt37XV (before after : Nat) (comparableNominalRemunerationBasesCertified : Bool)
    (exception : Option QualifiedPublicPayReductionException) : Prop :=
  comparableNominalRemunerationBasesCertified = true ∧
  (before ≤ after ∨ match exception with
    | some reason => reason.concreteConstitutionalExceptionAppliesCertified = true
    | none => False)

instance (before after : Nat) (comparable : Bool) (exception : Option QualifiedPublicPayReductionException) :
    Decidable (publicPayAmountMeetsArt37XV before after comparable exception) := by
  unfold publicPayAmountMeetsArt37XV; cases exception <;> infer_instance

theorem public_pay_nominal_cut_needs_a_qualified_constitutional_exception
    (before after : Nat) (cut : after < before) : ¬ publicPayAmountMeetsArt37XV before after true none := by
  simp [publicPayAmountMeetsArt37XV]
  omega

end Leis.Constitution
