import Std

/-!
Recortes aritméticos atuais do art. 17 §§ 7º–9º, após ECs 117/2022 e 133/2024.
Dinheiro é contado em unidades mínimas inteiras; tempo, em segundos. Bases de
cálculo e classificação das candidaturas são certificadas. O modelo não
reconstitui gastos, repasses, distribuição regional ou exercícios anteriores.
-/

namespace Leis.Constitution

def meetsPercentageFloor (percent basis allocated : Nat) : Prop := percent * basis ≤ 100 * allocated

instance (percent basis allocated : Nat) : Decidable (meetsPercentageFloor percent basis allocated) := by
  unfold meetsPercentageFloor
  infer_instance

theorem percentage_floor_iff_ceiling (percent basis allocated : Nat) :
    meetsPercentageFloor percent basis allocated ↔ (percent * basis + 99) / 100 ≤ allocated := by
  unfold meetsPercentageFloor
  omega

theorem percentage_floor_monotone {percent basis first second : Nat}
    (floor : meetsPercentageFloor percent basis first) (increase : first ≤ second) :
    meetsPercentageFloor percent basis second := by
  exact Nat.le_trans floor (Nat.mul_le_mul_left 100 increase)

structure WomenProgramBudget where
  totalPartyFund : Nat
  womenPoliticalParticipationPrograms : Nat
  allocationBound : womenPoliticalParticipationPrograms ≤ totalPartyFund

def womenProgramsMeetArt17Paragraph7 (budget : WomenProgramBudget) : Prop :=
  meetsPercentageFloor 5 budget.totalPartyFund budget.womenPoliticalParticipationPrograms

instance (budget : WomenProgramBudget) : Decidable (womenProgramsMeetArt17Paragraph7 budget) := by
  unfold womenProgramsMeetArt17Paragraph7
  infer_instance

theorem five_percent_program_floor_cannot_round_down :
    ¬ womenProgramsMeetArt17Paragraph7 ⟨21, 1, by decide⟩ := by decide

structure WomenCandidateShare where
  allCandidates : Nat
  allPositive : 0 < allCandidates
  womenCandidates : Nat
  womenBound : womenCandidates ≤ allCandidates

/-- Piso de 30% e proporcionalidade se a participação de mulheres for superior.
    O denominador pertinente a cada alocação é uma entrada certificada. -/
def womenCampaignAllocationMeetsArt17Paragraph8 (share : WomenCandidateShare)
    (basis allocated : Nat) : Prop :=
  meetsPercentageFloor 30 basis allocated ∧ share.womenCandidates * basis ≤ share.allCandidates * allocated

instance (share : WomenCandidateShare) (basis allocated : Nat) :
    Decidable (womenCampaignAllocationMeetsArt17Paragraph8 share basis allocated) := by
  unfold womenCampaignAllocationMeetsArt17Paragraph8
  infer_instance

theorem women_allocation_requires_thirty_percent (share : WomenCandidateShare) (basis allocated : Nat)
    (h : womenCampaignAllocationMeetsArt17Paragraph8 share basis allocated) :
    meetsPercentageFloor 30 basis allocated := h.1

theorem women_allocation_monotone (share : WomenCandidateShare) {basis first second : Nat}
    (met : womenCampaignAllocationMeetsArt17Paragraph8 share basis first) (increase : first ≤ second) :
    womenCampaignAllocationMeetsArt17Paragraph8 share basis second := by
  exact ⟨percentage_floor_monotone met.1 increase,
    Nat.le_trans met.2 (Nat.mul_le_mul_left share.allCandidates increase)⟩

/-- Partição disjunta: a interseção de mulheres e pessoas pretas/pardas é
    registrada uma só vez no orçamento e atende a ambas as classificações. -/
structure CampaignFundAllocation where
  basis : Nat
  womenAndBlack : Nat
  womenNotBlack : Nat
  blackNotWomen : Nat
  otherAllocated : Nat
  notAllocated : Nat
  accounting : womenAndBlack + womenNotBlack + blackNotWomen + otherAllocated + notAllocated = basis

def CampaignFundAllocation.women (allocation : CampaignFundAllocation) : Nat :=
  allocation.womenAndBlack + allocation.womenNotBlack

def CampaignFundAllocation.black (allocation : CampaignFundAllocation) : Nat :=
  allocation.womenAndBlack + allocation.blackNotWomen

def CampaignFundAllocation.womenOrBlack (allocation : CampaignFundAllocation) : Nat :=
  allocation.womenAndBlack + allocation.womenNotBlack + allocation.blackNotWomen

theorem campaign_allocation_union_within_budget (allocation : CampaignFundAllocation) :
    allocation.womenOrBlack ≤ allocation.basis := by
  have := allocation.accounting
  unfold CampaignFundAllocation.womenOrBlack
  omega

theorem campaign_quota_intersection_accounted_once (allocation : CampaignFundAllocation) :
    allocation.women + allocation.black = allocation.womenOrBlack + allocation.womenAndBlack := by
  unfold CampaignFundAllocation.women CampaignFundAllocation.black CampaignFundAllocation.womenOrBlack
  omega

theorem women_allocation_within_budget (allocation : CampaignFundAllocation) :
    allocation.women ≤ allocation.basis := by
  have := allocation.accounting
  unfold CampaignFundAllocation.women
  omega

theorem black_allocation_within_budget (allocation : CampaignFundAllocation) :
    allocation.black ≤ allocation.basis := by
  have := allocation.accounting
  unfold CampaignFundAllocation.black
  omega

structure CampaignAirtimeAllocation where
  totalSeconds : Nat
  womenSeconds : Nat
  bound : womenSeconds ≤ totalSeconds

structure PartyCampaignResourcePlan where
  fefc : CampaignFundAllocation
  fefcShare : WomenCandidateShare
  campaignPartyFund : CampaignFundAllocation
  partyFundShare : WomenCandidateShare
  airtime : CampaignAirtimeAllocation
  airtimeShare : WomenCandidateShare

def womenCampaignQuotasMeetArt17Paragraph8 (plan : PartyCampaignResourcePlan) : Prop :=
  womenCampaignAllocationMeetsArt17Paragraph8 plan.fefcShare plan.fefc.basis plan.fefc.women ∧
  womenCampaignAllocationMeetsArt17Paragraph8 plan.partyFundShare plan.campaignPartyFund.basis plan.campaignPartyFund.women ∧
  womenCampaignAllocationMeetsArt17Paragraph8 plan.airtimeShare plan.airtime.totalSeconds plan.airtime.womenSeconds

/-- O § 9º trata de recursos financeiros; não cria aqui piso de rádio/TV por raça. -/
def blackCampaignFundingMeetsArt17Paragraph9 (plan : PartyCampaignResourcePlan) : Prop :=
  meetsPercentageFloor 30 plan.fefc.basis plan.fefc.black ∧
  meetsPercentageFloor 30 plan.campaignPartyFund.basis plan.campaignPartyFund.black

instance (plan : PartyCampaignResourcePlan) : Decidable (womenCampaignQuotasMeetArt17Paragraph8 plan) := by
  unfold womenCampaignQuotasMeetArt17Paragraph8
  infer_instance

instance (plan : PartyCampaignResourcePlan) : Decidable (blackCampaignFundingMeetsArt17Paragraph9 plan) := by
  unfold blackCampaignFundingMeetsArt17Paragraph9
  infer_instance

theorem one_fund_cannot_compensate_other_women_quota (plan : PartyCampaignResourcePlan)
    (shortfall : ¬ womenCampaignAllocationMeetsArt17Paragraph8 plan.partyFundShare
      plan.campaignPartyFund.basis plan.campaignPartyFund.women) :
    ¬ womenCampaignQuotasMeetArt17Paragraph8 plan := by
  intro met
  exact shortfall met.2.1

theorem one_fund_cannot_compensate_other_black_quota (plan : PartyCampaignResourcePlan)
    (shortfall : ¬ meetsPercentageFloor 30 plan.campaignPartyFund.basis plan.campaignPartyFund.black) :
    ¬ blackCampaignFundingMeetsArt17Paragraph9 plan := by
  intro met
  exact shortfall met.2

theorem thirty_percent_overlap_can_meet_both_funding_floors :
    ∃ allocation : CampaignFundAllocation, allocation.basis = 100 ∧ allocation.womenOrBlack = 30 ∧
      meetsPercentageFloor 30 allocation.basis allocation.women ∧
      meetsPercentageFloor 30 allocation.basis allocation.black := by
  exact ⟨⟨100, 30, 0, 0, 70, 0, by decide⟩, rfl, rfl, by decide, by decide⟩

end Leis.Constitution
