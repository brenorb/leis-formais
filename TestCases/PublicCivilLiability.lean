import Leis

namespace Leis.Tests.PublicCivilLiability
open Constitution

def damage : PublicServiceDamage := ⟨10, 20, .publicLawLegalEntity, true, true, true, true, true, false, .negligent⟩
def award : PublicCivilAward := ⟨damage, 100, 60, true, true⟩
def noFaultAward : PublicCivilAward := { award with damage := { damage with agentFaultCertified := .notEstablished } }

example : damage.entityLiabilityMeetsArt37Paragraph6 := by decide
example : ({ damage with agentFaultCertified := .notEstablished }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ({ damage with entityClass := .privateLawPublicServiceProvider, victimIsServiceUser := false }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ({ damage with entityClass := .privateLawPublicServiceProvider, victimIsServiceUser := true }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ¬ ({ damage with entityClass := .other }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ¬ ({ damage with agentActedInPublicCapacityCertified := false }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ¬ ({ damage with legallySufficientCausalConnectionCertified := false }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ¬ ({ damage with thirdPartyDamageLegallyQualifiedCertified := false }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ¬ ({ damage with noExtinguishingExclusionCertified := false }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : ¬ ({ damage with objectiveLiabilityRegimeApplicableCertified := false }).entityLiabilityMeetsArt37Paragraph6 := by decide
example : publicDamageActionMeetsTema940 damage (.legalEntity 10) := by decide
example : ¬ publicDamageActionMeetsTema940 damage (.legalEntity 11) := by decide
example : ¬ publicDamageActionMeetsTema940 damage (.individualAgent 20) := by decide
example : damage.agentRecourseFaultRequirement := by decide
example : ({ damage with agentFaultCertified := .intentional }).agentRecourseFaultRequirement := by decide
example : ¬ ({ damage with agentFaultCertified := .notEstablished }).agentRecourseFaultRequirement := by decide
example : award.agentRecoveryAuthorized := by decide
example : ¬ ({ award with agentRecourseAdjudicationAndOtherLegalConditionsCertified := false }).agentRecoveryAuthorized := by decide
example : ¬ ({ award with victimAwardEnforceableCertified := false }).victimPaymentAuthorized := by decide
example : noFaultAward.victimPaymentAuthorized ∧ ¬ noFaultAward.agentRecoveryAuthorized := by decide

theorem paid40 : PublicLiabilityRecoveryReachable award ⟨40, 0⟩ :=
  .advance .initial (.compensate ⟨0, 0⟩ 40 (by decide) (by decide))
theorem paid100 : PublicLiabilityRecoveryReachable award ⟨100, 0⟩ :=
  .advance paid40 (.compensate ⟨40, 0⟩ 60 (by decide) (by decide))
theorem recovered20 : PublicLiabilityRecoveryReachable award ⟨100, 20⟩ :=
  .advance paid100 (.recover ⟨100, 0⟩ 20 (by decide) (by decide) (by decide))
theorem recovered60 : PublicLiabilityRecoveryReachable award ⟨100, 60⟩ :=
  .advance recovered20 (.recover ⟨100, 20⟩ 40 (by decide) (by decide) (by decide))

example : PublicLiabilityRecoveryReachable award ⟨100, 60⟩ := recovered60
example : PublicLiabilityRecoveryReachable noFaultAward ⟨100, 0⟩ :=
  .advance .initial (.compensate ⟨0, 0⟩ 100 (by decide) (by decide))
example : ¬ PublicLiabilityRecoveryReachable award ⟨101, 0⟩ := by
  intro h
  have bound := public_damage_ledger_cannot_overpay_fixed_victim_award award ⟨101, 0⟩ h
  change 101 ≤ 100 at bound
  omega
example : ¬ PublicLiabilityRecoveryReachable award ⟨100, 61⟩ := by
  intro h
  have bound := (public_liability_recovery_history_preserves_financial_bounds award ⟨100, 61⟩ h).2.2
  change 61 ≤ 60 at bound
  omega
example : ¬ PublicLiabilityRecoveryReachable award ⟨10, 11⟩ := by
  intro h
  have bound := agent_recovery_cannot_exceed_entity_damage_payments award ⟨10, 11⟩ h
  change 11 ≤ 10 at bound
  omega
example : ¬ PublicLiabilityRecoveryReachable noFaultAward ⟨100, 1⟩ := by
  intro h
  have zero := no_established_agent_fault_keeps_recovery_zero noFaultAward ⟨100, 1⟩ (by decide) h
  contradiction
example (after : PublicLiabilityRecoveryState) (step : PublicLiabilityRecoveryStep award ⟨0, 0⟩ after) :
    after.recoveredFromAgent = 0 := by
  cases step with
  | compensate amount authorized withinAward => rfl
  | recover amount authorized withinPaid withinAttributedPart =>
    change 0 + amount ≤ 0 at withinPaid
    change 0 + amount = 0
    omega

end Leis.Tests.PublicCivilLiability
