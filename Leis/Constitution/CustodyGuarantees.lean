import Leis.Constitution.ConstitutionalRemedies

/-!
Art. 5º XLIX–L, LXI–LXVII e LXXV. Os fatos e a qualificação jurídica das
hipóteses são entradas certificadas. Atender ao fundamento do LXI não certifica
a regularidade completa de uma prisão. Prisão civil aplica LXVII junto à SV 25.
-/
namespace Leis.Constitution

structure ArrestGrounds where
  flagranteDelictoCertified : Bool
  judicialOrderWritten : Bool
  judicialOrderReasoned : Bool
  judicialAuthorityCompetent : Bool
  militaryTransgressionDefinedByLawCertified : Bool
  properlyMilitaryCrimeDefinedByLawCertified : Bool
  deriving DecidableEq, Repr

def ArrestGrounds.meetsArt5LXI (grounds : ArrestGrounds) : Prop :=
  grounds.flagranteDelictoCertified = true ∨
  (grounds.judicialOrderWritten = true ∧ grounds.judicialOrderReasoned = true ∧
    grounds.judicialAuthorityCompetent = true) ∨
  grounds.militaryTransgressionDefinedByLawCertified = true ∨
  grounds.properlyMilitaryCrimeDefinedByLawCertified = true

instance (grounds : ArrestGrounds) : Decidable grounds.meetsArt5LXI := by
  unfold ArrestGrounds.meetsArt5LXI; infer_instance

theorem judicial_arrest_alone_requires_all_order_guarantees (written reasoned competent : Bool) :
    (ArrestGrounds.mk false written reasoned competent false false).meetsArt5LXI ↔
    written = true ∧ reasoned = true ∧ competent = true := by
  simp [ArrestGrounds.meetsArt5LXI]

theorem flagrante_ground_does_not_require_prior_judicial_order :
    (ArrestGrounds.mk true false false false false false).meetsArt5LXI := by decide

structure ArrestCommunication where
  arrestAndLocationImmediatelySentToCompetentJudge : Bool
  arrestAndLocationImmediatelySentToFamily : Bool
  arrestAndLocationImmediatelySentToIndicatedPerson : Bool
  deriving DecidableEq, Repr

/-- LXII: juiz E (família OU pessoa indicada), incluindo prisão e localização. -/
def ArrestCommunication.meetsArt5LXII (notice : ArrestCommunication) : Prop :=
  notice.arrestAndLocationImmediatelySentToCompetentJudge = true ∧
  (notice.arrestAndLocationImmediatelySentToFamily = true ∨
    notice.arrestAndLocationImmediatelySentToIndicatedPerson = true)

instance (notice : ArrestCommunication) : Decidable notice.meetsArt5LXII := by
  unfold ArrestCommunication.meetsArt5LXII; infer_instance

theorem family_notice_does_not_replace_judicial_notice (family indicated : Bool) :
    ¬ (ArrestCommunication.mk false family indicated).meetsArt5LXII := by
  simp [ArrestCommunication.meetsArt5LXII]

theorem indicated_person_can_fulfill_personal_notice_branch :
    (ArrestCommunication.mk true false true).meetsArt5LXII := by decide

structure PrisonerDefenseGuarantees where
  informedOfRightsIncludingSilence : Bool
  familyAssistanceAssured : Bool
  lawyerAssistanceAssured : Bool
  arrestResponsiblePersonsIdentified : Bool
  policeInterrogationOccurs : Bool
  policeInterrogationResponsiblePersonsIdentified : Bool
  deriving DecidableEq, Repr

/-- LXIII–LXIV: calar não é falha de colaboração; assistência e identificação
    são garantias separadas. A identificação no interrogatório é condicional
    à ocorrência de interrogatório, não a renúncia presumida do preso. -/
def PrisonerDefenseGuarantees.meetsArt5LXIIIAndLXIV (rights : PrisonerDefenseGuarantees) : Prop :=
  rights.informedOfRightsIncludingSilence = true ∧
  rights.familyAssistanceAssured = true ∧ rights.lawyerAssistanceAssured = true ∧
  rights.arrestResponsiblePersonsIdentified = true ∧
  (rights.policeInterrogationOccurs = true →
    rights.policeInterrogationResponsiblePersonsIdentified = true)

instance (rights : PrisonerDefenseGuarantees) : Decidable rights.meetsArt5LXIIIAndLXIV := by
  unfold PrisonerDefenseGuarantees.meetsArt5LXIIIAndLXIV; infer_instance

theorem rights_information_does_not_replace_lawyer_assistance
    (family arrestIdentity interrogation interrogationIdentity : Bool) :
    ¬ (PrisonerDefenseGuarantees.mk true family false arrestIdentity interrogation
      interrogationIdentity).meetsArt5LXIIIAndLXIV := by
  simp [PrisonerDefenseGuarantees.meetsArt5LXIIIAndLXIV]

theorem interrogation_requires_responsible_persons_identification
    (rights : PrisonerDefenseGuarantees) (h : rights.meetsArt5LXIIIAndLXIV)
    (occurs : rights.policeInterrogationOccurs = true) :
    rights.policeInterrogationResponsiblePersonsIdentified = true := h.2.2.2.2 occurs

structure PrisonerIntegrityGuarantees where
  physicalIntegrityRespected : Bool
  moralIntegrityRespected : Bool
  breastfeedingPrisonerScopeCertified : Bool
  conditionsToRemainWithChildDuringBreastfeedingAssured : Bool
  deriving DecidableEq, Repr

def PrisonerIntegrityGuarantees.meetsArt5XLIXAndL (rights : PrisonerIntegrityGuarantees) : Prop :=
  rights.physicalIntegrityRespected = true ∧ rights.moralIntegrityRespected = true ∧
  (rights.breastfeedingPrisonerScopeCertified = true →
    rights.conditionsToRemainWithChildDuringBreastfeedingAssured = true)

instance (rights : PrisonerIntegrityGuarantees) : Decidable rights.meetsArt5XLIXAndL := by
  unfold PrisonerIntegrityGuarantees.meetsArt5XLIXAndL; infer_instance

theorem physical_integrity_does_not_replace_moral_integrity (scope conditions : Bool) :
    ¬ (PrisonerIntegrityGuarantees.mk true false scope conditions).meetsArt5XLIXAndL := by
  simp [PrisonerIntegrityGuarantees.meetsArt5XLIXAndL]

/-- LXV: existência de ilegalidade já certificada, não inferida automaticamente
    de cada defeito procedimental. O inciso exige relaxamento judicial imediato. -/
def unlawfulCustodyResponseMeetsArt5LXV
    (unlawfulCustodyCertified immediateJudicialRelease : Bool) : Prop :=
  unlawfulCustodyCertified = true → immediateJudicialRelease = true

instance (unlawful release : Bool) :
    Decidable (unlawfulCustodyResponseMeetsArt5LXV unlawful release) := by
  unfold unlawfulCustodyResponseMeetsArt5LXV; infer_instance

theorem known_unlawful_custody_cannot_await_later_release :
    ¬ unlawfulCustodyResponseMeetsArt5LXV true false := by decide

/-- LXVI: a admissibilidade jurídica da liberdade provisória é uma entrada
    qualificada; a mera etiqueta de crime afiançável não a substitui. -/
def provisionalFreedomTreatmentMeetsArt5LXVI
    (legalProvisionalFreedomConditionsMetCertified takenIntoCustody keptInCustody : Bool) : Prop :=
  legalProvisionalFreedomConditionsMetCertified = true →
    takenIntoCustody = false ∧ keptInCustody = false

instance (conditions taken kept : Bool) :
    Decidable (provisionalFreedomTreatmentMeetsArt5LXVI conditions taken kept) := by
  unfold provisionalFreedomTreatmentMeetsArt5LXVI; infer_instance

theorem applicable_provisional_freedom_excludes_continued_custody (taken : Bool) :
    ¬ provisionalFreedomTreatmentMeetsArt5LXVI true taken true := by
  simp [provisionalFreedomTreatmentMeetsArt5LXVI]

inductive CivilDebtCustodyGround where
  | maintenanceDefault (voluntary inexcusable : Bool)
  | unfaithfulDeposit
  | otherDebt
  deriving DecidableEq, Repr

/-- Somente comparação textual. Não é regra de autorização aplicável: a
    exceção do depósito é afastada pela SV 25 na função conjunta abaixo. -/
def civilDebtCustodyWithinLiteralArt5LXVIIExceptions (ground : CivilDebtCustodyGround) : Prop :=
  match ground with
  | .maintenanceDefault voluntary inexcusable => voluntary = true ∧ inexcusable = true
  | .unfaithfulDeposit => True
  | .otherDebt => False

instance (ground : CivilDebtCustodyGround) :
    Decidable (civilDebtCustodyWithinLiteralArt5LXVIIExceptions ground) := by
  cases ground <;> unfold civilDebtCustodyWithinLiteralArt5LXVIIExceptions <;> infer_instance

/-- LXVII + SV 25: passa apenas pela vedação material aqui tratada.
    Procedimento, parcelas exigíveis, proporcionalidade e demais regras ainda
    precisam de avaliação. Não confundir com prisão penal por fato distinto. -/
def civilDebtCustodyPassesArt5LXVIIAndSV25 (ground : CivilDebtCustodyGround) : Prop :=
  civilDebtCustodyWithinLiteralArt5LXVIIExceptions ground ∧ ground ≠ .unfaithfulDeposit

instance (ground : CivilDebtCustodyGround) :
    Decidable (civilDebtCustodyPassesArt5LXVIIAndSV25 ground) := by
  unfold civilDebtCustodyPassesArt5LXVIIAndSV25; infer_instance

theorem unfaithful_deposit_civil_custody_always_blocked :
    ¬ civilDebtCustodyPassesArt5LXVIIAndSV25 .unfaithfulDeposit := by decide

theorem literal_deposit_exception_not_sufficient_for_applicable_custody :
    civilDebtCustodyWithinLiteralArt5LXVIIExceptions .unfaithfulDeposit ∧
    ¬ civilDebtCustodyPassesArt5LXVIIAndSV25 .unfaithfulDeposit := by decide

theorem civil_debt_custody_requires_qualified_maintenance_default (ground : CivilDebtCustodyGround)
    (h : civilDebtCustodyPassesArt5LXVIIAndSV25 ground) :
    ground = .maintenanceDefault true true := by
  cases ground with
  | maintenanceDefault voluntary inexcusable =>
    rcases h.1 with ⟨hv, hi⟩
    simp_all
  | unfaithfulDeposit => exact False.elim (h.2 rfl)
  | otherDebt => exact False.elim h.1

theorem excusable_maintenance_default_not_in_custody_exception (voluntary : Bool) :
    ¬ civilDebtCustodyPassesArt5LXVIIAndSV25 (.maintenanceDefault voluntary false) := by
  simp [civilDebtCustodyPassesArt5LXVIIAndSV25, civilDebtCustodyWithinLiteralArt5LXVIIExceptions]

/-- LXXV: gatilhos constitucionais de indenização, não cálculo do valor.
    O excesso de tempo é certificado segundo o título judicial aplicável,
    sem ser confundido com duração de qualquer prisão provisória. -/
def stateCompensationGroundUnderArt5LXXV
    (convictedDueToJudicialErrorCertified heldBeyondSentenceTimeCertified : Bool) : Prop :=
  convictedDueToJudicialErrorCertified = true ∨ heldBeyondSentenceTimeCertified = true

instance (error excess : Bool) : Decidable (stateCompensationGroundUnderArt5LXXV error excess) := by
  unfold stateCompensationGroundUnderArt5LXXV; infer_instance

theorem excessive_sentence_custody_compensation_does_not_require_wrongful_conviction
    (judicialError : Bool) : stateCompensationGroundUnderArt5LXXV judicialError true := by
  simp [stateCompensationGroundUnderArt5LXXV]

end Leis.Constitution
