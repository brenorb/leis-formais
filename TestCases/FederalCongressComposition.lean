import Leis

namespace Leis.Tests.FederalCongressComposition
open Constitution

-- Unidades e distribuição hipotéticas: não descrevem a composição brasileira atual.
def stateUnit : CongressRepresentationUnit := ⟨0, .state, 8, 3, .proportional, some .majoritarian⟩
def districtUnit : CongressRepresentationUnit := ⟨1, .federalDistrict, 10, 3, .proportional, some .majoritarian⟩
def territoryUnit : CongressRepresentationUnit := ⟨2, .territory, 4, 0, .proportional, none⟩
def authority : DeputyApportionmentAuthority := ⟨.complementaryLaw, true, true⟩
def composition : FederalCongressComposition :=
  ⟨[.chamber, .senate], [stateUnit, districtUnit, territoryUnit], true, authority⟩

example : congressHousesMeetArt44 [.chamber, .senate] := by decide
example : congressHousesMeetArt44 [.senate, .chamber] := by decide
example : ¬ congressHousesMeetArt44 [.chamber] := by decide
example : ¬ congressHousesMeetArt44 [.senate, .chamber, .senate] := by decide
example : stateUnit.meetsArt45And46 := by decide
example : ({ stateUnit with deputies := 70 }).meetsArt45And46 := by decide
example : ¬ ({ stateUnit with deputies := 7 }).meetsArt45And46 := by decide
example : ¬ ({ stateUnit with deputies := 71 }).meetsArt45And46 := by decide
example : ¬ ({ stateUnit with chamberElection := .majoritarian }).meetsArt45And46 := by decide
example : ¬ ({ stateUnit with senateElection := some .proportional }).meetsArt45And46 := by decide
example : ¬ ({ districtUnit with senators := 2 }).meetsArt45And46 := by decide
example : territoryUnit.meetsArt45And46 := by decide
example : ¬ ({ territoryUnit with deputies := 8 }).meetsArt45And46 := by decide
example : ¬ ({ territoryUnit with senators := 3 }).meetsArt45And46 := by decide
example : ¬ ({ territoryUnit with senateElection := some .majoritarian }).meetsArt45And46 := by decide
example : composition.meetsModeledArt44To46 := by decide
example : composition.chamberMembers = 22 ∧ composition.senateMembers = 6 := by decide
example : composition.senateRepresentedUnitCount = 2 := by decide
example : ¬ ({ composition with completeUnitsAndConstitutionalStatusQualifiedCertified := false }).meetsModeledArt44To46 := by decide
example : ¬ ({ composition with units := [stateUnit, territoryUnit] }).meetsModeledArt44To46 := by decide
example : ¬ ({ composition with units := [stateUnit, districtUnit, { districtUnit with identity := 3 }] }).meetsModeledArt44To46 := by decide
example : ¬ ({ composition with units := [stateUnit, districtUnit, { territoryUnit with identity := 0 }] }).meetsModeledArt44To46 := by decide
example : ¬ ({ authority with instrument := .ordinaryLawAlone }).meetsArt45Paragraph1Recut := by decide
example : ¬ ({ authority with instrument := .electoralCourtResolutionAlone }).meetsArt45Paragraph1Recut := by decide
example : ¬ ({ authority with applicableLawAndPopulationBasisQualifiedCertified := false }).meetsArt45Paragraph1Recut := by decide
example : ¬ ({ authority with requiredPriorElectionYearAdjustmentsAndJudicialConditionsMetCertified := false }).meetsArt45Paragraph1Recut := by decide
example : legislatureDurationMeetsArt44 ⟨4, false, true⟩ := by decide
example : ¬ legislatureDurationMeetsArt44 ⟨4, true, true⟩ := by decide
example : ¬ legislatureDurationMeetsArt44 ⟨4, false, false⟩ := by decide
example : senatorDurationMeetsArt46Paragraph1 ⟨8, false, true⟩ := by decide
example : ¬ senatorDurationMeetsArt46Paragraph1 ⟨4, false, true⟩ := by decide
example : senateRenewalMeetsArt46Paragraph2 .oneThird .twoThirds ⟨4, false, true⟩ := by decide
example : senateRenewalMeetsArt46Paragraph2 .twoThirds .oneThird ⟨4, false, true⟩ := by decide
example : ¬ senateRenewalMeetsArt46Paragraph2 .oneThird .oneThird ⟨4, false, true⟩ := by decide
example : ¬ senateRenewalMeetsArt46Paragraph2 .oneThird .twoThirds ⟨8, false, true⟩ := by decide
example : (SenatorialElectionTicket.mk 5 [6, 7] true).meetsArt46Paragraph3 := by decide
example : ¬ (SenatorialElectionTicket.mk 5 [6] true).meetsArt46Paragraph3 := by decide
example : ¬ (SenatorialElectionTicket.mk 5 [6, 6] true).meetsArt46Paragraph3 := by decide
example : ¬ (SenatorialElectionTicket.mk 5 [5, 7] true).meetsArt46Paragraph3 := by decide
example : ¬ (SenatorialElectionTicket.mk 5 [6, 7] false).meetsArt46Paragraph3 := by decide

-- O mesmo cadastro fornece os denominadores das duas votações do projeto.
def cfg : BillConfiguration := composition.billConfiguration .ordinary .chamber
def draft : BillState := initialBillState "texto hipotético com composição certificada"
def first : BillState := ({ draft with stage := .firstHouseApproved }.markApproval .chamber)
def both : BillState := ({ first with stage := .bothHousesApproved }.markApproval .senate)
def sent : BillState := { both with stage := .sentToPresident }
def sanctioned : BillState := { sent with stage := .expresslySanctioned }
def promulgated : BillState := { sanctioned with stage := .promulgated }
def chamberBallot : Ballot 22 := ⟨22, 12, 10, 0, by decide, by decide⟩
def senateBallot : Ballot 6 := ⟨6, 4, 2, 0, by decide, by decide⟩

theorem history : CompositionCheckedBillHistory composition .ordinary .chamber draft.text promulgated := by
  refine ⟨by decide, ?_⟩
  have h1 : BillReachable cfg draft.text first :=
    .next .initial (.firstApproval draft rfl chamberBallot (by change ordinaryApproved chamberBallot; decide))
  have h2 : BillReachable cfg draft.text both :=
    .next h1 (.reviewApproval first rfl senateBallot (by change ordinaryApproved senateBallot; decide))
  have h3 : BillReachable cfg draft.text sent := .next h2 (.sendToPresident both rfl)
  have h4 : BillReachable cfg draft.text sanctioned := .next h3 (.expressSanction sent rfl)
  exact .next h4 (.promulgateExpressly sanctioned rfl)

example : promulgated.sameTextApprovedByBoth :=
  composition_checked_promulgated_bill_retains_bicameral_text_approval composition .ordinary .chamber
    draft.text promulgated history rfl

end Leis.Tests.FederalCongressComposition
