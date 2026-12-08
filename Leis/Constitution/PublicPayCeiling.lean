import Std

/-!
Art. 37 XI e §§ 9º, 11, 12; art. 3º da EC 135/2024. Calcula-se a base
de uma unidade de incidência juridicamente qualificada, não todo recebimento
de uma pessoa indiscriminadamente. Valores são inteiros na mesma unidade.
-/
namespace Leis.Constitution

inductive IndemnityCeilingRegime where
  | ec135Article3Transition
  | nationalOrdinaryLawRegime
  deriving DecidableEq, Repr

structure QualifiedIndemnityCeilingRegime where
  regime : IndemnityCeilingRegime
  temporalAndLegislativeStageLegallyQualifiedCertified : Bool
  deriving DecidableEq, Repr

structure PublicPayCeilingComponent where
  identity : Nat
  amount : Nat
  personalAdvantageLabel : Bool
  genuineIndemnityNatureCertified : Bool
  provisionInApplicableLegislationCertified : Bool
  expressCoverageByCongressApprovedOrdinaryLawCertified : Bool
  nationalLawAppliesToAllPowersAndAutonomousBodiesCertified : Bool
  applicableJudicialAndOtherExclusionConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def PublicPayCeilingComponent.indemnityExclusionEstablished
    (component : PublicPayCeilingComponent) (regime : QualifiedIndemnityCeilingRegime) : Prop :=
  regime.temporalAndLegislativeStageLegallyQualifiedCertified = true ∧
  component.genuineIndemnityNatureCertified = true ∧ component.applicableJudicialAndOtherExclusionConditionsMetCertified = true ∧
  match regime.regime with
  | .ec135Article3Transition => component.provisionInApplicableLegislationCertified = true
  | .nationalOrdinaryLawRegime => component.expressCoverageByCongressApprovedOrdinaryLawCertified = true ∧
      component.nationalLawAppliesToAllPowersAndAutonomousBodiesCertified = true

instance (component : PublicPayCeilingComponent) (regime : QualifiedIndemnityCeilingRegime) :
    Decidable (component.indemnityExclusionEstablished regime) := by
  unfold PublicPayCeilingComponent.indemnityExclusionEstablished; cases regime.regime <;> infer_instance

def PublicPayCeilingComponent.countedAmount (component : PublicPayCeilingComponent)
    (regime : QualifiedIndemnityCeilingRegime) : Nat :=
  if component.indemnityExclusionEstablished regime then 0 else component.amount

def publicPayCeilingBase (components : List PublicPayCeilingComponent) (regime : QualifiedIndemnityCeilingRegime) : Nat :=
  (components.map (fun component => component.countedAmount regime)).sum

theorem nonindemnity_component_is_counted_in_full (component : PublicPayCeilingComponent)
    (regime : QualifiedIndemnityCeilingRegime) (notIndemnity : component.genuineIndemnityNatureCertified = false) :
    component.countedAmount regime = component.amount := by
  simp [PublicPayCeilingComponent.countedAmount, PublicPayCeilingComponent.indemnityExclusionEstablished, notIndemnity]

theorem each_counted_component_bounded_by_pay_ceiling_base (components : List PublicPayCeilingComponent)
    (regime : QualifiedIndemnityCeilingRegime) (component : PublicPayCeilingComponent)
    (member : component ∈ components) : component.countedAmount regime ≤ publicPayCeilingBase components regime := by
  induction components with
  | nil => simp at member
  | cons head tail ih =>
    simp only [List.mem_cons] at member
    rcases member with same | member
    · subst head
      simp [publicPayCeilingBase]
    · have bound := ih member
      simp only [publicPayCeilingBase, List.map_cons, List.sum_cons] at *
      omega

theorem adding_pay_components_cannot_reduce_ceiling_base (components extra : List PublicPayCeilingComponent)
    (regime : QualifiedIndemnityCeilingRegime) :
    publicPayCeilingBase components regime ≤ publicPayCeilingBase (components ++ extra) regime := by
  simp [publicPayCeilingBase, List.sum_append]

inductive PublicCeilingReferenceRoute where
  | nationalSTF
  | qualifiedMunicipalMayor
  | qualifiedStateExecutiveGovernor
  | qualifiedStateLegislativeDeputy
  | qualifiedTJSubsidyWithin9025Percent
  | qualifiedStateDFUnifiedParagraph12
  deriving DecidableEq, Repr

structure PublicCeilingSelection where
  route : PublicCeilingReferenceRoute
  selectedCeiling : Nat
  stfMonthlySubsidy : Nat
  applicableReferenceAuthoritySubsidy : Nat
  recipientRouteAndPrecedentsLegallyQualifiedCertified : Bool
  stateConstitutionOrDFOrganicLawAmendmentEstablishedCertified : Bool
  recipientIsStateOrDistrictDeputyOrCouncilorCertified : Bool
  deriving DecidableEq, Repr

def PublicCeilingSelection.meetsArt37XIAndParagraph12Recut (selection : PublicCeilingSelection) : Prop :=
  selection.recipientRouteAndPrecedentsLegallyQualifiedCertified = true ∧
  selection.selectedCeiling ≤ selection.stfMonthlySubsidy ∧
  match selection.route with
  | .nationalSTF => selection.selectedCeiling = selection.stfMonthlySubsidy
  | .qualifiedMunicipalMayor | .qualifiedStateExecutiveGovernor | .qualifiedStateLegislativeDeputy =>
      selection.selectedCeiling = selection.applicableReferenceAuthoritySubsidy
  | .qualifiedTJSubsidyWithin9025Percent => selection.selectedCeiling = selection.applicableReferenceAuthoritySubsidy ∧
      10000 * selection.selectedCeiling ≤ 9025 * selection.stfMonthlySubsidy
  | .qualifiedStateDFUnifiedParagraph12 => selection.selectedCeiling = selection.applicableReferenceAuthoritySubsidy ∧
      10000 * selection.selectedCeiling ≤ 9025 * selection.stfMonthlySubsidy ∧
      selection.stateConstitutionOrDFOrganicLawAmendmentEstablishedCertified = true ∧
      selection.recipientIsStateOrDistrictDeputyOrCouncilorCertified = false

instance (selection : PublicCeilingSelection) : Decidable selection.meetsArt37XIAndParagraph12Recut := by
  unfold PublicCeilingSelection.meetsArt37XIAndParagraph12Recut; cases selection.route <;> infer_instance

theorem selected_public_subceiling_cannot_exceed_national_ceiling (selection : PublicCeilingSelection)
    (h : selection.meetsArt37XIAndParagraph12Recut) : selection.selectedCeiling ≤ selection.stfMonthlySubsidy := h.2.1

theorem paragraph12_unified_limit_does_not_cover_deputies_or_councilors
    (selection : PublicCeilingSelection) (route : selection.route = .qualifiedStateDFUnifiedParagraph12)
    (excluded : selection.recipientIsStateOrDistrictDeputyOrCouncilorCertified = true) :
    ¬ selection.meetsArt37XIAndParagraph12Recut := by
  simp [PublicCeilingSelection.meetsArt37XIAndParagraph12Recut, route, excluded]

structure PublicPayCeilingLedger where
  selection : PublicCeilingSelection
  indemnityRegime : QualifiedIndemnityCeilingRegime
  completePaymentsAndSingleIncidenceUnitLegallyQualifiedCertified : Bool
  components : List PublicPayCeilingComponent
  deriving DecidableEq, Repr

def PublicPayCeilingLedger.meetsModeledCeiling (ledger : PublicPayCeilingLedger) : Prop :=
  ledger.selection.meetsArt37XIAndParagraph12Recut ∧
  ledger.indemnityRegime.temporalAndLegislativeStageLegallyQualifiedCertified = true ∧
  ledger.completePaymentsAndSingleIncidenceUnitLegallyQualifiedCertified = true ∧
  (ledger.components.map (·.identity)).Nodup ∧
  publicPayCeilingBase ledger.components ledger.indemnityRegime ≤ ledger.selection.selectedCeiling

instance (ledger : PublicPayCeilingLedger) : Decidable ledger.meetsModeledCeiling := by
  unfold PublicPayCeilingLedger.meetsModeledCeiling; infer_instance

theorem ceiling_ledger_respects_selected_and_national_limit (ledger : PublicPayCeilingLedger)
    (h : ledger.meetsModeledCeiling) :
    publicPayCeilingBase ledger.components ledger.indemnityRegime ≤ ledger.selection.stfMonthlySubsidy :=
  Nat.le_trans h.2.2.2.2 h.1.2.1

theorem personal_advantage_label_does_not_remove_unqualified_payment_from_cap
    (ledger : PublicPayCeilingLedger) (component : PublicPayCeilingComponent)
    (member : component ∈ ledger.components) (notIndemnity : component.genuineIndemnityNatureCertified = false)
    (h : ledger.meetsModeledCeiling) : component.amount ≤ ledger.selection.selectedCeiling := by
  have bound := each_counted_component_bounded_by_pay_ceiling_base ledger.components ledger.indemnityRegime component member
  rw [nonindemnity_component_is_counted_in_full component ledger.indemnityRegime notIndemnity] at bound
  exact Nat.le_trans bound h.2.2.2.2

def stateCompanyCeilingAppliesUnderArt37Paragraph9
    (publicResourceOriginAndPurposeQualifiedCertified payrollSupportReceived generalOperatingSupportReceived _otherPurposeSupportReceived : Bool) : Prop :=
  publicResourceOriginAndPurposeQualifiedCertified = true ∧
  (payrollSupportReceived = true ∨ generalOperatingSupportReceived = true)

instance (qualified payroll operating otherSupport : Bool) :
    Decidable (stateCompanyCeilingAppliesUnderArt37Paragraph9 qualified payroll operating otherSupport) := by
  unfold stateCompanyCeilingAppliesUnderArt37Paragraph9; infer_instance

theorem capital_support_alone_does_not_establish_paragraph9_payroll_or_operating_condition
    (qualified : Bool) : ¬ stateCompanyCeilingAppliesUnderArt37Paragraph9 qualified false false true := by
  simp [stateCompanyCeilingAppliesUnderArt37Paragraph9]

end Leis.Constitution
