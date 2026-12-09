import Leis.Constitution.FederalCongressComposition

/-!
Art. 58 §§ 2º I e 3º: assinaturas por Casa, recurso, criação e atos de CPI.
Listas de signatários usam identidades finitas, sem duplicação admitida pelo
predicado. Qualificação material, regimental e dos relógios permanece explícita.
-/
namespace Leis.Constitution

/-- Um terço dos membros, sem truncamento da divisão. -/
def atLeastOneThird (members signatures : Nat) : Prop := members ≤ 3 * signatures
/-- Um décimo dos membros, sem truncamento da divisão. -/
def atLeastOneTenth (members signatures : Nat) : Prop := members ≤ 10 * signatures
instance (members signatures : Nat) : Decidable (atLeastOneThird members signatures) :=
  inferInstanceAs (Decidable (members ≤ 3 * signatures))
instance (members signatures : Nat) : Decidable (atLeastOneTenth members signatures) :=
  inferInstanceAs (Decidable (members ≤ 10 * signatures))

theorem one_third_signatures_use_ceiling (members signatures : Nat) :
    atLeastOneThird members signatures ↔ (members + 2) / 3 ≤ signatures := by
  unfold atLeastOneThird; omega

theorem one_tenth_signatures_use_ceiling (members signatures : Nat) :
    atLeastOneTenth members signatures ↔ (members + 9) / 10 ≤ signatures := by
  unfold atLeastOneTenth; omega

structure ParliamentarySignatures (members : Nat) where
  identities : List (Fin members)
  rosterMembershipAndSignaturesLegallyQualifiedCertified : Bool
  deriving DecidableEq, Repr

def ParliamentarySignatures.valid {members : Nat} (support : ParliamentarySignatures members) : Prop :=
  0 < members ∧ support.rosterMembershipAndSignaturesLegallyQualifiedCertified = true ∧ support.identities.Nodup
instance {members : Nat} (support : ParliamentarySignatures members) : Decidable support.valid := by
  unfold ParliamentarySignatures.valid; infer_instance

def ParliamentarySignatures.supportsCPI {members : Nat} (support : ParliamentarySignatures members) : Prop :=
  support.valid ∧ atLeastOneThird members support.identities.length
def ParliamentarySignatures.supportsPlenaryAppeal {members : Nat} (support : ParliamentarySignatures members) : Prop :=
  support.valid ∧ atLeastOneTenth members support.identities.length
instance {members : Nat} (support : ParliamentarySignatures members) : Decidable support.supportsCPI := by
  unfold ParliamentarySignatures.supportsCPI; infer_instance
instance {members : Nat} (support : ParliamentarySignatures members) : Decidable support.supportsPlenaryAppeal := by
  unfold ParliamentarySignatures.supportsPlenaryAppeal; infer_instance

theorem repeated_identity_cannot_supply_cpi_signatures {members : Nat}
    (support : ParliamentarySignatures members) (repeated : ¬ support.identities.Nodup) : ¬ support.supportsCPI := by
  intro h; exact repeated h.1.2.2

structure CommitteePlenaryAppeal (houseMembers : Nat) where
  signatures : ParliamentarySignatures houseMembers
  filedInApplicableTimeAndFormCertified : Bool
  deriving DecidableEq, Repr

def CommitteePlenaryAppeal.effective {members : Nat} (appeal : CommitteePlenaryAppeal members) : Prop :=
  appeal.signatures.supportsPlenaryAppeal ∧ appeal.filedInApplicableTimeAndFormCertified = true
instance {members : Nat} (appeal : CommitteePlenaryAppeal members) : Decidable appeal.effective := by
  unfold CommitteePlenaryAppeal.effective; infer_instance

structure CommitteeConclusiveBillDecision (houseMembers committeeMembers : Nat) where
  subjectWithinCompetenceAndRegimentalPlenaryWaiverCertified : Bool
  formationAndProportionalityAsPossibleQualifiedCertified : Bool
  committeeBallot : Ballot committeeMembers
  appeals : List (CommitteePlenaryAppeal houseMembers)
  appealWindowClosedAndRegisterCompleteCertified : Bool

/-- Só o recorte da dispensa do plenário e deliberação ordinária da comissão. -/
def CommitteeConclusiveBillDecision.meetsArt58Paragraph2IRecut {houseMembers committeeMembers : Nat}
    (decision : CommitteeConclusiveBillDecision houseMembers committeeMembers) : Prop :=
  decision.subjectWithinCompetenceAndRegimentalPlenaryWaiverCertified = true ∧
  decision.formationAndProportionalityAsPossibleQualifiedCertified = true ∧ ordinaryApproved decision.committeeBallot ∧
  decision.appealWindowClosedAndRegisterCompleteCertified = true ∧ ∀ appeal ∈ decision.appeals, ¬ appeal.effective
instance {houseMembers committeeMembers : Nat} (decision : CommitteeConclusiveBillDecision houseMembers committeeMembers) :
    Decidable decision.meetsArt58Paragraph2IRecut := by
  unfold CommitteeConclusiveBillDecision.meetsArt58Paragraph2IRecut; infer_instance

theorem effective_one_tenth_appeal_blocks_committee_conclusive_decision {houseMembers committeeMembers : Nat}
    (decision : CommitteeConclusiveBillDecision houseMembers committeeMembers)
    (appeal : CommitteePlenaryAppeal houseMembers) (registered : appeal ∈ decision.appeals)
    (effective : appeal.effective) : ¬ decision.meetsArt58Paragraph2IRecut := by
  intro h; exact h.2.2.2.2 appeal registered effective

inductive CPIHouseScope where
  | chamberOnly
  | senateOnly
  | joint
  deriving DecidableEq, Repr

structure ParliamentaryInquiryRequest (chamberMembers senateMembers : Nat) where
  scope : CPIHouseScope
  chamberSignatures : ParliamentarySignatures chamberMembers
  senateSignatures : ParliamentarySignatures senateMembers
  determinedFactAndFederalInvestigativeCompetenceQualifiedCertified : Bool
  commonCivilClockAndApplicableTimeLimitsQualifiedCertified : Bool
  creationCivilOrder : Nat
  fixedEndCivilOrder : Nat
  legislatureEndCivilOrder : Nat
  deriving DecidableEq, Repr

def ParliamentaryInquiryRequest.signatureRequirement {chamberMembers senateMembers : Nat}
    (request : ParliamentaryInquiryRequest chamberMembers senateMembers) : Prop :=
  match request.scope with
  | .chamberOnly => request.chamberSignatures.supportsCPI
  | .senateOnly => request.senateSignatures.supportsCPI
  | .joint => request.chamberSignatures.supportsCPI ∧ request.senateSignatures.supportsCPI
instance {chamberMembers senateMembers : Nat} (request : ParliamentaryInquiryRequest chamberMembers senateMembers) :
    Decidable request.signatureRequirement := by
  unfold ParliamentaryInquiryRequest.signatureRequirement; cases request.scope <;> infer_instance

/-- Requisitos do recorte: não se acrescenta votação favorável da maioria. -/
def ParliamentaryInquiryRequest.meetsCreationRecut {chamberMembers senateMembers : Nat}
    (request : ParliamentaryInquiryRequest chamberMembers senateMembers) : Prop :=
  request.signatureRequirement ∧ request.determinedFactAndFederalInvestigativeCompetenceQualifiedCertified = true ∧
  request.commonCivilClockAndApplicableTimeLimitsQualifiedCertified = true ∧
  request.creationCivilOrder < request.fixedEndCivilOrder ∧ request.fixedEndCivilOrder ≤ request.legislatureEndCivilOrder
instance {chamberMembers senateMembers : Nat} (request : ParliamentaryInquiryRequest chamberMembers senateMembers) :
    Decidable request.meetsCreationRecut := by
  unfold ParliamentaryInquiryRequest.meetsCreationRecut; infer_instance

theorem joint_cpi_requires_one_third_in_each_house {chamberMembers senateMembers : Nat}
    (request : ParliamentaryInquiryRequest chamberMembers senateMembers) (joint : request.scope = .joint)
    (h : request.meetsCreationRecut) :
    request.chamberSignatures.supportsCPI ∧ request.senateSignatures.supportsCPI := by
  simpa [ParliamentaryInquiryRequest.signatureRequirement, joint] using h.1

theorem joint_cpi_cannot_replace_missing_senate_support_with_chamber_support {chamberMembers senateMembers : Nat}
    (request : ParliamentaryInquiryRequest chamberMembers senateMembers) (joint : request.scope = .joint)
    (insufficient : ¬ request.senateSignatures.supportsCPI) : ¬ request.meetsCreationRecut := by
  intro h; exact insufficient (joint_cpi_requires_one_third_in_each_house request joint h).2

structure CompositionCheckedInquiry (composition : FederalCongressComposition) where
  compositionQualified : composition.meetsModeledArt44To46
  request : ParliamentaryInquiryRequest composition.chamberMembers composition.senateMembers
  creationQualified : request.meetsCreationRecut

theorem composition_checked_joint_cpi_preserves_each_house_threshold
    (composition : FederalCongressComposition) (inquiry : CompositionCheckedInquiry composition)
    (joint : inquiry.request.scope = .joint) :
    atLeastOneThird composition.chamberMembers inquiry.request.chamberSignatures.identities.length ∧
    atLeastOneThird composition.senateMembers inquiry.request.senateSignatures.identities.length := by
  have support := joint_cpi_requires_one_third_in_each_house inquiry.request joint inquiry.creationQualified
  exact ⟨support.1.2, support.2.2⟩

theorem cpi_fixed_term_cannot_exceed_legislature {chamberMembers senateMembers : Nat}
    (request : ParliamentaryInquiryRequest chamberMembers senateMembers) (h : request.meetsCreationRecut) :
    request.fixedEndCivilOrder ≤ request.legislatureEndCivilOrder := h.2.2.2.2

inductive CPIInvestigativeMeasure where
  | requestDocuments
  | hearQualifiedWitness
  | accessBankTaxOrPastTelephoneRecords
  | orderTelephoneInterception
  | orderUnconsentedHomeSearch
  | decreePreventiveArrest
  | freezeAssets
  | imposeTravelBan
  | imposeCivilOrCriminalSentence
  deriving DecidableEq, Repr

def CPIInvestigativeMeasure.withinModeledOwnAuthority : CPIInvestigativeMeasure → Bool
  | .requestDocuments | .hearQualifiedWitness | .accessBankTaxOrPastTelephoneRecords => true
  | _ => false

structure CPIInvestigativeAct where
  measure : CPIInvestigativeMeasure
  civilOrder : Nat
  materialNexusNecessityAndMotivationQualifiedCertified : Bool
  competentCollegiateDecisionAndApplicableProcedureCertified : Bool
  fundamentalRightsAndApplicableSecrecyRespectedCertified : Bool
  lawfullyInstalledAndOperatingCertified : Bool
  deriving DecidableEq, Repr

def CPIInvestigativeAct.meetsOwnAuthorityRecut {chamberMembers senateMembers : Nat}
    (act : CPIInvestigativeAct) (request : ParliamentaryInquiryRequest chamberMembers senateMembers) : Prop :=
  request.meetsCreationRecut ∧ request.creationCivilOrder ≤ act.civilOrder ∧ act.civilOrder < request.fixedEndCivilOrder ∧
  act.measure.withinModeledOwnAuthority = true ∧ act.materialNexusNecessityAndMotivationQualifiedCertified = true ∧
  act.competentCollegiateDecisionAndApplicableProcedureCertified = true ∧
  act.fundamentalRightsAndApplicableSecrecyRespectedCertified = true ∧ act.lawfullyInstalledAndOperatingCertified = true
instance {chamberMembers senateMembers : Nat} (act : CPIInvestigativeAct)
    (request : ParliamentaryInquiryRequest chamberMembers senateMembers) : Decidable (act.meetsOwnAuthorityRecut request) := by
  unfold CPIInvestigativeAct.meetsOwnAuthorityRecut; infer_instance

theorem cpi_act_within_own_authority_requires_unexpired_term {chamberMembers senateMembers : Nat}
    (act : CPIInvestigativeAct) (request : ParliamentaryInquiryRequest chamberMembers senateMembers)
    (h : act.meetsOwnAuthorityRecut request) : act.civilOrder < request.fixedEndCivilOrder := h.2.2.1

theorem cpi_cannot_order_telephone_interception_by_own_authority {chamberMembers senateMembers : Nat}
    (act : CPIInvestigativeAct) (request : ParliamentaryInquiryRequest chamberMembers senateMembers)
    (interception : act.measure = .orderTelephoneInterception) : ¬ act.meetsOwnAuthorityRecut request := by
  intro h
  have allowed := h.2.2.2.1
  simp [interception, CPIInvestigativeMeasure.withinModeledOwnAuthority] at allowed

theorem cpi_cannot_impose_criminal_or_civil_sentence {chamberMembers senateMembers : Nat}
    (act : CPIInvestigativeAct) (request : ParliamentaryInquiryRequest chamberMembers senateMembers)
    (sentence : act.measure = .imposeCivilOrCriminalSentence) : ¬ act.meetsOwnAuthorityRecut request := by
  intro h
  have allowed := h.2.2.2.1
  simp [sentence, CPIInvestigativeMeasure.withinModeledOwnAuthority] at allowed

structure CPIConclusionHandling where
  findingsAndReferralAppropriatenessLegallyQualifiedCertified : Bool
  referralToProsecutorAppropriate : Bool
  conclusionsSentToProsecutor : Bool
  deriving DecidableEq, Repr

def CPIConclusionHandling.meetsArt58Paragraph3ReferralRecut (handling : CPIConclusionHandling) : Prop :=
  handling.findingsAndReferralAppropriatenessLegallyQualifiedCertified = true ∧
  (handling.referralToProsecutorAppropriate = true → handling.conclusionsSentToProsecutor = true)
instance (handling : CPIConclusionHandling) : Decidable handling.meetsArt58Paragraph3ReferralRecut := by
  unfold CPIConclusionHandling.meetsArt58Paragraph3ReferralRecut; infer_instance

theorem appropriate_cpi_findings_require_prosecutor_referral (handling : CPIConclusionHandling)
    (h : handling.meetsArt58Paragraph3ReferralRecut) (appropriate : handling.referralToProsecutorAppropriate = true) :
    handling.conclusionsSentToProsecutor = true := h.2 appropriate

end Leis.Constitution
