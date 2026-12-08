import Std

/-!
Art. 5º II–III, VI–IX, XIII, XV, XVII–XVIII e XX.
Classificações materiais e conformidade legal são certificadas externamente.
Os predicados verificam os recortes identificados, sem esgotar todas as
restrições constitucionais, regulamentação ou admissibilidade de atos concretos.
-/
namespace Leis.Constitution

/-- II: a base jurídica pode decorrer de lei e de sua execução válida;
    não se exige que todo comando conste literalmente de lei formal. -/
def compelledConductMeetsArt5II (doingOrOmissionCompelled legalBasisUnderLawCertified : Bool) : Prop :=
  doingOrOmissionCompelled = true → legalBasisUnderLawCertified = true

instance (compelled basis : Bool) : Decidable (compelledConductMeetsArt5II compelled basis) := by
  unfold compelledConductMeetsArt5II; infer_instance

theorem compelled_omission_also_needs_legal_basis :
    ¬ compelledConductMeetsArt5II true false := by decide

def personalTreatmentMeetsArt5III (torture inhumanTreatment degradingTreatment : Bool) : Prop :=
  torture = false ∧ inhumanTreatment = false ∧ degradingTreatment = false

instance (torture inhuman degrading : Bool) :
    Decidable (personalTreatmentMeetsArt5III torture inhuman degrading) := by
  unfold personalTreatmentMeetsArt5III; infer_instance

theorem absence_of_torture_does_not_excuse_degrading_treatment (inhuman : Bool) :
    ¬ personalTreatmentMeetsArt5III false inhuman true := by
  simp [personalTreatmentMeetsArt5III]

structure ReligiousFreedomGuarantees where
  freedomOfConscienceAssured : Bool
  freedomOfBeliefAssured : Bool
  freeExerciseOfWorshipAssured : Bool
  worshipPlacesProtectedUnderLawCertified : Bool
  liturgiesProtectedUnderLawCertified : Bool
  deriving DecidableEq, Repr

def ReligiousFreedomGuarantees.meetsArt5VI (guarantees : ReligiousFreedomGuarantees) : Prop :=
  guarantees.freedomOfConscienceAssured = true ∧ guarantees.freedomOfBeliefAssured = true ∧
  guarantees.freeExerciseOfWorshipAssured = true ∧
  guarantees.worshipPlacesProtectedUnderLawCertified = true ∧
  guarantees.liturgiesProtectedUnderLawCertified = true

instance (guarantees : ReligiousFreedomGuarantees) : Decidable guarantees.meetsArt5VI := by
  unfold ReligiousFreedomGuarantees.meetsArt5VI; infer_instance

theorem freedom_of_belief_does_not_replace_freedom_of_conscience (worship places liturgies : Bool) :
    ¬ (ReligiousFreedomGuarantees.mk false true worship places liturgies).meetsArt5VI := by
  simp [ReligiousFreedomGuarantees.meetsArt5VI]

/-- VII: prestação assegurada, não imposição de prática religiosa ao internado. -/
def collectiveInternmentReligiousAssistanceMeetsArt5VII
    (civilOrMilitaryCollectiveInternment assistanceAssuredUnderLawCertified : Bool) : Prop :=
  civilOrMilitaryCollectiveInternment = true → assistanceAssuredUnderLawCertified = true

instance (internment assistance : Bool) :
    Decidable (collectiveInternmentReligiousAssistanceMeetsArt5VII internment assistance) := by
  unfold collectiveInternmentReligiousAssistanceMeetsArt5VII; infer_instance

structure ConscienceObjectionExceptionFacts where
  beliefOrConvictionInvokedToAvoidObligation : Bool
  legalObligationImposedOnAllCertified : Bool
  alternativePerformanceFixedByLawCertified : Bool
  refusedAlternativePerformanceCertified : Bool
  deriving DecidableEq, Repr

/-- VIII: todos os requisitos da exceção são cumulativos. Ter crença ou recusar
    a obrigação original não equivale a recusar prestação alternativa legal. -/
def ConscienceObjectionExceptionFacts.withinArt5VIIIException
    (facts : ConscienceObjectionExceptionFacts) : Prop :=
  facts.beliefOrConvictionInvokedToAvoidObligation = true ∧
  facts.legalObligationImposedOnAllCertified = true ∧
  facts.alternativePerformanceFixedByLawCertified = true ∧
  facts.refusedAlternativePerformanceCertified = true

def conscienceBasedRightsDeprivationMeetsArt5VIII (facts : ConscienceObjectionExceptionFacts)
    (rightsDeprivedForReligiousPhilosophicalOrPoliticalBelief : Bool) : Prop :=
  rightsDeprivedForReligiousPhilosophicalOrPoliticalBelief = true → facts.withinArt5VIIIException

instance (facts : ConscienceObjectionExceptionFacts) : Decidable facts.withinArt5VIIIException := by
  unfold ConscienceObjectionExceptionFacts.withinArt5VIIIException; infer_instance

instance (facts : ConscienceObjectionExceptionFacts) (deprived : Bool) :
    Decidable (conscienceBasedRightsDeprivationMeetsArt5VIII facts deprived) := by
  unfold conscienceBasedRightsDeprivationMeetsArt5VIII; infer_instance

theorem accepting_legal_alternative_blocks_belief_deprivation
    (invoked obligation alternativeLaw : Bool) :
    ¬ conscienceBasedRightsDeprivationMeetsArt5VIII
      ⟨invoked, obligation, alternativeLaw, false⟩ true := by
  simp [conscienceBasedRightsDeprivationMeetsArt5VIII,
    ConscienceObjectionExceptionFacts.withinArt5VIIIException]

theorem alternative_without_legal_basis_cannot_support_belief_deprivation
    (invoked obligation refused : Bool) :
    ¬ conscienceBasedRightsDeprivationMeetsArt5VIII
      ⟨invoked, obligation, false, refused⟩ true := by
  simp [conscienceBasedRightsDeprivationMeetsArt5VIII,
    ConscienceObjectionExceptionFacts.withinArt5VIIIException]

inductive ExpressionActivity where
  | intellectual
  | artistic
  | scientific
  | communication
  deriving DecidableEq, Repr

/-- IX: garantia de independência de censura e licença. Não decide
    responsabilidade posterior nem converte toda regulação em censura. -/
def expressiveActivityGuaranteeMeetsArt5IX (_activity : ExpressionActivity)
    (freedomAssured censorshipRequired priorExpressionLicenseRequired : Bool) : Prop :=
  freedomAssured = true ∧ censorshipRequired = false ∧ priorExpressionLicenseRequired = false

instance (activity : ExpressionActivity) (freedom censorship license : Bool) :
    Decidable (expressiveActivityGuaranteeMeetsArt5IX activity freedom censorship license) := by
  unfold expressiveActivityGuaranteeMeetsArt5IX; infer_instance

theorem artistic_activity_cannot_require_expression_license (freedom censorship : Bool) :
    ¬ expressiveActivityGuaranteeMeetsArt5IX .artistic freedom censorship true := by
  simp [expressiveActivityGuaranteeMeetsArt5IX]

/-- XIII: requisitos profissionais legalmente estabelecidos, se aplicáveis.
    Não certifica a constitucionalidade de qualquer restrição legislativa. -/
def professionalExerciseMeetsArt5XIII
    (applicableLawfulQualificationsCertified qualificationsMetCertified : Bool) : Prop :=
  applicableLawfulQualificationsCertified = true → qualificationsMetCertified = true

instance (applicable met : Bool) : Decidable (professionalExerciseMeetsArt5XIII applicable met) := by
  unfold professionalExerciseMeetsArt5XIII; infer_instance

theorem profession_with_applicable_qualifications_requires_them :
    ¬ professionalExerciseMeetsArt5XIII true false := by decide

inductive NationalTerritoryMovement where
  | enter
  | remain
  | leaveWithOwnProperty
  deriving DecidableEq, Repr

/-- XV: âmbito de locomoção em paz, observados requisitos legais certificados.
    Fora dele, este predicado não afirma ausência de direitos de locomoção. -/
def movementWithinArt5XVScope (_movement : NationalTerritoryMovement)
    (peacetime applicableLegalConditionsMetCertified : Bool) : Prop :=
  peacetime = true ∧ applicableLegalConditionsMetCertified = true

instance (movement : NationalTerritoryMovement) (peace conditions : Bool) :
    Decidable (movementWithinArt5XVScope movement peace conditions) := by
  unfold movementWithinArt5XVScope; infer_instance

structure AssociationPurposeFacts where
  lawfulPurposeCertified : Bool
  paramilitaryCharacterCertified : Bool
  deriving DecidableEq, Repr

def AssociationPurposeFacts.withinArt5XVIIProtectedScope (facts : AssociationPurposeFacts) : Prop :=
  facts.lawfulPurposeCertified = true ∧ facts.paramilitaryCharacterCertified = false

instance (facts : AssociationPurposeFacts) : Decidable facts.withinArt5XVIIProtectedScope := by
  unfold AssociationPurposeFacts.withinArt5XVIIProtectedScope; infer_instance

theorem lawful_label_does_not_save_paramilitary_association :
    ¬ (AssociationPurposeFacts.mk true true).withinArt5XVIIProtectedScope := by decide

inductive AssociativeOrganization where
  | association
  | cooperative
  deriving DecidableEq, Repr

/-- XVIII: conformidade do regime de criação. A forma legal de cooperativas
    não é equiparada à exigência de autorização estatal discricionária. -/
def associativeCreationMeetsArt5XVIII (kind : AssociativeOrganization)
    (priorStateAuthorizationRequired cooperativeLegalFormMetCertified : Bool) : Prop :=
  priorStateAuthorizationRequired = false ∧
  match kind with
  | .association => True
  | .cooperative => cooperativeLegalFormMetCertified = true

instance (kind : AssociativeOrganization) (authorization legalForm : Bool) :
    Decidable (associativeCreationMeetsArt5XVIII kind authorization legalForm) := by
  unfold associativeCreationMeetsArt5XVIII
  cases kind <;> infer_instance

/-- Interferência vedada já qualificada, sem incluir automaticamente fiscalização
    legítima ou medidas judiciais admitidas em outros incisos. -/
def associativeOperationMeetsArt5XVIII (forbiddenStateInterferenceCertified : Bool) : Prop :=
  forbiddenStateInterferenceCertified = false

instance (interference : Bool) : Decidable (associativeOperationMeetsArt5XVIII interference) := by
  unfold associativeOperationMeetsArt5XVIII; infer_instance

theorem cooperative_legal_form_does_not_authorize_prior_state_permission (legalForm : Bool) :
    ¬ associativeCreationMeetsArt5XVIII .cooperative true legalForm := by
  simp [associativeCreationMeetsArt5XVIII]

def associationMembershipFreedomMeetsArt5XX (joiningCompelled remainingCompelled : Bool) : Prop :=
  joiningCompelled = false ∧ remainingCompelled = false

instance (joining remaining : Bool) : Decidable (associationMembershipFreedomMeetsArt5XX joining remaining) := by
  unfold associationMembershipFreedomMeetsArt5XX; infer_instance

theorem voluntary_joining_does_not_allow_compulsory_remaining :
    ¬ associationMembershipFreedomMeetsArt5XX false true := by decide

end Leis.Constitution
