import Std

/-!
Art. 5º IV–V, X, XII, XIV, XXXIII–XXXIV e LXXIX.
Recortes de garantias, pressupostos e deveres; classificações constitucionais,
competência, sigilos e requisitos legais são certificados externamente.
-/
namespace Leis.Constitution

/-- IV: anonimato constitucionalmente vedado já qualificado. Pseudônimo,
    denúncia anônima e sigilo profissional não são automaticamente esse fato. -/
def thoughtExpressionGuaranteeMeetsArt5IV
    (freedomAssured constitutionallyProhibitedAnonymityCertified : Bool) : Prop :=
  freedomAssured = true ∧ constitutionallyProhibitedAnonymityCertified = false

instance (freedom anonymity : Bool) : Decidable (thoughtExpressionGuaranteeMeetsArt5IV freedom anonymity) := by
  unfold thoughtExpressionGuaranteeMeetsArt5IV; infer_instance

structure ReplyAndCompensationGuarantees where
  grievanceGivingRiseToReplyCertified : Bool
  proportionateReplyAssured : Bool
  materialMoralOrImageCompensationDueCertified : Bool
  compensationAssured : Bool
  deriving DecidableEq, Repr

def ReplyAndCompensationGuarantees.meetsArt5V (guarantees : ReplyAndCompensationGuarantees) : Prop :=
  (guarantees.grievanceGivingRiseToReplyCertified = true → guarantees.proportionateReplyAssured = true) ∧
  (guarantees.materialMoralOrImageCompensationDueCertified = true → guarantees.compensationAssured = true)

instance (guarantees : ReplyAndCompensationGuarantees) : Decidable guarantees.meetsArt5V := by
  unfold ReplyAndCompensationGuarantees.meetsArt5V; infer_instance

theorem proportionate_reply_does_not_replace_due_compensation :
    ¬ (ReplyAndCompensationGuarantees.mk true true true false).meetsArt5V := by decide

theorem compensation_does_not_replace_due_reply :
    ¬ (ReplyAndCompensationGuarantees.mk true false true true).meetsArt5V := by decide

structure PersonalityProtectionGuarantees where
  intimacyProtected : Bool
  privateLifeProtected : Bool
  honorProtected : Bool
  imageProtected : Bool
  compensationRightForResultingMaterialOrMoralDamageRecognized : Bool
  deriving DecidableEq, Repr

def PersonalityProtectionGuarantees.meetsArt5X (guarantees : PersonalityProtectionGuarantees) : Prop :=
  guarantees.intimacyProtected = true ∧ guarantees.privateLifeProtected = true ∧
  guarantees.honorProtected = true ∧ guarantees.imageProtected = true ∧
  guarantees.compensationRightForResultingMaterialOrMoralDamageRecognized = true

instance (guarantees : PersonalityProtectionGuarantees) : Decidable guarantees.meetsArt5X := by
  unfold PersonalityProtectionGuarantees.meetsArt5X; infer_instance

theorem honor_protection_does_not_replace_image_protection (intimacy privateLife compensation : Bool) :
    ¬ (PersonalityProtectionGuarantees.mk intimacy privateLife true false compensation).meetsArt5X := by
  simp [PersonalityProtectionGuarantees.meetsArt5X]

inductive InterceptionPurpose where
  | criminalInvestigation
  | criminalProceedingInstruction
  | other
  deriving DecidableEq, Repr

structure CommunicationsInterceptionContext where
  withinApplicableArt5XIIInterceptionRegimeCertified : Bool
  judicialOrder : Bool
  competentJudgeCertified : Bool
  statutoryCasesSatisfiedCertified : Bool
  statutoryExecutionFormSatisfiedCertified : Bool
  purpose : InterceptionPurpose
  deriving DecidableEq, Repr

/-- XII: condições da interceptação no regime certificado, abrangendo fluxo
    informático/telemático quando juridicamente enquadrado (Lei 9.296 art. 1º).
    Não julga busca de dados armazenados ou toda forma de acesso a informações. -/
def CommunicationsInterceptionContext.meetsSpecifiedArt5XIIConditions
    (ctx : CommunicationsInterceptionContext) : Prop :=
  ctx.withinApplicableArt5XIIInterceptionRegimeCertified = true ∧ ctx.judicialOrder = true ∧
  ctx.competentJudgeCertified = true ∧ ctx.statutoryCasesSatisfiedCertified = true ∧
  ctx.statutoryExecutionFormSatisfiedCertified = true ∧ ctx.purpose ≠ .other

instance (ctx : CommunicationsInterceptionContext) : Decidable ctx.meetsSpecifiedArt5XIIConditions := by
  unfold CommunicationsInterceptionContext.meetsSpecifiedArt5XIIConditions; infer_instance

theorem judicial_order_alone_does_not_supply_criminal_interception_purpose
    (scope competent casesMet formMet : Bool) :
    ¬ (CommunicationsInterceptionContext.mk scope true competent casesMet formMet .other).meetsSpecifiedArt5XIIConditions := by
  simp [CommunicationsInterceptionContext.meetsSpecifiedArt5XIIConditions]

theorem criminal_investigation_does_not_replace_judicial_order
    (scope competent casesMet formMet : Bool) :
    ¬ (CommunicationsInterceptionContext.mk scope false competent casesMet formMet
      .criminalInvestigation).meetsSpecifiedArt5XIIConditions := by
  simp [CommunicationsInterceptionContext.meetsSpecifiedArt5XIIConditions]

theorem judicial_interception_still_requires_statutory_form
    (scope competent casesMet : Bool) (purpose : InterceptionPurpose) :
    ¬ (CommunicationsInterceptionContext.mk scope true competent casesMet false
      purpose).meetsSpecifiedArt5XIIConditions := by
  simp [CommunicationsInterceptionContext.meetsSpecifiedArt5XIIConditions]

def informationAndSourceGuaranteesMeetArt5XIV
    (informationAccessAssured sourceSecrecyNecessaryForProfessionCertified sourceSecrecyProtected : Bool) : Prop :=
  informationAccessAssured = true ∧
  (sourceSecrecyNecessaryForProfessionCertified = true → sourceSecrecyProtected = true)

instance (access necessary protectedSource : Bool) :
    Decidable (informationAndSourceGuaranteesMeetArt5XIV access necessary protectedSource) := by
  unfold informationAndSourceGuaranteesMeetArt5XIV; infer_instance

theorem information_access_does_not_replace_qualified_source_secrecy :
    ¬ informationAndSourceGuaranteesMeetArt5XIV true true false := by decide

theorem identified_expression_compatible_with_professional_source_secrecy :
    thoughtExpressionGuaranteeMeetsArt5IV true false ∧
    informationAndSourceGuaranteesMeetArt5XIV true true true := by decide

inductive PublicInformationInterest where
  | personal
  | collective
  | general
  deriving DecidableEq, Repr

structure PublicInformationRequest where
  heldByPublicBodyCertified : Bool
  interest : PublicInformationInterest
  secrecyIndispensableToSocietyAndStateSecurityCertified : Bool
  otherConstitutionalDisclosureGuardsSatisfiedCertified : Bool
  receivedAt : Nat
  legalDeadline : Nat
  deadlineNotBeforeReceipt : receivedAt ≤ legalDeadline
  deriving DecidableEq, Repr

/-- XXXIII: dever de resposta estabelecido neste recorte, com demais limites
    constitucionais certificados. Interesse coletivo ou geral não exige ser
    titular de dado pessoal; proteção de dados não é dispensada por esse fato. -/
def PublicInformationRequest.disclosureDutyEstablishedUnderArt5XXXIII
    (request : PublicInformationRequest) : Prop :=
  request.heldByPublicBodyCertified = true ∧
  request.secrecyIndispensableToSocietyAndStateSecurityCertified = false ∧
  request.otherConstitutionalDisclosureGuardsSatisfiedCertified = true

/-- Avaliação de resposta já prestada, não declaração de mora antes do prazo.
    O marco legal inclui os regimes legais de contagem e prorrogação externos. -/
def PublicInformationRequest.responseWithinLegalClock (request : PublicInformationRequest)
    (providedAt : Nat) : Prop :=
  request.receivedAt ≤ providedAt ∧ providedAt ≤ request.legalDeadline

instance (request : PublicInformationRequest) :
    Decidable request.disclosureDutyEstablishedUnderArt5XXXIII := by
  unfold PublicInformationRequest.disclosureDutyEstablishedUnderArt5XXXIII; infer_instance

instance (request : PublicInformationRequest) (providedAt : Nat) :
    Decidable (request.responseWithinLegalClock providedAt) := by
  unfold PublicInformationRequest.responseWithinLegalClock; infer_instance

theorem public_information_duty_independent_of_interest_kind
    (request : PublicInformationRequest) (interest : PublicInformationInterest) :
    ({ request with interest := interest }).disclosureDutyEstablishedUnderArt5XXXIII ↔
    request.disclosureDutyEstablishedUnderArt5XXXIII := Iff.rfl

theorem indispensable_security_secrecy_blocks_specified_disclosure_duty
    (request : PublicInformationRequest)
    (secrecy : request.secrecyIndispensableToSocietyAndStateSecurityCertified = true) :
    ¬ request.disclosureDutyEstablishedUnderArt5XXXIII := by
  intro h
  have := h.2.1
  simp_all

theorem response_after_legal_deadline_not_timely (request : PublicInformationRequest)
    (providedAt : Nat) (late : request.legalDeadline < providedAt) :
    ¬ request.responseWithinLegalClock providedAt := by
  unfold PublicInformationRequest.responseWithinLegalClock
  omega

inductive ConstitutionalPetitionPurpose where
  | defenseOfRights
  | againstIllegality
  | againstAbuseOfPower
  | other
  deriving DecidableEq, Repr

/-- XXXIV a: finalidade constitucional e petição aos Poderes Públicos. -/
def petitionFeeIndependenceGuaranteedByArt5XXXIV (purpose : ConstitutionalPetitionPurpose)
    (petitionToPublicPowersCertified : Bool) : Prop :=
  purpose ≠ .other ∧ petitionToPublicPowersCertified = true

instance (purpose : ConstitutionalPetitionPurpose) (publicPowers : Bool) :
    Decidable (petitionFeeIndependenceGuaranteedByArt5XXXIV purpose publicPowers) := by
  unfold petitionFeeIndependenceGuaranteedByArt5XXXIV; infer_instance

/-- XXXIV b: certidões públicas para defesa de direitos ou esclarecimento de
    situação de interesse pessoal; não se limita a registro de nascimento. -/
def certificateFeeIndependenceGuaranteedByArt5XXXIV
    (publicOfficeCertificateCertified rightsDefensePurposeCertified
      clarificationOfPersonalSituationPurposeCertified : Bool) : Prop :=
  publicOfficeCertificateCertified = true ∧
  (rightsDefensePurposeCertified = true ∨ clarificationOfPersonalSituationPurposeCertified = true)

instance (publicOffice rights personal : Bool) :
    Decidable (certificateFeeIndependenceGuaranteedByArt5XXXIV publicOffice rights personal) := by
  unfold certificateFeeIndependenceGuaranteedByArt5XXXIV; infer_instance

theorem personal_situation_certificate_has_independent_fee_guarantee :
    certificateFeeIndependenceGuaranteedByArt5XXXIV true false true := by decide

/-- LXXIX: proteção na forma da lei, inclusive em meio digital; ambos os
    certificados abrangem a conformidade do respectivo regime de proteção. -/
def personalDataProtectionGuaranteeMeetsArt5LXXIX
    (digitalProtectionUnderLawCertified nonDigitalProtectionUnderLawCertified : Bool) : Prop :=
  digitalProtectionUnderLawCertified = true ∧ nonDigitalProtectionUnderLawCertified = true

instance (digital nonDigital : Bool) :
    Decidable (personalDataProtectionGuaranteeMeetsArt5LXXIX digital nonDigital) := by
  unfold personalDataProtectionGuaranteeMeetsArt5LXXIX; infer_instance

theorem digital_data_protection_does_not_replace_non_digital_protection :
    ¬ personalDataProtectionGuaranteeMeetsArt5LXXIX true false := by decide

end Leis.Constitution
