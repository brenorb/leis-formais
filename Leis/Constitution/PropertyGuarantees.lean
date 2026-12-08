import Std

/-!
Recortes do art. 5º XXII–XXVI, XXX–XXXI. Classificações de função social,
regime, competência, avaliação e favorabilidade são certificadas externamente.
Nenhum predicado sozinho decide propriedade ou validade integral de execução.
-/
namespace Leis.Constitution

/-- XXII–XXIII: reconhecimento da garantia e do dever de função social.
    Não se infere perda automática da propriedade do descumprimento do dever. -/
def propertyInstitutionalGuaranteesMeetArt5XXIIAndXXIII
    (propertyRightGuaranteed socialFunctionDutyRecognized : Bool) : Prop :=
  propertyRightGuaranteed = true ∧ socialFunctionDutyRecognized = true

instance (right duty : Bool) :
    Decidable (propertyInstitutionalGuaranteesMeetArt5XXIIAndXXIII right duty) := by
  unfold propertyInstitutionalGuaranteesMeetArt5XXIIAndXXIII; infer_instance

theorem social_function_duty_does_not_replace_property_guarantee :
    ¬ propertyInstitutionalGuaranteesMeetArt5XXIIAndXXIII false true := by decide

inductive ExpropriationPurpose where
  | publicNecessity
  | publicUtility
  | socialInterest
  | other
  deriving DecidableEq, Repr

inductive CompensationMedium where
  | money
  | bonds
  | other
  deriving DecidableEq, Repr

structure GeneralExpropriationTransaction where
  generalArt5XXIVRegimeCertified : Bool
  purpose : ExpropriationPurpose
  lawfulProcedureCertified : Bool
  justCompensationAmountCertified : Bool
  justCompensationAmount : Nat
  paidAmount : Nat
  medium : CompensationMedium
  paymentTime : Nat
  ownershipTransferTime : Nat
  deriving DecidableEq, Repr

/-- XXIV: recorte da regra geral na transferência do domínio, não na imissão
    provisória na posse. Tempos são eventos ordenados certificados, não dias.
    Regimes constitucionais especiais não são julgados por este predicado. -/
def GeneralExpropriationTransaction.meetsGeneralArt5XXIV
    (transaction : GeneralExpropriationTransaction) : Prop :=
  transaction.generalArt5XXIVRegimeCertified = true ∧ transaction.purpose ≠ .other ∧
  transaction.lawfulProcedureCertified = true ∧ transaction.justCompensationAmountCertified = true ∧
  transaction.paidAmount = transaction.justCompensationAmount ∧ transaction.medium = .money ∧
  transaction.paymentTime < transaction.ownershipTransferTime

instance (transaction : GeneralExpropriationTransaction) : Decidable transaction.meetsGeneralArt5XXIV := by
  unfold GeneralExpropriationTransaction.meetsGeneralArt5XXIV; infer_instance

theorem general_expropriation_requires_payment_before_ownership_transfer
    (transaction : GeneralExpropriationTransaction) (h : transaction.meetsGeneralArt5XXIV) :
    transaction.paymentTime < transaction.ownershipTransferTime := h.2.2.2.2.2.2

theorem general_expropriation_does_not_accept_bonds_as_money
    (transaction : GeneralExpropriationTransaction) (bonds : transaction.medium = .bonds) :
    ¬ transaction.meetsGeneralArt5XXIV := by
  intro h
  have money := h.2.2.2.2.2.1
  simp_all

theorem general_expropriation_cannot_underpay_certified_just_amount
    (transaction : GeneralExpropriationTransaction)
    (underpaid : transaction.paidAmount < transaction.justCompensationAmount) :
    ¬ transaction.meetsGeneralArt5XXIV := by
  intro h
  have amount := h.2.2.2.2.1
  omega

theorem special_regime_not_established_by_general_expropriation_check
    (transaction : GeneralExpropriationTransaction)
    (special : transaction.generalArt5XXIVRegimeCertified = false) :
    ¬ transaction.meetsGeneralArt5XXIV := by
  intro h
  have := h.1
  simp_all

structure PublicDangerRequisition where
  imminentPublicDangerCertified : Bool
  competentAuthorityCertified : Bool
  privatePropertyUseCertified : Bool
  deriving DecidableEq, Repr

/-- XXV: fundamento do uso temporário de propriedade particular. Não representa
    transferência do domínio nem exige indenização prévia para este fundamento. -/
def PublicDangerRequisition.meetsArt5XXVUseGround (requisition : PublicDangerRequisition) : Prop :=
  requisition.imminentPublicDangerCertified = true ∧
  requisition.competentAuthorityCertified = true ∧ requisition.privatePropertyUseCertified = true

instance (requisition : PublicDangerRequisition) : Decidable requisition.meetsArt5XXVUseGround := by
  unfold PublicDangerRequisition.meetsArt5XXVUseGround; infer_instance

/-- A indenização ulterior deve estar assegurada se houver dano certificado.
    O predicado não fixa prazo, valor ou liquidação da indenização. -/
def requisitionCompensationGuaranteeMeetsArt5XXV
    (damageOccurredCertified subsequentCompensationAssured : Bool) : Prop :=
  damageOccurredCertified = true → subsequentCompensationAssured = true

instance (damage compensation : Bool) :
    Decidable (requisitionCompensationGuaranteeMeetsArt5XXV damage compensation) := by
  unfold requisitionCompensationGuaranteeMeetsArt5XXV; infer_instance

theorem public_danger_does_not_replace_requisition_competence (privateProperty : Bool) :
    ¬ (PublicDangerRequisition.mk true false privateProperty).meetsArt5XXVUseGround := by
  simp [PublicDangerRequisition.meetsArt5XXVUseGround]

theorem damaging_requisition_cannot_omit_compensation_guarantee :
    ¬ requisitionCompensationGuaranteeMeetsArt5XXV true false := by decide

structure SmallRuralPropertyExecution where
  smallRuralPropertyUnderLawCertified : Bool
  workedByFamilyCertified : Bool
  debtFromProductiveActivityCertified : Bool
  familyResidesOnProperty : Bool
  judicialSeizureForDebt : Bool
  deriving DecidableEq, Repr

/-- XXVI: âmbito específico da proteção constitucional. A residência no local
    não é requisito adicional. Classificação de área e exploração é externa. -/
def SmallRuralPropertyExecution.withinArt5XXVIProtectionScope
    (execution : SmallRuralPropertyExecution) : Prop :=
  execution.smallRuralPropertyUnderLawCertified = true ∧ execution.workedByFamilyCertified = true ∧
  execution.debtFromProductiveActivityCertified = true

def SmallRuralPropertyExecution.meetsArt5XXVISeizureBar
    (execution : SmallRuralPropertyExecution) : Prop :=
  execution.withinArt5XXVIProtectionScope → execution.judicialSeizureForDebt = false

instance (execution : SmallRuralPropertyExecution) : Decidable execution.withinArt5XXVIProtectionScope := by
  unfold SmallRuralPropertyExecution.withinArt5XXVIProtectionScope; infer_instance

instance (execution : SmallRuralPropertyExecution) : Decidable execution.meetsArt5XXVISeizureBar := by
  unfold SmallRuralPropertyExecution.meetsArt5XXVISeizureBar; infer_instance

theorem small_rural_protection_does_not_require_residence (residence : Bool) :
    (SmallRuralPropertyExecution.mk true true true residence false).withinArt5XXVIProtectionScope := by
  simp [SmallRuralPropertyExecution.withinArt5XXVIProtectionScope]

theorem protected_small_rural_property_cannot_be_seized
    (execution : SmallRuralPropertyExecution) (scope : execution.withinArt5XXVIProtectionScope)
    (h : execution.meetsArt5XXVISeizureBar) : execution.judicialSeizureForDebt = false := h scope

/-- XXX: garantia institucional de herança. Não determina quinhões individuais. -/
def inheritanceGuaranteeMeetsArt5XXX (inheritanceRightGuaranteed : Bool) : Prop :=
  inheritanceRightGuaranteed = true

instance (guaranteed : Bool) : Decidable (inheritanceGuaranteeMeetsArt5XXX guaranteed) := by
  unfold inheritanceGuaranteeMeetsArt5XXX; infer_instance

inductive SuccessionBeneficiaryRelation where
  | spouse
  | child
  | other
  deriving DecidableEq, Repr

structure ForeignDecedentSuccessionScope where
  foreignDecedentCertified : Bool
  assetsLocatedInBrazilCertified : Bool
  brazilianBeneficiaryCertified : Bool
  relation : SuccessionBeneficiaryRelation
  deriving DecidableEq, Repr

def ForeignDecedentSuccessionScope.withinArt5XXXI (scope : ForeignDecedentSuccessionScope) : Prop :=
  scope.foreignDecedentCertified = true ∧ scope.assetsLocatedInBrazilCertified = true ∧
  scope.brazilianBeneficiaryCertified = true ∧ (scope.relation = .spouse ∨ scope.relation = .child)

instance (scope : ForeignDecedentSuccessionScope) : Decidable scope.withinArt5XXXI := by
  unfold ForeignDecedentSuccessionScope.withinArt5XXXI; infer_instance

inductive SuccessionLawFavorability where
  | brazilianAtLeastAsFavorableCertified
  | decedentPersonalStrictlyMoreFavorableCertified
  | unassessed
  deriving DecidableEq, Repr

inductive SuccessionLawChoice where
  | brazilian
  | decedentPersonal
  deriving DecidableEq, Repr

/-- XXXI: resultado estabelecido por esta cláusula, não decisão global de
    conflitos de leis. Comparação não avaliada não é tratada como desfavorável. -/
def successionLawChoiceEstablishedUnderArt5XXXI (scope : ForeignDecedentSuccessionScope)
    (favorability : SuccessionLawFavorability) (choice : SuccessionLawChoice) : Prop :=
  scope.withinArt5XXXI ∧
  match favorability with
  | .brazilianAtLeastAsFavorableCertified => choice = .brazilian
  | .decedentPersonalStrictlyMoreFavorableCertified => choice = .decedentPersonal
  | .unassessed => False

instance (scope : ForeignDecedentSuccessionScope) (favorability : SuccessionLawFavorability)
    (choice : SuccessionLawChoice) :
    Decidable (successionLawChoiceEstablishedUnderArt5XXXI scope favorability choice) := by
  unfold successionLawChoiceEstablishedUnderArt5XXXI
  cases favorability <;> infer_instance

theorem more_favorable_personal_succession_law_displaces_brazilian_default
    (scope : ForeignDecedentSuccessionScope)
    (h : successionLawChoiceEstablishedUnderArt5XXXI scope
      .decedentPersonalStrictlyMoreFavorableCertified .brazilian) : False := by
  have impossible := h.2
  cases impossible

theorem unassessed_favorability_does_not_establish_succession_choice
    (scope : ForeignDecedentSuccessionScope) (choice : SuccessionLawChoice) :
    ¬ successionLawChoiceEstablishedUnderArt5XXXI scope .unassessed choice := by
  simp [successionLawChoiceEstablishedUnderArt5XXXI]

end Leis.Constitution
