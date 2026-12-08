import Leis.Constitution.CustodyGuarantees
import Leis.Constitution.Nationality

/-!
Art. 5º XXXV, XXXVII, LI–LX e LXXVIII. Requisitos e deveres constitucionais
necessários; não são uma decisão de mérito ou de admissibilidade completa.
Prova ilícita, competência, finalidade e prazos são qualificações externas.
-/
namespace Leis.Constitution

inductive ExtraditionNationality where
  | brazilian (kind : BrazilianNationalityKind)
  | foreign
  deriving DecidableEq, Repr

/-- LI–LII: passa somente pelas barreiras constitucionais aqui classificadas.
    Não decide extradição, deportação, expulsão ou entrega ao TPI. -/
def extraditionPassesArt5NationalityBars (nationality : ExtraditionNationality)
    (commonCrimeBeforeNaturalizationCertified provenDrugTraffickingUnderLaw
      politicalOrOpinionCrimeCertified : Bool) : Prop :=
  match nationality with
  | .brazilian .native => False
  | .brazilian .naturalized =>
    commonCrimeBeforeNaturalizationCertified = true ∨ provenDrugTraffickingUnderLaw = true
  | .foreign => politicalOrOpinionCrimeCertified = false

instance (nationality : ExtraditionNationality) (before drugs political : Bool) :
    Decidable (extraditionPassesArt5NationalityBars nationality before drugs political) := by
  cases nationality with
  | brazilian kind => cases kind <;> unfold extraditionPassesArt5NationalityBars <;> infer_instance
  | foreign => unfold extraditionPassesArt5NationalityBars; infer_instance

theorem native_brazilian_extradition_bar_has_no_drug_exception (before drugs political : Bool) :
    ¬ extraditionPassesArt5NationalityBars (.brazilian .native) before drugs political := by
  simp [extraditionPassesArt5NationalityBars]

theorem naturalized_extradition_needs_specific_exception (political : Bool) :
    ¬ extraditionPassesArt5NationalityBars (.brazilian .naturalized) false false political := by
  simp [extraditionPassesArt5NationalityBars]

theorem foreign_political_extradition_blocked (before drugs : Bool) :
    ¬ extraditionPassesArt5NationalityBars .foreign before drugs true := by
  simp [extraditionPassesArt5NationalityBars]

structure ProceduralGuarantees where
  prosecuted : Bool
  sentenced : Bool
  authorityCompetentCertified : Bool
  libertyDeprived : Bool
  propertyDeprived : Bool
  dueProcessSatisfiedCertified : Bool
  judicialLitigant : Bool
  administrativeLitigant : Bool
  accused : Bool
  adversarialHearingAssured : Bool
  fullDefenseWithInherentMeansAndRemediesAssured : Bool
  deriving DecidableEq, Repr

def ProceduralGuarantees.meetsArt5LIIIToLV (rights : ProceduralGuarantees) : Prop :=
  ((rights.prosecuted = true ∨ rights.sentenced = true) →
    rights.authorityCompetentCertified = true) ∧
  ((rights.libertyDeprived = true ∨ rights.propertyDeprived = true) →
    rights.dueProcessSatisfiedCertified = true) ∧
  ((rights.judicialLitigant = true ∨ rights.administrativeLitigant = true ∨ rights.accused = true) →
    rights.adversarialHearingAssured = true ∧
    rights.fullDefenseWithInherentMeansAndRemediesAssured = true)

instance (rights : ProceduralGuarantees) : Decidable rights.meetsArt5LIIIToLV := by
  unfold ProceduralGuarantees.meetsArt5LIIIToLV; infer_instance

theorem sentencing_requires_competent_authority (rights : ProceduralGuarantees)
    (h : rights.meetsArt5LIIIToLV) (sentenced : rights.sentenced = true) :
    rights.authorityCompetentCertified = true := h.1 (Or.inr sentenced)

theorem property_deprivation_requires_due_process (rights : ProceduralGuarantees)
    (h : rights.meetsArt5LIIIToLV) (deprived : rights.propertyDeprived = true) :
    rights.dueProcessSatisfiedCertified = true := h.2.1 (Or.inr deprived)

theorem administrative_litigant_has_defense_guarantees (rights : ProceduralGuarantees)
    (h : rights.meetsArt5LIIIToLV) (litigant : rights.administrativeLitigant = true) :
    rights.adversarialHearingAssured = true ∧
    rights.fullDefenseWithInherentMeansAndRemediesAssured = true :=
  h.2.2 (Or.inr (Or.inl litigant))

/-- LVI: qualificação de ilicitude já estabelecida; não determina admissibilidade
    por todos os demais critérios se a obtenção for lícita. -/
def evidenceAdmissionMeetsArt5LVI (obtainedIllicitlyCertified admitted : Bool) : Prop :=
  obtainedIllicitlyCertified = true → admitted = false

instance (illicit admitted : Bool) : Decidable (evidenceAdmissionMeetsArt5LVI illicit admitted) := by
  unfold evidenceAdmissionMeetsArt5LVI; infer_instance

theorem illicit_evidence_cannot_be_admitted_under_LVI :
    ¬ evidenceAdmissionMeetsArt5LVI true true := by decide

/-- LVII: condição necessária para tratamento como culpado. Não se afirma
    culpa automaticamente após qualquer trânsito, nem se decide prisão cautelar. -/
def guiltTreatmentMeetsArt5LVII (treatedAsGuilty finalCriminalConvictionCertified : Bool) : Prop :=
  treatedAsGuilty = true → finalCriminalConvictionCertified = true

instance (treated finalConviction : Bool) : Decidable (guiltTreatmentMeetsArt5LVII treated finalConviction) := by
  unfold guiltTreatmentMeetsArt5LVII; infer_instance

theorem pending_conviction_excludes_guilt_treatment :
    ¬ guiltTreatmentMeetsArt5LVII true false := by decide

theorem judicial_arrest_ground_does_not_establish_guilt :
    (ArrestGrounds.mk false true true true false false).meetsArt5LXI ∧
    guiltTreatmentMeetsArt5LVII false false ∧ ¬ guiltTreatmentMeetsArt5LVII true false := by decide

/-- LVIII: identificação criminal de quem já está civilmente identificado
    depende de hipótese legal certificada. Não autoriza identificação arbitrária
    de quem ainda não tenha identificação civil. -/
def criminalIdentificationMeetsArt5LVIII
    (civillyIdentified criminalIdentificationPerformed statutoryExceptionCertified : Bool) : Prop :=
  civillyIdentified = true ∧ criminalIdentificationPerformed = true →
    statutoryExceptionCertified = true

instance (civil criminal exceptionCertified : Bool) :
    Decidable (criminalIdentificationMeetsArt5LVIII civil criminal exceptionCertified) := by
  unfold criminalIdentificationMeetsArt5LVIII; infer_instance

theorem civil_identification_blocks_criminal_identification_without_legal_exception :
    ¬ criminalIdentificationMeetsArt5LVIII true true false := by decide

/-- LIX: o prazo de promoção da ação pública e sua inobservância são
    certificados. Não confundir com discordância sobre arquivamento regular. -/
def subsidiaryPrivateProsecutionGroundUnderArt5LIX
    (publicProsecutionCrimeCertified publicActionNotInstitutedWithinLegalDeadlineCertified : Bool) : Prop :=
  publicProsecutionCrimeCertified = true ∧
  publicActionNotInstitutedWithinLegalDeadlineCertified = true

instance (publicCrime missedDeadline : Bool) :
    Decidable (subsidiaryPrivateProsecutionGroundUnderArt5LIX publicCrime missedDeadline) := by
  unfold subsidiaryPrivateProsecutionGroundUnderArt5LIX; infer_instance

theorem subsidiary_private_action_needs_public_action_deadline_failure (publicCrime : Bool) :
    ¬ subsidiaryPrivateProsecutionGroundUnderArt5LIX publicCrime false := by
  simp [subsidiaryPrivateProsecutionGroundUnderArt5LIX]

/-- LX: fundamento e lei para restrição da publicidade, sem presumir que
    qualquer alegação de intimidade exige segredo de todo o processo. -/
def proceduralPublicityRestrictionMeetsArt5LX
    (restricted legalProvisionCertified privacyRequiresCertified socialInterestRequiresCertified : Bool) : Prop :=
  restricted = true → legalProvisionCertified = true ∧
    (privacyRequiresCertified = true ∨ socialInterestRequiresCertified = true)

instance (restricted law privacy social : Bool) :
    Decidable (proceduralPublicityRestrictionMeetsArt5LX restricted law privacy social) := by
  unfold proceduralPublicityRestrictionMeetsArt5LX; infer_instance

theorem statutory_secrecy_without_constitutional_ground_insufficient (law : Bool) :
    ¬ proceduralPublicityRestrictionMeetsArt5LX true law false false := by
  simp [proceduralPublicityRestrictionMeetsArt5LX]

/-- XXXV: veto à exclusão legislativa da apreciação de lesão ou ameaça a direito.
    Requisitos processuais legítimos não são classificados como exclusão por si. -/
def legislativeJudicialAccessMeetsArt5XXXV
    (injuryOrThreatToRightCertified legislativeExclusionOfJudicialReview : Bool) : Prop :=
  injuryOrThreatToRightCertified = true → legislativeExclusionOfJudicialReview = false

instance (injury exclusion : Bool) : Decidable (legislativeJudicialAccessMeetsArt5XXXV injury exclusion) := by
  unfold legislativeJudicialAccessMeetsArt5XXXV; infer_instance

theorem threatened_right_cannot_be_legislatively_excluded_from_review :
    ¬ legislativeJudicialAccessMeetsArt5XXXV true true := by decide

def tribunalArrangementMeetsArt5XXXVII (exceptionalTribunalCertified : Bool) : Prop :=
  exceptionalTribunalCertified = false

instance (exceptional : Bool) : Decidable (tribunalArrangementMeetsArt5XXXVII exceptional) := by
  unfold tribunalArrangementMeetsArt5XXXVII; infer_instance

/-- LXXVIII: duração razoável e meios de celeridade são condições cumulativas.
    A razoabilidade é avaliação certificada, sem prazo universal inventado. -/
def processDurationGuaranteesMeetArt5LXXVIII
    (judicialOrAdministrativeProcess reasonableDurationCertified celerityMeansAssured : Bool) : Prop :=
  judicialOrAdministrativeProcess = true →
    reasonableDurationCertified = true ∧ celerityMeansAssured = true

instance (scope reasonable means : Bool) :
    Decidable (processDurationGuaranteesMeetArt5LXXVIII scope reasonable means) := by
  unfold processDurationGuaranteesMeetArt5LXXVIII; infer_instance

theorem celerity_means_do_not_replace_reasonable_duration :
    ¬ processDurationGuaranteesMeetArt5LXXVIII true false true := by decide

end Leis.Constitution
