import Std

/-!
CF art. 12, edição posterior à EC 131/2023. Os fatos de filiação, serviço,
registro, residência, condenação, competência e risco de apatridia são
classificações jurídicas certificadas. Não se emitem documentos ou concessões
de nacionalidade. Os critérios de naturalização são requisitos modelados.
-/

namespace Leis.Constitution

inductive BrazilianNationalityKind where
  | native
  | naturalized
  deriving DecidableEq, Repr

structure BirthNationalityFacts where
  bornInBrazil : Bool
  foreignParentsServiceExceptionEstablished : Bool
  hasBrazilianParentAtBirth : Bool
  brazilianParentServingBrazil : Bool
  registeredAtCompetentBrazilianOffice : Bool
  residesInBrazil : Bool
  majorityReached : Bool
  optedForBrazilianNationality : Bool
  deriving DecidableEq, Repr

def nativeNationalityMeetsArt12I (facts : BirthNationalityFacts) : Prop :=
  (facts.bornInBrazil = true ∧ facts.foreignParentsServiceExceptionEstablished = false) ∨
  (facts.bornInBrazil = false ∧ facts.hasBrazilianParentAtBirth = true ∧
    (facts.brazilianParentServingBrazil = true ∨ facts.registeredAtCompetentBrazilianOffice = true ∨
      (facts.residesInBrazil = true ∧ facts.majorityReached = true ∧ facts.optedForBrazilianNationality = true)))

instance (facts : BirthNationalityFacts) : Decidable (nativeNationalityMeetsArt12I facts) := by
  unfold nativeNationalityMeetsArt12I
  infer_instance

theorem foreign_birth_requires_brazilian_parent (facts : BirthNationalityFacts)
    (foreignBirth : facts.bornInBrazil = false) (h : nativeNationalityMeetsArt12I facts) :
    facts.hasBrazilianParentAtBirth = true := by
  simp only [nativeNationalityMeetsArt12I, foreignBirth, Bool.false_eq_true, false_and,
    false_or, true_and] at h
  exact h.1

theorem unregistered_foreign_birth_option_requires_majority (facts : BirthNationalityFacts)
    (foreignBirth : facts.bornInBrazil = false)
    (notServing : facts.brazilianParentServingBrazil = false)
    (notRegistered : facts.registeredAtCompetentBrazilianOffice = false)
    (h : nativeNationalityMeetsArt12I facts) : facts.majorityReached = true := by
  simp only [nativeNationalityMeetsArt12I, foreignBirth, notServing, notRegistered,
    Bool.false_eq_true, false_and, false_or, true_and] at h
  exact h.2.2.1

theorem competent_registration_does_not_require_majority
    (exception resides majority opted : Bool) :
    nativeNationalityMeetsArt12I ⟨false, exception, true, false, true, resides, majority, opted⟩ := by
  simp [nativeNationalityMeetsArt12I]

/-- Anos completos e existência de tempo positivo após o último aniversário.
    O cálculo de aniversários civis e a continuidade da residência são externos. -/
structure ResidenceDuration where
  completedYears : Nat
  positiveRemainder : Bool
  deriving DecidableEq, Repr

def ResidenceDuration.strictlyExceedsYears (duration : ResidenceDuration) (years : Nat) : Prop :=
  years < duration.completedYears ∨
    (years = duration.completedYears ∧ duration.positiveRemainder = true)

instance (duration : ResidenceDuration) (years : Nat) : Decidable (duration.strictlyExceedsYears years) := by
  unfold ResidenceDuration.strictlyExceedsYears
  infer_instance

/-- II, a: requisitos especiais de originários de países de língua portuguesa.
    Não afirma aquisição automática; a concessão segue a forma da lei. -/
def portugueseOriginNaturalizationRequirements (originCertified uninterrupted moralFitness : Bool)
    (duration : ResidenceDuration) : Prop :=
  originCertified = true ∧ uninterrupted = true ∧ 1 ≤ duration.completedYears ∧ moralFitness = true

instance (origin uninterrupted moral : Bool) (duration : ResidenceDuration) :
    Decidable (portugueseOriginNaturalizationRequirements origin uninterrupted moral duration) := by
  unfold portugueseOriginNaturalizationRequirements
  infer_instance

/-- II, b: mais de quinze anos, sem condenação penal e com requerimento. -/
def longResidenceNaturalizationRequirements (duration : ResidenceDuration)
    (uninterrupted noCriminalConviction requested : Bool) : Prop :=
  duration.strictlyExceedsYears 15 ∧ uninterrupted = true ∧
    noCriminalConviction = true ∧ requested = true

instance (duration : ResidenceDuration) (uninterrupted noConviction requested : Bool) :
    Decidable (longResidenceNaturalizationRequirements duration uninterrupted noConviction requested) := by
  unfold longResidenceNaturalizationRequirements
  infer_instance

theorem exactly_fifteen_years_insufficient (uninterrupted noConviction requested : Bool) :
    ¬ longResidenceNaturalizationRequirements ⟨15, false⟩ uninterrupted noConviction requested := by
  simp [longResidenceNaturalizationRequirements, ResidenceDuration.strictlyExceedsYears]

theorem long_residence_does_not_waive_request (duration : ResidenceDuration)
    (uninterrupted noConviction : Bool) :
    ¬ longResidenceNaturalizationRequirements duration uninterrupted noConviction false := by
  simp [longResidenceNaturalizationRequirements]

inductive NativeReservationOffice where
  | president
  | vicePresident
  | chamberPresident
  | senatePresident
  | supremeFederalCourtJustice
  | diplomaticCareer
  | armedForcesOfficer
  | defenseMinister
  | other
  deriving DecidableEq, Repr

/-- § 3º: controla apenas a reserva de brasileiro nato, não a elegibilidade inteira. -/
def officeMeetsNativeReservation (office : NativeReservationOffice) (kind : BrazilianNationalityKind) : Prop :=
  office = .other ∨ kind = .native

instance (office : NativeReservationOffice) (kind : BrazilianNationalityKind) :
    Decidable (officeMeetsNativeReservation office kind) := by
  unfold officeMeetsNativeReservation
  infer_instance

theorem reserved_office_excludes_naturalized (office : NativeReservationOffice)
    (reserved : office ≠ .other) : ¬ officeMeetsNativeReservation office .naturalized := by
  simp [officeMeetsNativeReservation, reserved]

/-- § 2º: distinção legal exige hipótese prevista na própria Constituição. -/
def statutoryNationalityDistinctionMeetsArt12Paragraph2
    (createsNativeNaturalizedDistinction constitutionalExceptionCertified : Bool) : Prop :=
  createsNativeNaturalizedDistinction = false ∨ constitutionalExceptionCertified = true

instance (distinction exceptionCertified : Bool) :
    Decidable (statutoryNationalityDistinctionMeetsArt12Paragraph2 distinction exceptionCertified) := by
  unfold statutoryNationalityDistinctionMeetsArt12Paragraph2
  infer_instance

theorem ordinary_law_cannot_invent_nationality_distinction (distinction : Bool)
    (h : statutoryNationalityDistinctionMeetsArt12Paragraph2 distinction false) : distinction = false := by
  simpa [statutoryNationalityDistinctionMeetsArt12Paragraph2] using h

structure NationalityLossFacts where
  judicialCancellationSentence : Bool
  fraudInNaturalizationProcess : Bool
  attackOnConstitutionalOrderAndDemocraticState : Bool
  expressRenunciationBeforeCompetentBrazilianAuthority : Bool
  renunciationWouldCauseStatelessness : Bool
  acquiredForeignNationality : Bool
  deriving DecidableEq, Repr

def nationalityRenunciationMeetsArt12Paragraph4II (facts : NationalityLossFacts) : Prop :=
  facts.expressRenunciationBeforeCompetentBrazilianAuthority = true ∧
  facts.renunciationWouldCauseStatelessness = false

def nationalityLossGroundMeetsArt12Paragraph4 (kind : BrazilianNationalityKind)
    (facts : NationalityLossFacts) : Prop :=
  (kind = .naturalized ∧ facts.judicialCancellationSentence = true ∧
    (facts.fraudInNaturalizationProcess = true ∨ facts.attackOnConstitutionalOrderAndDemocraticState = true)) ∨
  nationalityRenunciationMeetsArt12Paragraph4II facts

instance (facts : NationalityLossFacts) : Decidable (nationalityRenunciationMeetsArt12Paragraph4II facts) := by
  unfold nationalityRenunciationMeetsArt12Paragraph4II
  infer_instance

instance (kind : BrazilianNationalityKind) (facts : NationalityLossFacts) :
    Decidable (nationalityLossGroundMeetsArt12Paragraph4 kind facts) := by
  unfold nationalityLossGroundMeetsArt12Paragraph4
  infer_instance

theorem renunciation_cannot_cause_statelessness (facts : NationalityLossFacts)
    (h : nationalityRenunciationMeetsArt12Paragraph4II facts) :
    facts.renunciationWouldCauseStatelessness = false := h.2

theorem foreign_nationality_alone_does_not_authorize_loss (kind : BrazilianNationalityKind)
    (acquired : Bool) :
    ¬ nationalityLossGroundMeetsArt12Paragraph4 kind ⟨false, false, false, false, false, acquired⟩ := by
  simp [nationalityLossGroundMeetsArt12Paragraph4, nationalityRenunciationMeetsArt12Paragraph4II]

theorem native_nationality_loss_requires_renunciation (facts : NationalityLossFacts)
    (h : nationalityLossGroundMeetsArt12Paragraph4 .native facts) :
    nationalityRenunciationMeetsArt12Paragraph4II facts := by
  simpa [nationalityLossGroundMeetsArt12Paragraph4] using h

/-- § 1º: igualdade de direitos sob reciprocidade, ressalvadas exceções da CF.
    Não atribui nacionalidade brasileira ou condição de brasileiro nato. -/
def portugueseParityMeetsArt12Paragraph1 (permanentResidence reciprocity constitutionalException : Bool) : Prop :=
  permanentResidence = true ∧ reciprocity = true ∧ constitutionalException = false

instance (permanent reciprocity exceptionCertified : Bool) :
    Decidable (portugueseParityMeetsArt12Paragraph1 permanent reciprocity exceptionCertified) := by
  unfold portugueseParityMeetsArt12Paragraph1
  infer_instance

theorem portuguese_parity_requires_reciprocity (permanent exceptionCertified : Bool) :
    ¬ portugueseParityMeetsArt12Paragraph1 permanent false exceptionCertified := by
  simp [portugueseParityMeetsArt12Paragraph1]

end Leis.Constitution
