import Leis.Constitution.PoliticalRights

/-!
CF art. 17 caput e §§ 1º, 2º, 4º, 5º e 6º, com EC 97/2017 art. 2º.
Salvaguardas, fontes financeiras, justa causa e atos de registro são fatos
jurídicos certificados. Os predicados não concedem personalidade ou registro.
-/

namespace Leis.Constitution

structure PartyOperationFacts where
  sovereigntyRespected : Bool
  democraticRegimeRespected : Bool
  politicalPluralismRespected : Bool
  fundamentalHumanRightsRespected : Bool
  nationalCharacter : Bool
  foreignEntityOrGovernmentFunding : Bool
  foreignEntityOrGovernmentSubordination : Bool
  accountsSubmittedToElectoralJustice : Bool
  parliamentaryOperationAccordingToLaw : Bool
  statutesContainDisciplineAndLoyaltyRules : Bool
  usesParamilitaryOrganization : Bool
  deriving DecidableEq, Repr

def partyOperationMeetsModeledArt17 (facts : PartyOperationFacts) : Prop :=
  facts.sovereigntyRespected = true ∧ facts.democraticRegimeRespected = true ∧
  facts.politicalPluralismRespected = true ∧ facts.fundamentalHumanRightsRespected = true ∧
  facts.nationalCharacter = true ∧ facts.foreignEntityOrGovernmentFunding = false ∧
  facts.foreignEntityOrGovernmentSubordination = false ∧ facts.accountsSubmittedToElectoralJustice = true ∧
  facts.parliamentaryOperationAccordingToLaw = true ∧ facts.statutesContainDisciplineAndLoyaltyRules = true ∧
  facts.usesParamilitaryOrganization = false

instance (facts : PartyOperationFacts) : Decidable (partyOperationMeetsModeledArt17 facts) := by
  unfold partyOperationMeetsModeledArt17
  infer_instance

theorem foreign_entity_financing_blocks_party_operation (facts : PartyOperationFacts)
    (foreignFunding : facts.foreignEntityOrGovernmentFunding = true) :
    ¬ partyOperationMeetsModeledArt17 facts := by
  simp [partyOperationMeetsModeledArt17, foreignFunding]

theorem paramilitary_organization_blocks_party_operation (facts : PartyOperationFacts)
    (paramilitary : facts.usesParamilitaryOrganization = true) :
    ¬ partyOperationMeetsModeledArt17 facts := by
  simp [partyOperationMeetsModeledArt17, paramilitary]

/-- § 2º: instante de registro deve ser posterior ao de personalidade civil.
    Instantes são eventos ordenados, não dias civis de um calendário. -/
def partyRegistrationOrderMeetsArt17Paragraph2 (civilPersonalityAcquiredAt : Option Nat)
    (statutesRegisteredAt : Nat) : Prop :=
  match civilPersonalityAcquiredAt with
  | none => False
  | some time => time < statutesRegisteredAt

instance (civil : Option Nat) (registered : Nat) :
    Decidable (partyRegistrationOrderMeetsArt17Paragraph2 civil registered) := by
  cases civil <;> unfold partyRegistrationOrderMeetsArt17Paragraph2 <;> infer_instance

theorem party_registration_requires_civil_personality (time : Nat) :
    ¬ partyRegistrationOrderMeetsArt17Paragraph2 none time := by
  simp [partyRegistrationOrderMeetsArt17Paragraph2]

inductive CoalitionElectionKind where
  | majoritarian
  | proportional
  deriving DecidableEq, Repr

/-- A vedação de coligações proporcionais aplica-se desde as eleições de 2020.
    "True" fora desse recorte não dispensa requisitos de outras normas. -/
def coalitionMeetsArt17Paragraph1AndEC97 (electionYear : Nat)
    (kind : CoalitionElectionKind) (coalitionFormed : Bool) : Prop :=
  (2020 ≤ electionYear ∧ kind = .proportional) → coalitionFormed = false

instance (year : Nat) (kind : CoalitionElectionKind) (formed : Bool) :
    Decidable (coalitionMeetsArt17Paragraph1AndEC97 year kind formed) := by
  unfold coalitionMeetsArt17Paragraph1AndEC97
  infer_instance

theorem post2020_proportional_coalition_forbidden (year : Nat) (post2020 : 2020 ≤ year) :
    ¬ coalitionMeetsArt17Paragraph1AndEC97 year .proportional true := by
  simp [coalitionMeetsArt17Paragraph1AndEC97, post2020]

structure PartyDepartureFacts where
  electedMandateHeld : Bool
  departedElectingParty : Bool
  electingPartyPerformanceThresholdMet : Bool
  receivingPartyPerformanceThresholdMet : Bool
  electingPartyConsent : Bool
  otherJustCauseEstablishedUnderLaw : Bool
  deriving DecidableEq, Repr

/-- § 5º: proteção contra perda por migração nas condições específicas do inciso.
    Não afasta outros fundamentos independentes de perda do mandato. -/
def partyMigrationProtectedUnderArt17Paragraph5 (facts : PartyDepartureFacts) : Prop :=
  facts.electedMandateHeld = true ∧ facts.electingPartyPerformanceThresholdMet = false ∧
  facts.receivingPartyPerformanceThresholdMet = true

instance (facts : PartyDepartureFacts) : Decidable (partyMigrationProtectedUnderArt17Paragraph5 facts) := by
  unfold partyMigrationProtectedUnderArt17Paragraph5
  infer_instance

def ElectiveOffice.coveredByPartyDepartureRule : ElectiveOffice → Prop
  | .federalDeputy | .stateDeputy | .districtDeputy | .councilor => True
  | _ => False

instance (office : ElectiveOffice) : Decidable office.coveredByPartyDepartureRule := by
  cases office <;> unfold ElectiveOffice.coveredByPartyDepartureRule <;> infer_instance

/-- §§ 5º–6º combinados: proteção do § 5º não se perde ao testar o § 6º. -/
def partyDepartureTriggersLossUnderArt17 (office : ElectiveOffice) (facts : PartyDepartureFacts) : Prop :=
  office.coveredByPartyDepartureRule ∧ facts.electedMandateHeld = true ∧
  facts.departedElectingParty = true ∧ facts.electingPartyConsent = false ∧
  facts.otherJustCauseEstablishedUnderLaw = false ∧ ¬ partyMigrationProtectedUnderArt17Paragraph5 facts

instance (office : ElectiveOffice) (facts : PartyDepartureFacts) :
    Decidable (partyDepartureTriggersLossUnderArt17 office facts) := by
  unfold partyDepartureTriggersLossUnderArt17
  infer_instance

theorem performance_exception_prevents_party_departure_loss (office : ElectiveOffice)
    (facts : PartyDepartureFacts) (migrationException : partyMigrationProtectedUnderArt17Paragraph5 facts) :
    ¬ partyDepartureTriggersLossUnderArt17 office facts := by
  simp [partyDepartureTriggersLossUnderArt17, migrationException]

theorem party_consent_prevents_departure_loss (office : ElectiveOffice)
    (facts : PartyDepartureFacts) (consent : facts.electingPartyConsent = true) :
    ¬ partyDepartureTriggersLossUnderArt17 office facts := by
  simp [partyDepartureTriggersLossUnderArt17, consent]

theorem majoritarian_senator_not_covered_by_paragraph6 (facts : PartyDepartureFacts) :
    ¬ partyDepartureTriggersLossUnderArt17 .senator facts := by
  simp [partyDepartureTriggersLossUnderArt17, ElectiveOffice.coveredByPartyDepartureRule]

structure PartyMandateFundingReference where
  originalElectionParty : Nat
  currentAffiliationParty : Nat
  deriving DecidableEq, Repr

/-- Referência da eleição para cálculo, não concessão de verba ao partido. -/
def PartyMandateFundingReference.electionBasedParty (record : PartyMandateFundingReference) : Nat :=
  record.originalElectionParty

theorem migration_does_not_change_election_funding_reference (record : PartyMandateFundingReference)
    (newAffiliation : Nat) :
    ({ record with currentAffiliationParty := newAffiliation }).electionBasedParty =
      record.electionBasedParty := rfl

end Leis.Constitution
