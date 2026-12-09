import Leis.Constitution.BillProcedure

/-!
Arts. 44–46: Casas, representação por unidade, duração, renovação e suplência.
Existência das unidades, população, lei aplicável e regras temporais/judiciais
são certificados. Não se faz apuração eleitoral nem repartição populacional.
-/
namespace Leis.Constitution

inductive CongressRepresentationUnitKind where
  | state
  | federalDistrict
  | territory
  deriving DecidableEq, Repr

inductive CongressionalElectionPrinciple where
  | proportional
  | majoritarian
  deriving DecidableEq, Repr

structure CongressRepresentationUnit where
  identity : Nat
  kind : CongressRepresentationUnitKind
  deputies : Nat
  senators : Nat
  chamberElection : CongressionalElectionPrinciple
  senateElection : Option CongressionalElectionPrinciple
  deriving DecidableEq, Repr

def CongressRepresentationUnit.expectedSenators (unit : CongressRepresentationUnit) : Nat :=
  match unit.kind with | .territory => 0 | _ => 3

def CongressRepresentationUnit.expectedSenateElection (unit : CongressRepresentationUnit) : Option CongressionalElectionPrinciple :=
  match unit.kind with | .territory => none | _ => some .majoritarian

def CongressRepresentationUnit.meetsArt45And46 (unit : CongressRepresentationUnit) : Prop :=
  unit.chamberElection = .proportional ∧
  (match unit.kind with | .territory => unit.deputies = 4 | _ => 8 ≤ unit.deputies ∧ unit.deputies ≤ 70) ∧
  unit.senators = unit.expectedSenators ∧ unit.senateElection = unit.expectedSenateElection

instance (unit : CongressRepresentationUnit) : Decidable unit.meetsArt45And46 := by
  unfold CongressRepresentationUnit.meetsArt45And46; cases unit.kind <;> infer_instance

theorem territory_representation_requires_four_deputies_and_no_senators
    (unit : CongressRepresentationUnit) (territory : unit.kind = .territory)
    (h : unit.meetsArt45And46) : unit.deputies = 4 ∧ unit.senators = 0 := by
  have deputies := h.2.1
  have senators := h.2.2.1
  simpa [territory, CongressRepresentationUnit.expectedSenators] using And.intro deputies senators

inductive DeputyApportionmentInstrument where
  | complementaryLaw
  | ordinaryLawAlone
  | electoralCourtResolutionAlone
  | other
  deriving DecidableEq, Repr

structure DeputyApportionmentAuthority where
  instrument : DeputyApportionmentInstrument
  applicableLawAndPopulationBasisQualifiedCertified : Bool
  requiredPriorElectionYearAdjustmentsAndJudicialConditionsMetCertified : Bool
  deriving DecidableEq, Repr

def DeputyApportionmentAuthority.meetsArt45Paragraph1Recut (authority : DeputyApportionmentAuthority) : Prop :=
  authority.instrument = .complementaryLaw ∧ authority.applicableLawAndPopulationBasisQualifiedCertified = true ∧
  authority.requiredPriorElectionYearAdjustmentsAndJudicialConditionsMetCertified = true

instance (authority : DeputyApportionmentAuthority) : Decidable authority.meetsArt45Paragraph1Recut := by
  unfold DeputyApportionmentAuthority.meetsArt45Paragraph1Recut; infer_instance

def congressHousesMeetArt44 (houses : List House) : Prop :=
  houses.Nodup ∧ .chamber ∈ houses ∧ .senate ∈ houses

instance (houses : List House) : Decidable (congressHousesMeetArt44 houses) := by
  unfold congressHousesMeetArt44; infer_instance

structure FederalCongressComposition where
  houses : List House
  units : List CongressRepresentationUnit
  completeUnitsAndConstitutionalStatusQualifiedCertified : Bool
  apportionmentAuthority : DeputyApportionmentAuthority
  deriving DecidableEq, Repr

def FederalCongressComposition.senateRepresentedUnitCount (composition : FederalCongressComposition) : Nat :=
  (composition.units.filter (fun unit => unit.kind != .territory)).length

def FederalCongressComposition.chamberMembers (composition : FederalCongressComposition) : Nat :=
  (composition.units.map (·.deputies)).sum

def FederalCongressComposition.senateMembers (composition : FederalCongressComposition) : Nat :=
  (composition.units.map (·.senators)).sum

def FederalCongressComposition.meetsModeledArt44To46 (composition : FederalCongressComposition) : Prop :=
  congressHousesMeetArt44 composition.houses ∧ composition.completeUnitsAndConstitutionalStatusQualifiedCertified = true ∧
  composition.apportionmentAuthority.meetsArt45Paragraph1Recut ∧ (composition.units.map (·.identity)).Nodup ∧
  (composition.units.filter (fun unit => unit.kind == .federalDistrict)).length = 1 ∧
  ∀ unit ∈ composition.units, unit.meetsArt45And46

instance (composition : FederalCongressComposition) : Decidable composition.meetsModeledArt44To46 := by
  unfold FederalCongressComposition.meetsModeledArt44To46; infer_instance

theorem represented_unit_senate_sum_equals_three_per_state_or_df (units : List CongressRepresentationUnit)
    (h : ∀ unit ∈ units, unit.meetsArt45And46) :
    (units.map (·.senators)).sum = 3 * (units.filter (fun unit => unit.kind != .territory)).length := by
  induction units with
  | nil => rfl
  | cons head tail ih =>
    have headValid := h head (by simp)
    have tailValid : ∀ unit ∈ tail, unit.meetsArt45And46 := by
      intro unit member; exact h unit (by simp [member])
    have rest := ih tailValid
    have senators := headValid.2.2.1
    cases nature : head.kind <;>
      simp [CongressRepresentationUnit.expectedSenators, nature] at senators <;>
      simp [nature, senators, rest] <;> omega

theorem qualified_congress_senate_size_is_three_times_represented_units
    (composition : FederalCongressComposition) (h : composition.meetsModeledArt44To46) :
    composition.senateMembers = 3 * composition.senateRepresentedUnitCount :=
  represented_unit_senate_sum_equals_three_per_state_or_df composition.units h.2.2.2.2.2

theorem twenty_seven_represented_units_give_eighty_one_senators
    (composition : FederalCongressComposition) (h : composition.meetsModeledArt44To46)
    (units : composition.senateRepresentedUnitCount = 27) : composition.senateMembers = 81 := by
  rw [qualified_congress_senate_size_is_three_times_represented_units composition h, units]

def FederalCongressComposition.billConfiguration (composition : FederalCongressComposition)
    (kind : BillKind) (startingHouse : House) : BillConfiguration :=
  ⟨kind, composition.chamberMembers, composition.senateMembers, startingHouse⟩

structure CompositionCheckedBillHistory (composition : FederalCongressComposition)
    (kind : BillKind) (startingHouse : House) (originalText : String) (state : BillState) where
  compositionQualified : composition.meetsModeledArt44To46
  trace : BillReachable (composition.billConfiguration kind startingHouse) originalText state

theorem composition_checked_promulgated_bill_retains_bicameral_text_approval
    (composition : FederalCongressComposition) (kind : BillKind) (starting : House)
    (originalText : String) (state : BillState)
    (history : CompositionCheckedBillHistory composition kind starting originalText state)
    (promulgated : state.stage = .promulgated) : state.sameTextApprovedByBoth :=
  promulgated_bill_has_same_text_approved_by_both (composition.billConfiguration kind starting)
    originalText state history.trace promulgated

structure LegislativeCivilDuration where
  completeCivilYears : Nat
  positiveRemainder : Bool
  durationLegallyQualifiedCertified : Bool
  deriving DecidableEq, Repr

def LegislativeCivilDuration.meetsExactConstitutionalYears (duration : LegislativeCivilDuration) (years : Nat) : Prop :=
  duration.durationLegallyQualifiedCertified = true ∧ duration.completeCivilYears = years ∧ duration.positiveRemainder = false

instance (duration : LegislativeCivilDuration) (years : Nat) : Decidable (duration.meetsExactConstitutionalYears years) := by
  unfold LegislativeCivilDuration.meetsExactConstitutionalYears; infer_instance

def legislatureDurationMeetsArt44 (duration : LegislativeCivilDuration) : Prop := duration.meetsExactConstitutionalYears 4
def senatorDurationMeetsArt46Paragraph1 (duration : LegislativeCivilDuration) : Prop := duration.meetsExactConstitutionalYears 8

instance (duration : LegislativeCivilDuration) : Decidable (legislatureDurationMeetsArt44 duration) := by
  unfold legislatureDurationMeetsArt44; infer_instance
instance (duration : LegislativeCivilDuration) : Decidable (senatorDurationMeetsArt46Paragraph1 duration) := by
  unfold senatorDurationMeetsArt46Paragraph1; infer_instance

inductive SenateRenewalPhase where
  | oneThird
  | twoThirds
  deriving DecidableEq, Repr

def SenateRenewalPhase.next : SenateRenewalPhase → SenateRenewalPhase
  | .oneThird => .twoThirds
  | .twoThirds => .oneThird

def SenateRenewalPhase.seatsPerRepresentedUnit : SenateRenewalPhase → Nat
  | .oneThird => 1
  | .twoThirds => 2

def senateRenewalMeetsArt46Paragraph2 (previous current : SenateRenewalPhase)
    (interval : LegislativeCivilDuration) : Prop :=
  current = previous.next ∧ interval.meetsExactConstitutionalYears 4

instance (previous current : SenateRenewalPhase) (interval : LegislativeCivilDuration) :
    Decidable (senateRenewalMeetsArt46Paragraph2 previous current interval) := by
  unfold senateRenewalMeetsArt46Paragraph2; infer_instance

theorem successive_senate_renewal_quantities_sum_to_three_per_unit (phase : SenateRenewalPhase) :
    phase.seatsPerRepresentedUnit + phase.next.seatsPerRepresentedUnit = 3 := by cases phase <;> rfl

theorem senate_renewal_returns_to_phase_after_two_elections (phase : SenateRenewalPhase) : phase.next.next = phase := by
  cases phase <;> rfl

structure SenatorialElectionTicket where
  principalIdentity : Nat
  alternateIdentities : List Nat
  eligibilityAndSameTicketLegallyQualifiedCertified : Bool
  deriving DecidableEq, Repr

def SenatorialElectionTicket.meetsArt46Paragraph3 (ticket : SenatorialElectionTicket) : Prop :=
  ticket.alternateIdentities.length = 2 ∧ ticket.principalIdentity ∉ ticket.alternateIdentities ∧
  ticket.alternateIdentities.Nodup ∧ ticket.eligibilityAndSameTicketLegallyQualifiedCertified = true

instance (ticket : SenatorialElectionTicket) : Decidable ticket.meetsArt46Paragraph3 := by
  unfold SenatorialElectionTicket.meetsArt46Paragraph3; infer_instance

theorem senatorial_ticket_requires_two_alternates (ticket : SenatorialElectionTicket) (h : ticket.meetsArt46Paragraph3) :
    ticket.alternateIdentities.length = 2 := h.1

end Leis.Constitution
