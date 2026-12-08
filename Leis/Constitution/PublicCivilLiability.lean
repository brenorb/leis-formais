import Std.Tactic

/-!
Art. 37 § 6º, com recortes dos Temas 130 e 940 do STF. Dano, nexo,
qualificação da atuação e excludentes são fatos jurídicos certificados.
O histórico financeiro supõe condenação exigível com valores já fixados;
juros, despesas, correção, pluralidade de réus e outras vias ficam fora dele.
-/
namespace Leis.Constitution

inductive PublicLiabilityEntityClass where
  | publicLawLegalEntity
  | privateLawPublicServiceProvider
  | other
  deriving DecidableEq, Repr

inductive PublicAgentFault where
  | intentional
  | negligent
  | notEstablished
  deriving DecidableEq, Repr

structure PublicServiceDamage where
  entityIdentity : Nat
  agentIdentity : Nat
  entityClass : PublicLiabilityEntityClass
  agentActedInPublicCapacityCertified : Bool
  thirdPartyDamageLegallyQualifiedCertified : Bool
  legallySufficientCausalConnectionCertified : Bool
  objectiveLiabilityRegimeApplicableCertified : Bool
  noExtinguishingExclusionCertified : Bool
  victimIsServiceUser : Bool
  agentFaultCertified : PublicAgentFault
  deriving DecidableEq, Repr

def PublicServiceDamage.entityLiabilityMeetsArt37Paragraph6 (damage : PublicServiceDamage) : Prop :=
  damage.entityClass ≠ .other ∧ damage.agentActedInPublicCapacityCertified = true ∧
  damage.thirdPartyDamageLegallyQualifiedCertified = true ∧ damage.legallySufficientCausalConnectionCertified = true ∧
  damage.objectiveLiabilityRegimeApplicableCertified = true ∧ damage.noExtinguishingExclusionCertified = true

instance (damage : PublicServiceDamage) : Decidable damage.entityLiabilityMeetsArt37Paragraph6 := by
  unfold PublicServiceDamage.entityLiabilityMeetsArt37Paragraph6; infer_instance

theorem entity_objective_liability_does_not_require_agent_fault_established
    (damage : PublicServiceDamage) (fault : PublicAgentFault) :
    ({ damage with agentFaultCertified := fault }).entityLiabilityMeetsArt37Paragraph6 ↔
    damage.entityLiabilityMeetsArt37Paragraph6 := Iff.rfl

theorem public_service_nonuser_not_excluded_from_objective_liability
    (damage : PublicServiceDamage) :
    ({ damage with victimIsServiceUser := false }).entityLiabilityMeetsArt37Paragraph6 ↔
    ({ damage with victimIsServiceUser := true }).entityLiabilityMeetsArt37Paragraph6 := Iff.rfl

theorem public_entity_status_does_not_replace_causal_connection (damage : PublicServiceDamage) :
    ¬ ({ damage with legallySufficientCausalConnectionCertified := false }).entityLiabilityMeetsArt37Paragraph6 := by
  simp [PublicServiceDamage.entityLiabilityMeetsArt37Paragraph6]

theorem private_person_without_public_service_qualification_not_in_paragraph6_route
    (damage : PublicServiceDamage) :
    ¬ ({ damage with entityClass := .other }).entityLiabilityMeetsArt37Paragraph6 := by
  simp [PublicServiceDamage.entityLiabilityMeetsArt37Paragraph6]

inductive PublicLiabilityDefendant where
  | legalEntity (identity : Nat)
  | individualAgent (identity : Nat)
  | other
  deriving DecidableEq, Repr

/-- Passive standing under Tema 940 in an already qualified § 6º claim. -/
def publicDamageActionMeetsTema940 (damage : PublicServiceDamage) (defendant : PublicLiabilityDefendant) : Prop :=
  damage.entityLiabilityMeetsArt37Paragraph6 ∧ defendant = .legalEntity damage.entityIdentity

instance (damage : PublicServiceDamage) (defendant : PublicLiabilityDefendant) :
    Decidable (publicDamageActionMeetsTema940 damage defendant) := by
  unfold publicDamageActionMeetsTema940; infer_instance

theorem initial_public_damage_action_not_directed_to_individual_agent
    (damage : PublicServiceDamage) (identity : Nat) :
    ¬ publicDamageActionMeetsTema940 damage (.individualAgent identity) := by
  simp [publicDamageActionMeetsTema940]

def PublicServiceDamage.agentRecourseFaultRequirement (damage : PublicServiceDamage) : Prop :=
  damage.agentFaultCertified = .intentional ∨ damage.agentFaultCertified = .negligent

instance (damage : PublicServiceDamage) : Decidable damage.agentRecourseFaultRequirement := by
  unfold PublicServiceDamage.agentRecourseFaultRequirement; infer_instance

theorem objective_entity_liability_does_not_establish_agent_recourse (damage : PublicServiceDamage) :
    ¬ ({ damage with agentFaultCertified := .notEstablished }).agentRecourseFaultRequirement := by
  simp [PublicServiceDamage.agentRecourseFaultRequirement]

structure PublicCivilAward where
  damage : PublicServiceDamage
  victimCompensationAward : Nat
  agentAttributedDamageLimit : Nat
  victimAwardEnforceableCertified : Bool
  agentRecourseAdjudicationAndOtherLegalConditionsCertified : Bool
  deriving DecidableEq, Repr

def PublicCivilAward.victimPaymentAuthorized (award : PublicCivilAward) : Prop :=
  award.damage.entityLiabilityMeetsArt37Paragraph6 ∧ award.victimAwardEnforceableCertified = true

def PublicCivilAward.agentRecoveryAuthorized (award : PublicCivilAward) : Prop :=
  award.victimPaymentAuthorized ∧ award.damage.agentRecourseFaultRequirement ∧
  award.agentRecourseAdjudicationAndOtherLegalConditionsCertified = true

instance (award : PublicCivilAward) : Decidable award.victimPaymentAuthorized := by
  unfold PublicCivilAward.victimPaymentAuthorized; infer_instance
instance (award : PublicCivilAward) : Decidable award.agentRecoveryAuthorized := by
  unfold PublicCivilAward.agentRecoveryAuthorized; infer_instance

structure PublicLiabilityRecoveryState where
  paidToVictim : Nat
  recoveredFromAgent : Nat
  deriving DecidableEq, Repr

/-- A fixed-award, single-entity/single-agent damage-principal ledger. -/
inductive PublicLiabilityRecoveryStep (award : PublicCivilAward) :
    PublicLiabilityRecoveryState → PublicLiabilityRecoveryState → Prop where
  | compensate (before : PublicLiabilityRecoveryState) (amount : Nat)
      (authorized : award.victimPaymentAuthorized)
      (withinAward : before.paidToVictim + amount ≤ award.victimCompensationAward) :
      PublicLiabilityRecoveryStep award before { before with paidToVictim := before.paidToVictim + amount }
  | recover (before : PublicLiabilityRecoveryState) (amount : Nat)
      (authorized : award.agentRecoveryAuthorized)
      (withinPaid : before.recoveredFromAgent + amount ≤ before.paidToVictim)
      (withinAttributedPart : before.recoveredFromAgent + amount ≤ award.agentAttributedDamageLimit) :
      PublicLiabilityRecoveryStep award before { before with recoveredFromAgent := before.recoveredFromAgent + amount }

inductive PublicLiabilityRecoveryReachable (award : PublicCivilAward) : PublicLiabilityRecoveryState → Prop where
  | initial : PublicLiabilityRecoveryReachable award ⟨0, 0⟩
  | advance {before after : PublicLiabilityRecoveryState}
      (history : PublicLiabilityRecoveryReachable award before)
      (step : PublicLiabilityRecoveryStep award before after) : PublicLiabilityRecoveryReachable award after

theorem public_liability_recovery_history_preserves_financial_bounds
    (award : PublicCivilAward) (state : PublicLiabilityRecoveryState)
    (h : PublicLiabilityRecoveryReachable award state) :
    state.paidToVictim ≤ award.victimCompensationAward ∧
    state.recoveredFromAgent ≤ state.paidToVictim ∧
    state.recoveredFromAgent ≤ award.agentAttributedDamageLimit := by
  induction h with
  | initial => simp
  | advance history step ih =>
    cases step with
    | compensate amount authorized withinAward =>
      simp only at *
      constructor
      · exact withinAward
      · constructor
        · have previous := ih.2.1; omega
        · exact ih.2.2
    | recover amount authorized withinPaid withinAttributedPart =>
      exact ⟨ih.1, withinPaid, withinAttributedPart⟩

theorem public_damage_ledger_cannot_overpay_fixed_victim_award
    (award : PublicCivilAward) (state : PublicLiabilityRecoveryState)
    (h : PublicLiabilityRecoveryReachable award state) :
    state.paidToVictim ≤ award.victimCompensationAward :=
  (public_liability_recovery_history_preserves_financial_bounds award state h).1

theorem agent_recovery_cannot_exceed_entity_damage_payments
    (award : PublicCivilAward) (state : PublicLiabilityRecoveryState)
    (h : PublicLiabilityRecoveryReachable award state) : state.recoveredFromAgent ≤ state.paidToVictim :=
  (public_liability_recovery_history_preserves_financial_bounds award state h).2.1

theorem positive_agent_recovery_requires_established_fault
    (award : PublicCivilAward) (state : PublicLiabilityRecoveryState)
    (h : PublicLiabilityRecoveryReachable award state) (positive : 0 < state.recoveredFromAgent) :
    award.damage.agentRecourseFaultRequirement := by
  induction h with
  | initial => simp at positive
  | advance history step ih =>
    cases step with
    | compensate amount authorized withinAward => exact ih positive
    | recover amount authorized withinPaid withinAttributedPart => exact authorized.2.1

theorem no_established_agent_fault_keeps_recovery_zero
    (award : PublicCivilAward) (state : PublicLiabilityRecoveryState)
    (noFault : award.damage.agentFaultCertified = .notEstablished)
    (h : PublicLiabilityRecoveryReachable award state) : state.recoveredFromAgent = 0 := by
  have unavailable : ¬ award.damage.agentRecourseFaultRequirement := by
    simp [PublicServiceDamage.agentRecourseFaultRequirement, noFault]
  by_cases positive : 0 < state.recoveredFromAgent
  · exact False.elim (unavailable (positive_agent_recovery_requires_established_fault award state h positive))
  · omega

end Leis.Constitution
