import Std

/-!
CF arts. 1º–4º: vocabulário e condições abstratas de compromissos normativos.
As avaliações de dignidade, justiça, harmonia e respeito a princípios são
entradas certificadas. Compromisso programático não é prova de resultado
social alcançado ou de cumprimento integral de deveres estatais.
-/

namespace Leis.Constitution

inductive RepublicanFoundation where
  | sovereignty
  | citizenship
  | humanDignity
  | socialValuesOfLaborAndFreeEnterprise
  | politicalPluralism
  deriving DecidableEq, Repr

def republicanFoundations : List RepublicanFoundation :=
  [.sovereignty, .citizenship, .humanDignity, .socialValuesOfLaborAndFreeEnterprise, .politicalPluralism]

theorem republican_foundations_complete (foundation : RepublicanFoundation) :
    foundation ∈ republicanFoundations := by
  cases foundation <;> simp [republicanFoundations]

def foundationCommitmentsMeetArt1 (recognized : RepublicanFoundation → Bool) : Prop :=
  ∀ foundation ∈ republicanFoundations, recognized foundation = true

instance (recognized : RepublicanFoundation → Bool) :
    Decidable (foundationCommitmentsMeetArt1 recognized) := by
  unfold foundationCommitmentsMeetArt1
  infer_instance

theorem every_art1_foundation_required (recognized : RepublicanFoundation → Bool)
    (h : foundationCommitmentsMeetArt1 recognized) (foundation : RepublicanFoundation) :
    recognized foundation = true := h foundation (republican_foundations_complete foundation)

theorem denial_of_dignity_blocks_art1_commitments (recognized : RepublicanFoundation → Bool)
    (denied : recognized .humanDignity = false) : ¬ foundationCommitmentsMeetArt1 recognized := by
  intro commitments
  have dignity := every_art1_foundation_required recognized commitments .humanDignity
  simp [denied] at dignity

inductive PopularPowerRoute where
  | electedRepresentation
  | directExercise
  deriving DecidableEq, Repr

/-- Art. 1º, parágrafo único: rotas de exercício do poder popular. Não exige
    eleição direta para todo cargo ou função pública de outros dispositivos. -/
def popularPowerRouteMeetsArt1 (route : PopularPowerRoute)
    (electionCertified constitutionalTermsMet : Bool) : Prop :=
  constitutionalTermsMet = true ∧
    match route with
    | .electedRepresentation => electionCertified = true
    | .directExercise => True

instance (route : PopularPowerRoute) (elected terms : Bool) :
    Decidable (popularPowerRouteMeetsArt1 route elected terms) := by
  unfold popularPowerRouteMeetsArt1
  cases route <;> infer_instance

theorem popular_representation_requires_election (terms : Bool) :
    ¬ popularPowerRouteMeetsArt1 .electedRepresentation false terms := by
  simp [popularPowerRouteMeetsArt1]

inductive UnionPower where
  | legislative
  | executive
  | judiciary
  deriving DecidableEq, Repr

def unionPowers : List UnionPower := [.legislative, .executive, .judiciary]

theorem union_powers_complete (power : UnionPower) : power ∈ unionPowers := by
  cases power <;> simp [unionPowers]

structure PowerArrangement where
  /-- `first second`: o primeiro estaria subordinado hierarquicamente ao segundo. -/
  hierarchicalSubordination : UnionPower → UnionPower → Bool
  constitutionallyAuthorizedControl : UnionPower → UnionPower → Bool
  harmonyCertified : Bool

/-- Recorte do art. 2º: independência como ausência de subordinação hierárquica
    entre Poderes distintos; controles constitucionais não são essa relação. -/
def PowerArrangement.meetsModeledArt2 (arrangement : PowerArrangement) : Prop :=
  arrangement.harmonyCertified = true ∧
  ∀ first ∈ unionPowers, ∀ second ∈ unionPowers,
    first ≠ second → arrangement.hierarchicalSubordination first second = false

instance (arrangement : PowerArrangement) : Decidable arrangement.meetsModeledArt2 := by
  unfold PowerArrangement.meetsModeledArt2
  infer_instance

theorem executive_cannot_hierarchically_subordinate_judiciary (arrangement : PowerArrangement)
    (h : arrangement.meetsModeledArt2) :
    arrangement.hierarchicalSubordination .judiciary .executive = false :=
  h.2 _ (union_powers_complete _) _ (union_powers_complete _) (by decide)

theorem modeled_independence_compatible_with_authorized_control :
    ∃ arrangement : PowerArrangement, arrangement.meetsModeledArt2 ∧
      arrangement.constitutionallyAuthorizedControl .legislative .executive = true := by
  exact ⟨⟨fun _ _ => false, fun first second => first == .legislative && second == .executive, true⟩,
    by decide, by decide⟩

inductive FundamentalObjective where
  | freeJustSolidarySociety
  | nationalDevelopment
  | eradicatePovertyMarginalizationAndReduceInequalities
  | commonGoodWithoutDiscrimination
  deriving DecidableEq, Repr

def fundamentalObjectives : List FundamentalObjective :=
  [.freeJustSolidarySociety, .nationalDevelopment,
   .eradicatePovertyMarginalizationAndReduceInequalities, .commonGoodWithoutDiscrimination]

theorem fundamental_objectives_complete (objective : FundamentalObjective) :
    objective ∈ fundamentalObjectives := by
  cases objective <;> simp [fundamentalObjectives]

structure ObjectiveProfile where
  pursues : FundamentalObjective → Bool
  achieved : FundamentalObjective → Bool

def ObjectiveProfile.hasArt3ProgrammaticCommitments (profile : ObjectiveProfile) : Prop :=
  ∀ objective ∈ fundamentalObjectives, profile.pursues objective = true

instance (profile : ObjectiveProfile) : Decidable profile.hasArt3ProgrammaticCommitments := by
  unfold ObjectiveProfile.hasArt3ProgrammaticCommitments
  infer_instance

theorem art3_requires_pursuit_of_each_objective (profile : ObjectiveProfile)
    (h : profile.hasArt3ProgrammaticCommitments) (objective : FundamentalObjective) :
    profile.pursues objective = true := h objective (fundamental_objectives_complete objective)

/-- Contraexemplo à confusão entre o registro de compromisso e o resultado. -/
theorem programmatic_commitment_does_not_assert_achievement :
    ∃ profile : ObjectiveProfile, profile.hasArt3ProgrammaticCommitments ∧
      profile.achieved .nationalDevelopment = false := by
  exact ⟨⟨fun _ => true, fun _ => false⟩, by decide, rfl⟩

inductive InternationalPrinciple where
  | nationalIndependence
  | prevalenceOfHumanRights
  | selfDetermination
  | nonIntervention
  | equalityOfStates
  | defenseOfPeace
  | peacefulConflictResolution
  | rejectionOfTerrorismAndRacism
  | cooperationForHumanProgress
  | politicalAsylum
  deriving DecidableEq, Repr

def internationalPrinciples : List InternationalPrinciple :=
  [.nationalIndependence, .prevalenceOfHumanRights, .selfDetermination, .nonIntervention,
   .equalityOfStates, .defenseOfPeace, .peacefulConflictResolution,
   .rejectionOfTerrorismAndRacism, .cooperationForHumanProgress, .politicalAsylum]

theorem international_principles_complete (principle : InternationalPrinciple) :
    principle ∈ internationalPrinciples := by
  cases principle <;> simp [internationalPrinciples]

def foreignPolicyCommitmentsMeetArt4 (respects : InternationalPrinciple → Bool) : Prop :=
  ∀ principle ∈ internationalPrinciples, respects principle = true

instance (respects : InternationalPrinciple → Bool) :
    Decidable (foreignPolicyCommitmentsMeetArt4 respects) := by
  unfold foreignPolicyCommitmentsMeetArt4
  infer_instance

theorem art4_requires_human_rights_commitment (respects : InternationalPrinciple → Bool)
    (h : foreignPolicyCommitmentsMeetArt4 respects) : respects .prevalenceOfHumanRights = true :=
  h _ (international_principles_complete _)

structure LatinAmericanIntegrationCommitment where
  seeksEconomic : Bool
  seeksPolitical : Bool
  seeksSocial : Bool
  seeksCultural : Bool
  aimsCommunityOfNations : Bool
  deriving DecidableEq, Repr

def LatinAmericanIntegrationCommitment.meetsArt4SoleParagraph
    (commitment : LatinAmericanIntegrationCommitment) : Prop :=
  commitment.seeksEconomic = true ∧ commitment.seeksPolitical = true ∧
  commitment.seeksSocial = true ∧ commitment.seeksCultural = true ∧
  commitment.aimsCommunityOfNations = true

instance (commitment : LatinAmericanIntegrationCommitment) :
    Decidable commitment.meetsArt4SoleParagraph := by
  unfold LatinAmericanIntegrationCommitment.meetsArt4SoleParagraph
  infer_instance

theorem economic_integration_alone_is_insufficient (political social community : Bool) :
    ¬ (LatinAmericanIntegrationCommitment.mk true political social false community).meetsArt4SoleParagraph := by
  simp [LatinAmericanIntegrationCommitment.meetsArt4SoleParagraph]

end Leis.Constitution
