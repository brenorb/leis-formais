import Leis.Constitution.FederativeOrganization

/-!
Art. 20: fundamentos de domínio e garantias correlatas. Os fatos de
classificação, domínio, localização e afetação são certificados juridicamente.
Falso significa que o fundamento apresentado não foi estabelecido, não prova
de domínio estadual, municipal ou privado. O modelo não é cadastro fundiário.
-/
namespace Leis.Constitution

structure VacantFederalLandFacts where
  vacantLandClassificationCertified : Bool
  indispensableForBorderDefenseCertified : Bool
  indispensableForMilitaryFortificationsOrConstructionsCertified : Bool
  indispensableForFederalCommunicationWaysCertified : Bool
  indispensableForEnvironmentalPreservationCertified : Bool
  definitionInLawCertified : Bool
  deriving DecidableEq, Repr

def VacantFederalLandFacts.establishesArt20II (facts : VacantFederalLandFacts) : Prop :=
  facts.vacantLandClassificationCertified = true ∧ facts.definitionInLawCertified = true ∧
  (facts.indispensableForBorderDefenseCertified = true ∨
    facts.indispensableForMilitaryFortificationsOrConstructionsCertified = true ∨
    facts.indispensableForFederalCommunicationWaysCertified = true ∨
    facts.indispensableForEnvironmentalPreservationCertified = true)

instance (facts : VacantFederalLandFacts) : Decidable facts.establishesArt20II := by
  unfold VacantFederalLandFacts.establishesArt20II; infer_instance

structure FederalWaterFacts where
  lakeRiverOrWaterCurrentClassificationCertified : Bool
  inUnionDomainLandCertified : Bool
  statesBathed : List Nat
  distinctStateIds : statesBathed.Nodup
  stateIdentitiesAndContactCertified : Bool
  internationalBoundaryCertified : Bool
  extendsIntoForeignTerritoryCertified : Bool
  comesFromForeignTerritoryCertified : Bool
  deriving DecidableEq, Repr

def FederalWaterFacts.establishesArt20III (facts : FederalWaterFacts) : Prop :=
  facts.lakeRiverOrWaterCurrentClassificationCertified = true ∧
  (facts.inUnionDomainLandCertified = true ∨
    (facts.stateIdentitiesAndContactCertified = true ∧ 2 ≤ facts.statesBathed.length) ∨
    facts.internationalBoundaryCertified = true ∨ facts.extendsIntoForeignTerritoryCertified = true ∨
    facts.comesFromForeignTerritoryCertified = true)

instance (facts : FederalWaterFacts) : Decidable facts.establishesArt20III := by
  unfold FederalWaterFacts.establishesArt20III; infer_instance

structure CoastalIslandParcelFacts where
  coastalIslandParcelClassificationCertified : Bool
  islandContainsMunicipalSeatCertified : Bool
  parcelPublicServiceAffectationPreservingUnionDomainCertified : Bool
  parcelInFederalEnvironmentalUnitCertified : Bool
  stateDomainExclusionUnderArt26IICertified : Bool
  deriving DecidableEq, Repr

/-- IV: avaliação de uma área determinada, não de toda a ilha pelo fato de
    nela existir uma pequena unidade federal. Outros fundamentos ficam separados. -/
def CoastalIslandParcelFacts.establishesCoastalIslandBasisUnderArt20IV
    (facts : CoastalIslandParcelFacts) : Prop :=
  facts.coastalIslandParcelClassificationCertified = true ∧
  facts.stateDomainExclusionUnderArt26IICertified = false ∧
  (facts.islandContainsMunicipalSeatCertified = false ∨
    facts.parcelPublicServiceAffectationPreservingUnionDomainCertified = true ∨
    facts.parcelInFederalEnvironmentalUnitCertified = true)

instance (facts : CoastalIslandParcelFacts) :
    Decidable facts.establishesCoastalIslandBasisUnderArt20IV := by
  unfold CoastalIslandParcelFacts.establishesCoastalIslandBasisUnderArt20IV; infer_instance

inductive UnionAssetBasis where
  | existingOrLawfullyAttributed (titleCertified : Bool)
  | vacantLand (facts : VacantFederalLandFacts)
  | inlandWater (facts : FederalWaterFacts)
  | associatedMarginalLandOrRiverBeach (connectionToQualifyingFederalWaterCertified : Bool)
  | internationalBorderRiverOrLakeIsland (classificationAndBorderLocationCertified : Bool)
  | maritimeBeach (classificationCertified : Bool)
  | coastalIslandParcel (facts : CoastalIslandParcelFacts)
  | oceanicIslandParcel (unionDomainScopeUnderArt20IVCertified : Bool)
  | continentalShelfOrEEZNaturalResources (classificationAndLocationCertified : Bool)
  | territorialSea (classificationCertified : Bool)
  | marineLandOrAccretion (classificationCertified : Bool)
  | hydraulicEnergyPotential (classificationCertified : Bool)
  | mineralResourceIncludingSubsoil (classificationCertified : Bool)
  | naturalUndergroundCavity (classificationCertified : Bool)
  | archaeologicalOrPrehistoricSite (classificationCertified : Bool)
  | traditionallyIndigenousOccupiedLand (classificationCertified : Bool)
  deriving DecidableEq, Repr

def UnionAssetBasis.establishedUnderArt20 : UnionAssetBasis → Prop
  | .vacantLand facts => facts.establishesArt20II
  | .inlandWater facts => facts.establishesArt20III
  | .coastalIslandParcel facts => facts.establishesCoastalIslandBasisUnderArt20IV
  | .existingOrLawfullyAttributed certified
  | .associatedMarginalLandOrRiverBeach certified
  | .internationalBorderRiverOrLakeIsland certified
  | .maritimeBeach certified | .oceanicIslandParcel certified
  | .continentalShelfOrEEZNaturalResources certified | .territorialSea certified
  | .marineLandOrAccretion certified | .hydraulicEnergyPotential certified
  | .mineralResourceIncludingSubsoil certified | .naturalUndergroundCavity certified
  | .archaeologicalOrPrehistoricSite certified | .traditionallyIndigenousOccupiedLand certified => certified = true

instance (basis : UnionAssetBasis) : Decidable basis.establishedUnderArt20 := by
  cases basis <;> unfold UnionAssetBasis.establishedUnderArt20 <;> infer_instance

/-- Vários fundamentos podem ser apresentados para o mesmo bem individualizado.
    Não se deduz a propriedade de um recurso da propriedade da superfície. -/
def unionAssetTitleEstablishedByAnyBasis (bases : List UnionAssetBasis) : Prop :=
  ∃ basis ∈ bases, basis.establishedUnderArt20

instance (bases : List UnionAssetBasis) : Decidable (unionAssetTitleEstablishedByAnyBasis bases) := by
  unfold unionAssetTitleEstablishedByAnyBasis; infer_instance

theorem established_union_asset_basis_survives_additional_alternative_bases
    (before after : List UnionAssetBasis)
    (included : ∀ basis ∈ before, basis ∈ after)
    (h : unionAssetTitleEstablishedByAnyBasis before) : unionAssetTitleEstablishedByAnyBasis after := by
  rcases h with ⟨basis, member, established⟩
  exact ⟨basis, included basis member, established⟩

theorem multi_state_water_basis_requires_two_distinct_recorded_states
    (facts : FederalWaterFacts)
    (noUnionLand : facts.inUnionDomainLandCertified = false)
    (noInternationalBoundary : facts.internationalBoundaryCertified = false)
    (notExtending : facts.extendsIntoForeignTerritoryCertified = false)
    (notOriginating : facts.comesFromForeignTerritoryCertified = false)
    (h : facts.establishesArt20III) : 2 ≤ facts.statesBathed.length := by
  have counted : facts.stateIdentitiesAndContactCertified = true ∧ 2 ≤ facts.statesBathed.length := by
    simpa [FederalWaterFacts.establishesArt20III, noUnionLand, noInternationalBoundary,
      notExtending, notOriginating] using h.2
  exact counted.2

theorem coastal_municipal_seat_parcel_needs_preserved_federal_area_basis
    (facts : CoastalIslandParcelFacts) (seat : facts.islandContainsMunicipalSeatCertified = true)
    (h : facts.establishesCoastalIslandBasisUnderArt20IV) :
    facts.parcelPublicServiceAffectationPreservingUnionDomainCertified = true ∨
    facts.parcelInFederalEnvironmentalUnitCertified = true := by
  simpa [seat] using h.2.2

theorem state_domain_exclusion_blocks_this_coastal_island_basis
    (facts : CoastalIslandParcelFacts) (excluded : facts.stateDomainExclusionUnderArt26IICertified = true) :
    ¬ facts.establishesCoastalIslandBasisUnderArt20IV := by
  intro h
  have := h.2.1
  simp_all

theorem municipal_seat_island_exception_does_not_remove_certified_marine_land_basis :
    unionAssetTitleEstablishedByAnyBasis
      [.coastalIslandParcel ⟨true, true, false, false, false⟩, .marineLandOrAccretion true] := by decide

inductive ResourceExploitationClass where
  | petroleum
  | naturalGas
  | waterForElectricityGeneration
  | otherMineralResource
  deriving DecidableEq, Repr

/-- § 1º: garantia sob a lei e com relação territorial pertinente certificada.
    Participação e compensação são alternativas, sem fixar base ou percentual. -/
def exploitationRevenueGuaranteeMeetsArt20Paragraph1 (_entity : FederativeEntityClass)
    (_resource : ResourceExploitationClass)
    (qualifiedTerritorialAndLegalScopeCertified participationAssured compensationAssured : Bool) : Prop :=
  qualifiedTerritorialAndLegalScopeCertified = true →
    participationAssured = true ∨ compensationAssured = true

instance (entity : FederativeEntityClass) (resource : ResourceExploitationClass)
    (scope participation compensation : Bool) :
    Decidable (exploitationRevenueGuaranteeMeetsArt20Paragraph1 entity resource scope participation compensation) := by
  unfold exploitationRevenueGuaranteeMeetsArt20Paragraph1; infer_instance

theorem qualified_resource_compensation_satisfies_alternative_without_participation
    (entity : FederativeEntityClass) (resource : ResourceExploitationClass) :
    exploitationRevenueGuaranteeMeetsArt20Paragraph1 entity resource true false true := by
  simp [exploitationRevenueGuaranteeMeetsArt20Paragraph1]

/-- § 2º: apenas teto constitucional de largura, em metros. Não é cálculo
    geodésico ou determinação da faixa efetivamente estabelecida pela lei. -/
def borderStripWidthWithinArt20Paragraph2Limit (widthMeters : Nat) : Prop := widthMeters ≤ 150000

instance (width : Nat) : Decidable (borderStripWidthWithinArt20Paragraph2Limit width) := by
  unfold borderStripWidthWithinArt20Paragraph2Limit; infer_instance

def borderStripRegimeMeetsArt20Paragraph2
    (fundamentalDefenseImportanceRecognized occupationAndUseRegulatedByLawCertified : Bool) : Prop :=
  fundamentalDefenseImportanceRecognized = true ∧ occupationAndUseRegulatedByLawCertified = true

instance (defense regulation : Bool) : Decidable (borderStripRegimeMeetsArt20Paragraph2 defense regulation) := by
  unfold borderStripRegimeMeetsArt20Paragraph2; infer_instance

theorem constitutional_border_width_does_not_supply_vacant_land_classification :
    borderStripWidthWithinArt20Paragraph2Limit 150000 ∧
    ¬ (UnionAssetBasis.vacantLand ⟨false, true, false, false, false, true⟩).establishedUnderArt20 := by decide

end Leis.Constitution
