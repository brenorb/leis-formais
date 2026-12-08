import Leis

namespace Leis.Tests.PartyResourceQuotas

open Constitution

def womenShare30 : WomenCandidateShare := ⟨10, by decide, 3, by decide⟩
def womenShare40 : WomenCandidateShare := ⟨10, by decide, 4, by decide⟩
def overlap30 : CampaignFundAllocation := ⟨100, 30, 0, 0, 70, 0, by decide⟩
def overlap40 : CampaignFundAllocation := ⟨100, 30, 10, 0, 60, 0, by decide⟩

def validPlan : PartyCampaignResourcePlan :=
  ⟨overlap30, womenShare30, overlap30, womenShare30, ⟨100, 30, by decide⟩, womenShare30⟩

def unevenPlan : PartyCampaignResourcePlan :=
  { validPlan with
    fefc := ⟨100, 30, 30, 0, 40, 0, by decide⟩
    campaignPartyFund := ⟨100, 5, 0, 25, 70, 0, by decide⟩ }

example : womenProgramsMeetArt17Paragraph7 ⟨100, 5, by decide⟩ := by decide
example : ¬ womenProgramsMeetArt17Paragraph7 ⟨100, 4, by decide⟩ := by decide
example : ¬ womenProgramsMeetArt17Paragraph7 ⟨21, 1, by decide⟩ := by decide
example : womenProgramsMeetArt17Paragraph7 ⟨21, 2, by decide⟩ := by decide
example : meetsPercentageFloor 5 0 0 := by decide
example : womenCampaignQuotasMeetArt17Paragraph8 validPlan := by decide
example : blackCampaignFundingMeetsArt17Paragraph9 validPlan := by decide
example : overlap30.womenOrBlack = 30 := by decide
example : overlap30.women + overlap30.black = 60 := by decide
example : ¬ womenCampaignAllocationMeetsArt17Paragraph8 womenShare40 100 30 := by decide
example : womenCampaignAllocationMeetsArt17Paragraph8 womenShare40 100 40 := by decide
example : ¬ womenCampaignAllocationMeetsArt17Paragraph8 ⟨3, by decide, 1, by decide⟩ 100 33 := by decide
example : womenCampaignAllocationMeetsArt17Paragraph8 ⟨3, by decide, 1, by decide⟩ 100 34 := by decide
example : ¬ womenCampaignQuotasMeetArt17Paragraph8 { validPlan with airtimeShare := womenShare40 } := by decide
example : womenCampaignQuotasMeetArt17Paragraph8
    ⟨overlap40, womenShare40, overlap40, womenShare40, ⟨100, 40, by decide⟩, womenShare40⟩ := by decide
example : meetsPercentageFloor 30 (unevenPlan.fefc.basis + unevenPlan.campaignPartyFund.basis)
    (unevenPlan.fefc.women + unevenPlan.campaignPartyFund.women) := by decide
example : ¬ womenCampaignQuotasMeetArt17Paragraph8 unevenPlan := by decide
example : blackCampaignFundingMeetsArt17Paragraph9 unevenPlan := by decide
example : ¬ blackCampaignFundingMeetsArt17Paragraph9
    { validPlan with campaignPartyFund := ⟨100, 29, 1, 0, 70, 0, by decide⟩ } := by decide
example : ¬ womenCampaignQuotasMeetArt17Paragraph8
    { validPlan with fefc := ⟨100, 0, 0, 0, 0, 100, by decide⟩ } := by decide

end Leis.Tests.PartyResourceQuotas
