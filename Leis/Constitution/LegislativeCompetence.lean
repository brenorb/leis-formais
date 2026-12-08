import Leis.Constitution.FederativeOrganization
import Leis.Constitution.Voting

/-!
Art. 22 e art. 32 § 1º: matérias privativas e autorização específica.
O enquadramento material de uma questão e a extração do escopo da lei são
certificados externamente. O resultado verifica esta via de competência,
sem validar integralmente uma lei estadual ou distrital concreta.
-/
namespace Leis.Constitution

inductive Art22Matter where
  | civilLaw | commercialLaw | criminalLaw | proceduralLaw | electoralLaw
  | agrarianLaw | maritimeLaw | aeronauticalLaw | spaceLaw | labourLaw
  | expropriation
  | civilAndMilitaryRequisitions
  | waterEnergyComputingTelecommunicationsBroadcasting
  | postalService
  | monetaryMeasurementAndMetalGuaranteeSystem
  | creditExchangeInsuranceValueTransferPolicy
  | foreignAndInterstateCommerce
  | nationalTransportPolicyGuidelines
  | portsAndNavigationRegime
  | trafficAndTransportation
  | depositsMinesMineralsAndMetallurgy
  | nationalityCitizenshipNaturalization
  | indigenousPopulations
  | migrationEntryExtraditionExpulsion
  | nationalEmploymentSystemAndProfessionalConditions
  | districtTerritoryJudicialMPAndTerritoryDefenderAdministrativeOrganization
  | nationalStatisticsCartographyGeologySystems
  | savingsCaptureAndGuaranteeSystems
  | consortiumAndDrawSystems
  | generalMilitaryPoliceAndFireCorpsRules
  | federalPoliceHighwayAndRailPoliceCompetence
  | socialSecurity
  | nationalEducationGuidelinesAndBases
  | publicRegisters
  | nuclearActivities
  | generalPublicProcurementRules
  | territorialAerospaceMaritimeCivilDefenseAndMobilization
  | commercialAdvertising
  | personalDataProtectionAndTreatment
  deriving DecidableEq, Repr

def Art22Matter.clauseNumber : Art22Matter → Nat
  | .civilLaw | .commercialLaw | .criminalLaw | .proceduralLaw | .electoralLaw
  | .agrarianLaw | .maritimeLaw | .aeronauticalLaw | .spaceLaw | .labourLaw => 1
  | .expropriation => 2
  | .civilAndMilitaryRequisitions => 3
  | .waterEnergyComputingTelecommunicationsBroadcasting => 4
  | .postalService => 5
  | .monetaryMeasurementAndMetalGuaranteeSystem => 6
  | .creditExchangeInsuranceValueTransferPolicy => 7
  | .foreignAndInterstateCommerce => 8
  | .nationalTransportPolicyGuidelines => 9
  | .portsAndNavigationRegime => 10
  | .trafficAndTransportation => 11
  | .depositsMinesMineralsAndMetallurgy => 12
  | .nationalityCitizenshipNaturalization => 13
  | .indigenousPopulations => 14
  | .migrationEntryExtraditionExpulsion => 15
  | .nationalEmploymentSystemAndProfessionalConditions => 16
  | .districtTerritoryJudicialMPAndTerritoryDefenderAdministrativeOrganization => 17
  | .nationalStatisticsCartographyGeologySystems => 18
  | .savingsCaptureAndGuaranteeSystems => 19
  | .consortiumAndDrawSystems => 20
  | .generalMilitaryPoliceAndFireCorpsRules => 21
  | .federalPoliceHighwayAndRailPoliceCompetence => 22
  | .socialSecurity => 23
  | .nationalEducationGuidelinesAndBases => 24
  | .publicRegisters => 25
  | .nuclearActivities => 26
  | .generalPublicProcurementRules => 27
  | .territorialAerospaceMaritimeCivilDefenseAndMobilization => 28
  | .commercialAdvertising => 29
  | .personalDataProtectionAndTreatment => 30

theorem art22_matter_maps_to_constitutional_clause (matter : Art22Matter) :
    1 ≤ matter.clauseNumber ∧ matter.clauseNumber ≤ 30 := by cases matter <;> decide

structure SpecificLegislativeQuestion where
  matter : Art22Matter
  certifiedQuestionId : String
  classificationUnderArt22Certified : Bool
  constitutionallySpecificQuestionCertified : Bool
  deriving DecidableEq, Repr

def SpecificLegislativeQuestion.qualifiedForArt22Delegation (question : SpecificLegislativeQuestion) : Prop :=
  question.classificationUnderArt22Certified = true ∧
  question.constitutionallySpecificQuestionCertified = true

instance (question : SpecificLegislativeQuestion) : Decidable question.qualifiedForArt22Delegation := by
  unfold SpecificLegislativeQuestion.qualifiedForArt22Delegation; infer_instance

inductive DelegationInstrument where
  | federalComplementaryLaw
  | federalOrdinaryLaw
  | provisionalMeasure
  | executiveDecree
  | other
  deriving DecidableEq, Repr

structure Art22DelegationLaw (deputies senators : Nat) where
  instrument : DelegationInstrument
  chamberApproval : Ballot deputies
  senateApproval : Ballot senators
  effectivenessAndOtherLawFormationRequirementsCertified : Bool
  scopeFaithfullyExtractedFromEffectiveLawCertified : Bool
  authorizedQuestions : List SpecificLegislativeQuestion
  deriving DecidableEq, Repr

/-- A LC é exigida para a autorização, não automaticamente para toda legislação
    federal das matérias do art. 22. As demais reservas de LC são independentes. -/
def Art22DelegationLaw.federalComplementaryAuthorityEstablished {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) : Prop :=
  law.instrument = .federalComplementaryLaw ∧
  complementaryApproved law.chamberApproval ∧ complementaryApproved law.senateApproval ∧
  law.effectivenessAndOtherLawFormationRequirementsCertified = true ∧
  law.scopeFaithfullyExtractedFromEffectiveLawCertified = true

instance {deputies senators : Nat} (law : Art22DelegationLaw deputies senators) :
    Decidable law.federalComplementaryAuthorityEstablished := by
  unfold Art22DelegationLaw.federalComplementaryAuthorityEstablished; infer_instance

/-- Art. 32 § 1º: capacidade legislativa estadual do DF. Isto não converte
    Municípios em destinatários da autorização do parágrafo único do art. 22. -/
def hasStateLegislativeCapacityForArt22 (entity : FederativeEntityClass) : Prop :=
  entity = .state ∨ entity = .federalDistrict

instance (entity : FederativeEntityClass) : Decidable (hasStateLegislativeCapacityForArt22 entity) := by
  unfold hasStateLegislativeCapacityForArt22; infer_instance

/-- Id é identidade certificada de uma questão jurídica e seu escopo, não
    comparação semântica automática de textos legislativos. -/
def specificLegislativeAuthorityEstablishedUnderArt22 {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) (recipient : FederativeEntityClass)
    (question : SpecificLegislativeQuestion) : Prop :=
  law.federalComplementaryAuthorityEstablished ∧ hasStateLegislativeCapacityForArt22 recipient ∧
  question.qualifiedForArt22Delegation ∧ question ∈ law.authorizedQuestions

instance {deputies senators : Nat} (law : Art22DelegationLaw deputies senators)
    (recipient : FederativeEntityClass) (question : SpecificLegislativeQuestion) :
    Decidable (specificLegislativeAuthorityEstablishedUnderArt22 law recipient question) := by
  unfold specificLegislativeAuthorityEstablishedUnderArt22; infer_instance

theorem ordinary_law_cannot_supply_art22_delegation_authority {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) (ordinary : law.instrument = .federalOrdinaryLaw)
    (recipient : FederativeEntityClass) (question : SpecificLegislativeQuestion) :
    ¬ specificLegislativeAuthorityEstablishedUnderArt22 law recipient question := by
  intro h
  have complementary := h.1.1
  simp_all

theorem failed_senate_complementary_vote_blocks_art22_authorization {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) (failed : ¬ complementaryApproved law.senateApproval)
    (recipient : FederativeEntityClass) (question : SpecificLegislativeQuestion) :
    ¬ specificLegislativeAuthorityEstablishedUnderArt22 law recipient question := by
  intro h
  exact failed h.1.2.2.1

theorem art22_authorization_requires_specific_question {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) (recipient : FederativeEntityClass)
    (question : SpecificLegislativeQuestion)
    (h : specificLegislativeAuthorityEstablishedUnderArt22 law recipient question) :
    question.constitutionallySpecificQuestionCertified = true := h.2.2.1.2

theorem unlisted_question_cannot_use_art22_authorization {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) (recipient : FederativeEntityClass)
    (question : SpecificLegislativeQuestion) (unlisted : question ∉ law.authorizedQuestions) :
    ¬ specificLegislativeAuthorityEstablishedUnderArt22 law recipient question := by
  intro h
  exact unlisted h.2.2.2

theorem municipality_cannot_use_art22_state_authorization_route {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) (question : SpecificLegislativeQuestion) :
    ¬ specificLegislativeAuthorityEstablishedUnderArt22 law .municipality question := by
  intro h
  have recipient := h.2.1
  simp [hasStateLegislativeCapacityForArt22] at recipient

theorem federal_district_has_state_legislative_capacity_for_art22 :
    hasStateLegislativeCapacityForArt22 .federalDistrict := by decide

theorem art22_authorization_votes_have_attendance {deputies senators : Nat}
    (law : Art22DelegationLaw deputies senators) (h : law.federalComplementaryAuthorityEstablished) :
    absoluteMajority deputies law.chamberApproval.present ∧
    absoluteMajority senators law.senateApproval.present :=
  ⟨complementary_has_attendance law.chamberApproval h.2.1,
    complementary_has_attendance law.senateApproval h.2.2.1⟩

end Leis.Constitution
