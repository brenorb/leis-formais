import Leis.Constitution.LegislativeConstraints

/-!
Recortes do art. 5º: XI, XVI, XIX, XXXIX, XL e XLVII.
Fatos jurídicos (flagrante, consentimento válido, competência, benefício penal,
guerra declarada) são entradas certificadas, não inferidas de relatos.
Estes predicados expressam requisitos dos incisos indicados, sem esgotar
legislação regulamentadora, prova dos fatos ou jurisprudência.
-/

namespace Leis.Constitution

structure HomeEntryContext where
  residentConsent : Bool
  flagranteDelicto : Bool
  disaster : Bool
  renderingAid : Bool
  daytime : Bool
  judicialDetermination : Bool
  deriving DecidableEq, Repr

/-- XI: determinação judicial sem consentimento depende de ser durante o dia;
    flagrante, desastre e socorro são hipóteses independentes dessa condição. -/
def HomeEntryContext.meetsArt5XI (ctx : HomeEntryContext) : Prop :=
  ctx.residentConsent = true ∨ ctx.flagranteDelicto = true ∨ ctx.disaster = true ∨
  ctx.renderingAid = true ∨ (ctx.daytime = true ∧ ctx.judicialDetermination = true)

instance (ctx : HomeEntryContext) : Decidable ctx.meetsArt5XI := by
  unfold HomeEntryContext.meetsArt5XI
  infer_instance

theorem judicial_entry_alone_requires_daytime (daytime : Bool)
    (h : (HomeEntryContext.mk false false false false daytime true).meetsArt5XI) :
    daytime = true := by
  simpa [HomeEntryContext.meetsArt5XI] using h

theorem nighttime_aid_meets_home_exception (consent flagrante disaster judicial : Bool) :
    (HomeEntryContext.mk consent flagrante disaster true false judicial).meetsArt5XI := by
  simp [HomeEntryContext.meetsArt5XI]

theorem unconsented_entry_without_any_exception_blocked (daytime : Bool) :
    ¬ (HomeEntryContext.mk false false false false daytime false).meetsArt5XI := by
  simp [HomeEntryContext.meetsArt5XI]

structure MeetingContext where
  peaceful : Bool
  unarmed : Bool
  publiclyAccessiblePlace : Bool
  frustratesPreviouslyCalledMeeting : Bool
  priorNotice : Bool
  deriving DecidableEq, Repr

/-- XVI: autorização estatal não é requisito; aviso prévio é uma condição.
    A forma juridicamente suficiente do aviso é certificada externamente. -/
def MeetingContext.meetsArt5XVI (ctx : MeetingContext) : Prop :=
  ctx.peaceful = true ∧ ctx.unarmed = true ∧ ctx.publiclyAccessiblePlace = true ∧
  ctx.frustratesPreviouslyCalledMeeting = false ∧ ctx.priorNotice = true

instance (ctx : MeetingContext) : Decidable ctx.meetsArt5XVI := by
  unfold MeetingContext.meetsArt5XVI
  infer_instance

theorem armed_meeting_not_covered_by_XVI (peaceful publicPlace conflict notice : Bool) :
    ¬ (MeetingContext.mk peaceful false publicPlace conflict notice).meetsArt5XVI := by
  simp [MeetingContext.meetsArt5XVI]

theorem competing_meeting_cannot_be_frustrated (peaceful unarmed publicPlace notice : Bool) :
    ¬ (MeetingContext.mk peaceful unarmed publicPlace true notice).meetsArt5XVI := by
  simp [MeetingContext.meetsArt5XVI]

inductive AssociationRestriction where
  | compulsoryDissolution
  | activitySuspension
  deriving DecidableEq, Repr

def associationRestrictionMeetsArt5XIX (action : AssociationRestriction)
    (judicialDecision finalJudgment : Bool) : Prop :=
  judicialDecision = true ∧
    match action with
    | .compulsoryDissolution => finalJudgment = true
    | .activitySuspension => True

instance (action : AssociationRestriction) (decision finalJudgment : Bool) :
    Decidable (associationRestrictionMeetsArt5XIX action decision finalJudgment) := by
  unfold associationRestrictionMeetsArt5XIX
  cases action <;> infer_instance

theorem dissolution_requires_final_judgment (judicial finalJudgment : Bool)
    (h : associationRestrictionMeetsArt5XIX .compulsoryDissolution judicial finalJudgment) :
    finalJudgment = true := h.2

theorem provisional_decision_cannot_dissolve (judicial : Bool) :
    ¬ associationRestrictionMeetsArt5XIX .compulsoryDissolution judicial false := by
  simp [associationRestrictionMeetsArt5XIX]

theorem nonjudicial_association_suspension_blocked (finalJudgment : Bool) :
    ¬ associationRestrictionMeetsArt5XIX .activitySuspension false finalJudgment := by
  simp [associationRestrictionMeetsArt5XIX]

/-- XXXIX: requisitos de anterioridade da definição legal e da cominação penal.
    Datas são ordinais de uma linha temporal externa comum; igualdade significa
    que a lei já vigorava no instante do fato, não só no mesmo dia civil. -/
def criminalLegalityMeetsArt5XXXIX (offenseTime definitionEffectiveTime penaltyEffectiveTime : Nat) : Prop :=
  definitionEffectiveTime ≤ offenseTime ∧ penaltyEffectiveTime ≤ offenseTime

instance (offense definition penalty : Nat) :
    Decidable (criminalLegalityMeetsArt5XXXIX offense definition penalty) := by
  unfold criminalLegalityMeetsArt5XXXIX
  infer_instance

theorem later_definition_cannot_create_crime (offense definition penalty : Nat)
    (later : offense < definition) : ¬ criminalLegalityMeetsArt5XXXIX offense definition penalty := by
  unfold criminalLegalityMeetsArt5XXXIX
  omega

theorem later_penalty_cannot_satisfy_prior_legality (offense definition penalty : Nat)
    (later : offense < penalty) : ¬ criminalLegalityMeetsArt5XXXIX offense definition penalty := by
  unfold criminalLegalityMeetsArt5XXXIX
  omega

/-- XL: o inciso admite retroatividade benéfica; este predicado não julga culpa. -/
def penalTemporalApplicationMeetsArt5XL (offenseTime lawEffectiveTime : Nat)
    (benefitsDefendant : Bool) : Prop :=
  lawEffectiveTime ≤ offenseTime ∨ benefitsDefendant = true

instance (offense law : Nat) (beneficial : Bool) :
    Decidable (penalTemporalApplicationMeetsArt5XL offense law beneficial) := by
  unfold penalTemporalApplicationMeetsArt5XL
  infer_instance

theorem harmful_retroactivity_blocked (offense law : Nat) (later : offense < law) :
    ¬ penalTemporalApplicationMeetsArt5XL offense law false := by
  unfold penalTemporalApplicationMeetsArt5XL
  simp only [Bool.false_eq_true, or_false]
  omega

theorem beneficial_retroactivity_admitted_by_XL (offense law : Nat) :
    penalTemporalApplicationMeetsArt5XL offense law true := by
  simp [penalTemporalApplicationMeetsArt5XL]

inductive PenaltyKind where
  | death
  | perpetual
  | forcedLabor
  | banishment
  | cruel
  | other
  deriving DecidableEq, Repr

/-- XLVII: a exceção de guerra é exclusiva da alínea a (pena de morte). -/
def penaltyKindMeetsArt5XLVII (kind : PenaltyKind) (warUnderArt84XIXCertified : Bool) : Prop :=
  match kind with
  | .death => warUnderArt84XIXCertified = true
  | .perpetual | .forcedLabor | .banishment | .cruel => False
  | .other => True

instance (kind : PenaltyKind) (war : Bool) : Decidable (penaltyKindMeetsArt5XLVII kind war) := by
  cases kind <;> unfold penaltyKindMeetsArt5XLVII <;> infer_instance

theorem death_penalty_requires_constitutional_war (war : Bool)
    (h : penaltyKindMeetsArt5XLVII .death war) : war = true := h

theorem war_does_not_allow_cruel_penalty (war : Bool) :
    ¬ penaltyKindMeetsArt5XLVII .cruel war := by
  simp [penaltyKindMeetsArt5XLVII]

theorem war_does_not_allow_perpetual_penalty (war : Bool) :
    ¬ penaltyKindMeetsArt5XLVII .perpetual war := by
  simp [penaltyKindMeetsArt5XLVII]

end Leis.Constitution
