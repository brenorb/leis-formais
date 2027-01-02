import Leis
import TestCases.PoliticalRights
import TestCases.PartyPerformance
import TestCases.PoliticalParties
import TestCases.PartyResourceQuotas
import TestCases.EC141WorkTime
import TestCases.IndividualLabourRights
import TestCases.SocialCollectiveRights
import TestCases.ConstitutionalRemedies
import TestCases.CustodyGuarantees
import TestCases.ProceduralGuarantees
import TestCases.CriminalGuarantees
import TestCases.HumanRightsTreaties
import TestCases.PropertyGuarantees
import TestCases.FundamentalFreedoms
import TestCases.InformationPrivacy
import TestCases.CreativeEconomicRights
import TestCases.LegalCertaintyCustody
import TestCases.RightsFramework
import TestCases.FederativeOrganization
import TestCases.UnionAssets
import TestCases.LegislativeCompetence
import TestCases.UnionMaterialCompetence
import TestCases.ConcurrentCompetence
import TestCases.FederalInterventionGrounds
import TestCases.FederalInterventionProcedure
import TestCases.PublicRecruitment
import TestCases.PublicAccumulation
import TestCases.PublicCivilLiability
import TestCases.PublicServiceStability
import TestCases.AdministrativeEntities
import TestCases.PublicProcurement
import TestCases.AdministrativeGovernance
import TestCases.PublicRemunerationRules
import TestCases.PublicPayCeiling
import TestCases.PublicServicePersonnel
import TestCases.PublicServiceCollectiveRights
import TestCases.DisabilityPublicAccess
import TestCases.AdministrativeImprobity
import TestCases.PublicServiceTransitions
import TestCases.FederalCongressComposition
import TestCases.ParliamentaryCommittees
import TestCases.ParliamentaryOversight
import TestCases.LegislativeCalendar
import TestCases.Taxation

namespace Leis.Tests

open Constitution

/-- Exemplos com todos os membros presentes; totais são parâmetros de teste. -/
def fullBallot (members yes : Nat) (bound : yes ≤ members := by omega) : Ballot members :=
  ⟨members, yes, members - yes, 0, Nat.le_refl _, by omega⟩

-- Art. 47: presença de 257 membros não implica 257 votos favoráveis.
def ordinaryExample : Ballot 513 := ⟨257, 129, 128, 0, by decide, by decide⟩
example : ordinaryApproved ordinaryExample := by decide
example : ¬ complementaryApproved ordinaryExample := by decide

-- Abstencionistas contam como presentes, não como votos favoráveis.
def abstentionExample : Ballot 513 := ⟨257, 1, 0, 256, by decide, by decide⟩
example : ordinaryApproved abstentionExample := by decide
example : ¬ complementaryApproved abstentionExample := by decide

def absentQuorum : Ballot 513 := ⟨256, 256, 0, 0, by decide, by decide⟩
example : ¬ ordinaryApproved absentQuorum := by decide
example : complementaryApproved (fullBallot 513 257) := by decide
example : ¬ complementaryApproved (fullBallot 513 256) := by decide

def successfulAmendment : AmendmentVotes 513 81 :=
  ⟨fullBallot 513 308, fullBallot 513 308, fullBallot 81 49, fullBallot 81 49,
   by decide, by decide⟩

def failedLastRound : AmendmentVotes 513 81 :=
  { successfulAmendment with senateSecond := fullBallot 81 48 }

example : successfulAmendment.approved := by decide
example : ¬ failedLastRound.approved := by decide

-- Maioria conjunta não substitui aprovação no Senado: 513 + 48 votos bastariam
-- para 3/5 de 594, mas o Senado não atingiu seu próprio quórum de 49.
def unequalHouses : AmendmentVotes 513 81 :=
  ⟨fullBallot 513 513, fullBallot 513 513, fullBallot 81 48, fullBallot 81 48,
   by decide, by decide⟩
example : threeFifths (513 + 81) (513 + 48) := by decide
example : ¬ unequalHouses.approved := by decide

def presidentialProposal : AmendmentInitiative 27 := ⟨.president, [], by simp⟩
def deputyProposal (n : Nat) : AmendmentInitiative 27 := ⟨.deputies n, [], by simp⟩
def senatorProposal (n : Nat) : AmendmentInitiative 27 := ⟨.senators n, [], by simp⟩

example : initiativeValid 513 81 (deputyProposal 171) := by decide
example : ¬ initiativeValid 513 81 (deputyProposal 170) := by decide
example : initiativeValid 513 81 (senatorProposal 27) := by decide
example : ¬ initiativeValid 513 81 (senatorProposal 26) := by decide
example : ¬ initiativeValid 513 81 (deputyProposal 514) := by decide

def normalContext : EmergencyContext := ⟨false, false, false⟩
def safeChange : ProtectedChange := ⟨false, false, false, false⟩

example : amendmentPasses presidentialProposal normalContext safeChange
    successfulAmendment false true := by decide
example : ¬ amendmentPasses presidentialProposal ⟨true, false, false⟩ safeChange
    successfulAmendment false true := by decide
example : ¬ amendmentPasses presidentialProposal normalContext ⟨false, false, true, false⟩
    successfulAmendment false true := by decide
example : ¬ amendmentPasses presidentialProposal normalContext safeChange
    successfulAmendment true true := by decide
example : amendmentPasses presidentialProposal normalContext safeChange
    successfulAmendment true false := by decide

def endorsingAssemblies : List (AssemblyEndorsement 27) :=
  [⟨0, true⟩, ⟨1, true⟩, ⟨2, true⟩, ⟨3, true⟩, ⟨4, true⟩, ⟨5, true⟩, ⟨6, true⟩,
   ⟨7, true⟩, ⟨8, true⟩, ⟨9, true⟩, ⟨10, true⟩, ⟨11, true⟩, ⟨12, true⟩, ⟨13, true⟩]

def assemblyProposal : AmendmentInitiative 27 :=
  ⟨.assemblies, endorsingAssemblies, by decide⟩
def insufficientAssemblies : AmendmentInitiative 27 :=
  ⟨.assemblies, endorsingAssemblies.take 13, by decide⟩
example : initiativeValid 513 81 assemblyProposal := by decide
example : ¬ initiativeValid 513 81 insufficientAssemblies := by decide

def stateSubscription (id : Fin 27) (signatures : Nat)
    (bound : signatures ≤ 1000 := by omega) : StateSubscriptions 27 :=
  ⟨id, 1000, by decide, signatures, bound⟩

def popularAtThreshold : PopularInitiative 27 where
  nationalElectorate := 100000
  nationalElectoratePositive := by decide
  nationalSignatures := 1000
  nationalBound := by decide
  qualifyingStates := [stateSubscription 0 3, stateSubscription 1 3,
    stateSubscription 2 3, stateSubscription 3 3, stateSubscription 4 3]
  distinctStates := by decide
  stateSignaturesBound := by decide
  stateElectoratesBound := by decide

def popularBelowNationalThreshold : PopularInitiative 27 :=
  { popularAtThreshold with
    nationalSignatures := 999
    nationalBound := by decide
    stateSignaturesBound := by decide }

def popularFourStates : PopularInitiative 27 :=
  { popularAtThreshold with
    qualifyingStates := popularAtThreshold.qualifyingStates.take 4
    distinctStates := by decide
    stateSignaturesBound := by decide
    stateElectoratesBound := by decide }

example : popularAtThreshold.valid := by decide
example : ¬ popularBelowNationalThreshold.valid := by decide
example : ¬ popularFourStates.valid := by decide
example : (stateSubscription 0 3).qualifies := by decide
example : ¬ (stateSubscription 0 2).qualifies := by decide

example : rejectedBillResubmissionAllowed true 513 81 257 0 := by decide
example : rejectedBillResubmissionAllowed true 513 81 0 41 := by decide
example : ¬ rejectedBillResubmissionAllowed true 513 81 256 40 := by decide
example : rejectedBillResubmissionAllowed false 513 81 0 0 := by decide

example : vetoTimely ⟨15⟩ := by decide
example : ¬ vetoTimely ⟨16⟩ := by decide
example : ¬ tacitSanction ⟨15⟩ true := by decide
example : tacitSanction ⟨16⟩ true := by decide
example : ¬ tacitSanction ⟨16⟩ false := by decide
example : vetoCommunicationTimely ⟨48⟩ := by decide
example : ¬ vetoCommunicationTimely ⟨49⟩ := by decide
example : (PartialVetoTarget.mk .inciso true).valid := by decide
example : ¬ (PartialVetoTarget.mk .inciso false).valid := by decide
example : ¬ (PartialVetoTarget.mk .word true).valid := by decide
example : vetoRejected (fullBallot 513 257) (fullBallot 81 41) := by decide
example : ¬ vetoRejected (fullBallot 513 513) (fullBallot 81 40) := by decide
example : ¬ vetoAgendaBlocked ⟨30⟩ false := by decide
example : vetoAgendaBlocked ⟨31⟩ false := by decide
example : ¬ vetoAgendaBlocked ⟨31⟩ true := by decide
example : fallbackPromulgator ⟨48⟩ = .president := by decide
example : fallbackPromulgator ⟨49⟩ = .senatePresident := by decide
example : fallbackPromulgator ⟨96⟩ = .senatePresident := by decide
example : fallbackPromulgator ⟨97⟩ = .senateVicePresident := by decide

example : mpSubjectAllowedUnderArt62 .extraordinaryCredit true := by decide
example : ¬ mpSubjectAllowedUnderArt62 .extraordinaryCredit false := by decide
example : ¬ mpSubjectAllowedUnderArt62 .criminalOrProceduralLaw true := by decide
example : ¬ mpSubjectAllowedUnderArt62 .assetDetentionOrSeizure true := by decide
example : mpIssuanceMeetsModeledConditions true true true .other false := by decide
example : ¬ mpIssuanceMeetsModeledConditions true true false .other false := by decide
example : mpOperationalStatus ⟨60⟩ .pending = .initialPeriod := by decide
example : mpOperationalStatus ⟨61⟩ .pending = .extendedPeriod := by decide
example : mpOperationalStatus ⟨120⟩ .pending = .extendedPeriod := by decide
example : mpOperationalStatus ⟨121⟩ .pending = .lostEfficacy := by decide
example : mpOperationalStatus ⟨121⟩ .alteredConversionBillAwaitingDecision =
    .maintainedByParagraph12 := by decide
example : ¬ mpReissuanceAllowed true true := by decide
example : mpReissuanceAllowed true false := by decide
example : ¬ relationsPreservedByMP ⟨60⟩ false true := by decide
example : relationsPreservedByMP ⟨61⟩ false true := by decide
example : ¬ relationsPreservedByMP ⟨61⟩ true true := by decide
example : ¬ relationsPreservedByMP ⟨61⟩ false false := by decide

example : ¬ expenditureAmendmentAllowedUnderArt63 .presidentExclusiveInitiative true false := by decide
example : expenditureAmendmentAllowedUnderArt63 .presidentExclusiveInitiative true true := by decide
example : ¬ expenditureAmendmentAllowedUnderArt63
    .administrativeServicesOfConstitutionalBodies true true := by decide
example : expenditureAmendmentAllowedUnderArt63
    .administrativeServicesOfConstitutionalBodies false false := by decide
example : ¬ presidentialUrgencyBlocksAgenda true true false ⟨45⟩ false false := by decide
example : presidentialUrgencyBlocksAgenda true true false ⟨46⟩ false false := by decide
example : ¬ presidentialUrgencyBlocksAgenda true true true ⟨46⟩ false false := by decide
example : ¬ presidentialUrgencyBlocksAgenda true true false ⟨46⟩ false true := by decide
example : senateAmendmentsWithinUrgencyWindow ⟨10⟩ := by decide
example : ¬ senateAmendmentsWithinUrgencyWindow ⟨11⟩ := by decide

def delegationResolution : DelegationResolution := ⟨true, true, true, true⟩
example : delegationMeetsModeledConditions true .other delegationResolution := by decide
example : ¬ delegationMeetsModeledConditions true .complementaryLaw delegationResolution := by decide
example : ¬ delegationMeetsModeledConditions false .other delegationResolution := by decide
example : delegatedReviewConforms delegationResolution 1 0 := by decide
example : ¬ delegatedReviewConforms delegationResolution 1 1 := by decide
example : ¬ delegatedReviewConforms delegationResolution 2 0 := by decide

example : ¬ (HomeEntryContext.mk false false false false false true).meetsArt5XI := by decide
example : (HomeEntryContext.mk false false false false true true).meetsArt5XI := by decide
example : (HomeEntryContext.mk false true false false false false).meetsArt5XI := by decide
example : (HomeEntryContext.mk false false true false false false).meetsArt5XI := by decide
example : (HomeEntryContext.mk true false false false false false).meetsArt5XI := by decide
example : (MeetingContext.mk true true true false true).meetsArt5XVI := by decide
example : ¬ (MeetingContext.mk true true true true true).meetsArt5XVI := by decide
example : ¬ (MeetingContext.mk true false true false true).meetsArt5XVI := by decide
example : associationRestrictionMeetsArt5XIX .activitySuspension true false := by decide
example : ¬ associationRestrictionMeetsArt5XIX .compulsoryDissolution true false := by decide
example : associationRestrictionMeetsArt5XIX .compulsoryDissolution true true := by decide
example : criminalLegalityMeetsArt5XXXIX 100 90 95 := by decide
example : ¬ criminalLegalityMeetsArt5XXXIX 100 101 95 := by decide
example : ¬ criminalLegalityMeetsArt5XXXIX 100 90 101 := by decide
example : ¬ penalTemporalApplicationMeetsArt5XL 100 101 false := by decide
example : penalTemporalApplicationMeetsArt5XL 100 101 true := by decide
example : ¬ penaltyKindMeetsArt5XLVII .death false := by decide
example : penaltyKindMeetsArt5XLVII .death true := by decide
example : ¬ penaltyKindMeetsArt5XLVII .cruel true := by decide
example : ¬ penaltyKindMeetsArt5XLVII .perpetual true := by decide

def procedureConfig : BillConfiguration := ⟨.complementary, 513, 81, .chamber⟩
def procedureDraft : BillState := initialBillState "versão 1"
def procedureFirst : BillState := ⟨.firstHouseApproved, "versão 1", some "versão 1", none⟩
def procedureReturned : BillState :=
  ⟨.returnedWithAmendment, "versão 2", some "versão 1", some "versão 2"⟩
def procedureBoth : BillState :=
  ⟨.bothHousesApproved, "versão 2", some "versão 2", some "versão 2"⟩
def procedureSent : BillState := { procedureBoth with stage := .sentToPresident }
def procedureTacit : BillState := { procedureSent with stage := .tacitlySanctioned }
def procedurePromulgated : BillState := { procedureTacit with stage := .promulgated }

theorem procedureFirstReachable : BillReachable procedureConfig "versão 1" procedureFirst := by
  exact .next .initial (.firstApproval procedureDraft rfl (fullBallot 513 257)
    (by change absoluteMajority 513 257; decide))

theorem procedureReturnedReachable : BillReachable procedureConfig "versão 1" procedureReturned := by
  exact .next procedureFirstReachable
    (.reviewAmendment procedureFirst rfl "versão 2" (fullBallot 81 41)
      (by change absoluteMajority 81 41; decide))

theorem procedureBothReachable : BillReachable procedureConfig "versão 1" procedureBoth := by
  exact .next procedureReturnedReachable
    (.acceptReturnedVersion procedureReturned rfl (fullBallot 513 257)
      (by change absoluteMajority 513 257; decide))

theorem procedureSentReachable : BillReachable procedureConfig "versão 1" procedureSent := by
  exact .next procedureBothReachable (.sendToPresident procedureBoth rfl)

theorem procedureTacitReachable : BillReachable procedureConfig "versão 1" procedureTacit := by
  exact .next procedureSentReachable (.tacitSanction procedureSent rfl ⟨16⟩ true (by decide))

example : BillReachable procedureConfig "versão 1" procedurePromulgated := by
  exact .next procedureTacitReachable
    (.promulgateFallback procedureTacit (.inl rfl) ⟨49⟩ .senatePresident (by decide))

example : procedurePromulgated.sameTextApprovedByBoth := by decide
example : ¬ procedureReturned.sameTextApprovedByBoth := by decide

-- Sem novo aceite da Câmara, a versão 2 não pode ser enviada à Presidência.
def bypassReturnedVersion : BillState := { procedureReturned with stage := .sentToPresident }
example : ¬ BillReachable procedureConfig "versão 1" bypassReturnedVersion := by
  intro history
  have approved := sent_bill_has_same_text_approved_by_both procedureConfig "versão 1"
    bypassReturnedVersion history rfl
  have missing : ¬ bypassReturnedVersion.sameTextApprovedByBoth := by decide
  exact missing approved

example : ¬ procedureConfig.kind.votePasses (fullBallot 513 256) := by decide
example : ¬ procedureConfig.kind.votePasses (fullBallot 81 40) := by decide

example (next : BillState) :
    ¬ BillStep procedureConfig { procedureFirst with stage := .archived } next := by
  exact archived_bill_has_no_next_step procedureConfig _ next rfl

-- A derrubada do veto segue para promulgação e mantém a aprovação bicameral.
example : ∃ state, BillReachable procedureConfig "versão 1" state ∧ state.stage = .promulgated := by
  let vetoed := { procedureSent with stage := BillStage.vetoed }
  let overridden := { vetoed with stage := BillStage.vetoOverridden }
  let promulgated := { overridden with stage := BillStage.promulgated }
  have vetoHistory : BillReachable procedureConfig "versão 1" vetoed :=
    .next procedureSentReachable (.veto procedureSent rfl ⟨15⟩ .unconstitutional (by decide))
  have overrideHistory : BillReachable procedureConfig "versão 1" overridden :=
    .next vetoHistory (.overrideVeto vetoed rfl (fullBallot 513 257) (fullBallot 81 41)
      (by constructor <;> decide))
  have finalHistory : BillReachable procedureConfig "versão 1" promulgated :=
    .next overrideHistory (.promulgateFallback overridden (.inr rfl) ⟨97⟩ .senateVicePresident (by decide))
  exact ⟨promulgated, finalHistory, rfl⟩

-- Caminho inverso: lei ordinária iniciada no Senado, sem emendas e com sanção expressa.
example : ∃ state, BillReachable ⟨.ordinary, 513, 81, .senate⟩ "original" state ∧
    state.stage = .promulgated := by
  let cfg : BillConfiguration := ⟨.ordinary, 513, 81, .senate⟩
  let draft := initialBillState "original"
  let first := ({ draft with stage := BillStage.firstHouseApproved }.markApproval .senate)
  let both := ({ first with stage := BillStage.bothHousesApproved }.markApproval .chamber)
  let sent := { both with stage := BillStage.sentToPresident }
  let sanctioned := { sent with stage := BillStage.expresslySanctioned }
  let final := { sanctioned with stage := BillStage.promulgated }
  have firstHistory : BillReachable cfg "original" first :=
    .next .initial (.firstApproval draft rfl (fullBallot 81 41)
      (by change ordinaryApproved (fullBallot 81 41); decide))
  have bothHistory : BillReachable cfg "original" both :=
    .next firstHistory (.reviewApproval first rfl (fullBallot 513 257)
      (by change ordinaryApproved (fullBallot 513 257); decide))
  have sentHistory : BillReachable cfg "original" sent :=
    .next bothHistory (.sendToPresident both rfl)
  have sanctionedHistory : BillReachable cfg "original" sanctioned :=
    .next sentHistory (.expressSanction sent rfl)
  exact ⟨final, .next sanctionedHistory (.promulgateExpressly sanctioned rfl), rfl⟩

example : lawInitiativeMeetsArt61Paragraph1 .armedForcesStrength .president := by decide
example : ¬ lawInitiativeMeetsArt61Paragraph1 .armedForcesStrength .deputyOrSenator := by decide
example : ¬ lawInitiativeMeetsArt61Paragraph1 .armedForcesStrength .citizens := by decide
example : ¬ lawInitiativeMeetsArt61Paragraph1
    .directOrAutarchicPositionsFunctionsJobsOrPay .legislativeCommittee := by decide
example : billIntroductionMeetsModeledRules (states := 27) procedureConfig
    .armedForcesStrength .president none := by decide
example : billIntroductionMeetsModeledRules procedureConfig
    .other .citizens (some popularAtThreshold) := by decide
example : ¬ billIntroductionMeetsModeledRules procedureConfig
    .armedForcesStrength .citizens (some popularAtThreshold) := by decide
example : ¬ billIntroductionMeetsModeledRules procedureConfig
    .other .citizens (some popularBelowNationalThreshold) := by decide
example : ¬ billIntroductionMeetsModeledRules (states := 27) procedureConfig .other .citizens none := by decide
example : ¬ billIntroductionMeetsModeledRules (states := 27)
    { procedureConfig with startingHouse := .senate } .other .president none := by decide

example : IntroducedBillHistory 27 procedureConfig "versão 1" procedureSent := by
  exact ⟨⟨.other, .citizens, some popularAtThreshold, by decide⟩, procedureSentReachable⟩

example : ¬ mpTaxNextYearMeetsArt62Paragraph2 .otherImposto true false := by decide
example : mpTaxNextYearMeetsArt62Paragraph2 .otherImposto true true := by decide
example : mpTaxNextYearMeetsArt62Paragraph2 .otherImposto false false := by decide
example : mpTaxNextYearMeetsArt62Paragraph2 .financialOperations153V true false := by decide
example : mpTaxNextYearMeetsArt62Paragraph2 .extraordinaryWar154II true false := by decide
example : mpMeritMeetsArt62Paragraphs5And9 ⟨some 10, some 11, some 12⟩ .chamber 13 := by decide
example : mpMeritMeetsArt62Paragraphs5And9 ⟨some 10, some 11, some 12⟩ .senate 13 := by decide
example : ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨some 10, some 11, some 12⟩ .jointSession 13 := by decide
example : ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨some 13, some 11, some 12⟩ .senate 13 := by decide
example : ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨some 14, some 11, some 12⟩ .senate 13 := by decide
example : ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨some 10, some 11, none⟩ .senate 13 := by decide
example : ¬ mpMeritMeetsArt62Paragraphs5And9 ⟨none, some 11, some 12⟩ .chamber 13 := by decide
example : ¬ mpUrgencyRequired ⟨45⟩ .initial := by decide
example : mpUrgencyRequired ⟨46⟩ .initial := by decide
example : mpUrgencyRequired ⟨46⟩ .afterChamber := by decide
example : mpUrgencyBlocksHouseItem ⟨46⟩ .afterChamber .senate true := by decide
example : ¬ mpUrgencyBlocksHouseItem ⟨46⟩ .afterChamber .chamber true := by decide
example : ¬ mpUrgencyBlocksHouseItem ⟨46⟩ .afterChamber .senate false := by decide
example : ¬ mpUrgencyBlocksHouseItem ⟨46⟩ .completed .senate true := by decide

example : foundationCommitmentsMeetArt1 (fun _ => true) := by decide
example : ¬ foundationCommitmentsMeetArt1
    (fun foundation => foundation != .humanDignity) := by decide
example : popularPowerRouteMeetsArt1 .directExercise false true := by decide
example : ¬ popularPowerRouteMeetsArt1 .directExercise true false := by decide
example : ¬ popularPowerRouteMeetsArt1 .electedRepresentation false true := by decide
example : ¬ (PowerArrangement.mk (fun _ _ => true) (fun _ _ => false) true).meetsModeledArt2 := by decide
example : ¬ (PowerArrangement.mk (fun _ _ => false) (fun _ _ => false) false).meetsModeledArt2 := by decide
example : foreignPolicyCommitmentsMeetArt4 (fun _ => true) := by decide
example : ¬ foreignPolicyCommitmentsMeetArt4
    (fun principle => principle != .prevalenceOfHumanRights) := by decide
example : (LatinAmericanIntegrationCommitment.mk true true true true true).meetsArt4SoleParagraph := by decide
example : ¬ (LatinAmericanIntegrationCommitment.mk true false true true true).meetsArt4SoleParagraph := by decide

example : nativeNationalityMeetsArt12I ⟨true, false, false, false, false, false, false, false⟩ := by decide
example : ¬ nativeNationalityMeetsArt12I ⟨true, true, false, false, false, false, false, false⟩ := by decide
example : nativeNationalityMeetsArt12I ⟨false, false, true, true, false, false, false, false⟩ := by decide
example : nativeNationalityMeetsArt12I ⟨false, false, true, false, true, false, false, false⟩ := by decide
example : nativeNationalityMeetsArt12I ⟨false, false, true, false, false, true, true, true⟩ := by decide
example : ¬ nativeNationalityMeetsArt12I ⟨false, false, true, false, false, true, false, true⟩ := by decide
example : ¬ nativeNationalityMeetsArt12I ⟨false, false, false, false, true, true, true, true⟩ := by decide
example : longResidenceNaturalizationRequirements ⟨15, true⟩ true true true := by decide
example : ¬ longResidenceNaturalizationRequirements ⟨15, false⟩ true true true := by decide
example : ¬ longResidenceNaturalizationRequirements ⟨16, false⟩ false true true := by decide
example : ¬ longResidenceNaturalizationRequirements ⟨16, false⟩ true false true := by decide
example : portugueseOriginNaturalizationRequirements true true true ⟨1, false⟩ := by decide
example : ¬ portugueseOriginNaturalizationRequirements true true true ⟨0, true⟩ := by decide
example : officeMeetsNativeReservation .president .native := by decide
example : ¬ officeMeetsNativeReservation .president .naturalized := by decide
example : ¬ officeMeetsNativeReservation .defenseMinister .naturalized := by decide
example : officeMeetsNativeReservation .other .naturalized := by decide
example : ¬ nationalityLossGroundMeetsArt12Paragraph4 .native ⟨false, false, false, false, false, true⟩ := by decide
example : ¬ nationalityLossGroundMeetsArt12Paragraph4 .naturalized ⟨false, false, false, true, true, true⟩ := by decide
example : nationalityLossGroundMeetsArt12Paragraph4 .native ⟨false, false, false, true, false, true⟩ := by decide
example : nationalityLossGroundMeetsArt12Paragraph4 .naturalized ⟨true, true, false, false, true, false⟩ := by decide
example : ¬ nationalityLossGroundMeetsArt12Paragraph4 .native ⟨true, true, false, false, false, false⟩ := by decide
example : portugueseParityMeetsArt12Paragraph1 true true false := by decide
example : ¬ portugueseParityMeetsArt12Paragraph1 true false false := by decide
example : ¬ statutoryNationalityDistinctionMeetsArt12Paragraph2 true false := by decide
example : statutoryNationalityDistinctionMeetsArt12Paragraph2 true true := by decide

end Leis.Tests
