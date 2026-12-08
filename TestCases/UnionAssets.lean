import Leis

namespace Leis.Tests.UnionAssets
open Constitution

def twoStateRiver : FederalWaterFacts :=
  ⟨true, false, [1, 2], by decide, true, false, false, false⟩
def oneStateRiver : FederalWaterFacts :=
  ⟨true, false, [1], by decide, true, false, false, false⟩

example : twoStateRiver.establishesArt20III := by decide
example : ¬ oneStateRiver.establishesArt20III := by decide
example : ({ oneStateRiver with internationalBoundaryCertified := true } : FederalWaterFacts).establishesArt20III := by decide
example : ({ oneStateRiver with comesFromForeignTerritoryCertified := true } : FederalWaterFacts).establishesArt20III := by decide
example : ({ oneStateRiver with inUnionDomainLandCertified := true } : FederalWaterFacts).establishesArt20III := by decide
example : ¬ ({ twoStateRiver with stateIdentitiesAndContactCertified := false } : FederalWaterFacts).establishesArt20III := by decide
-- Repetir um identificador não fornece dois Estados distintos.
example : ¬ ([1, 1] : List Nat).Nodup := by decide

def seatParcel : CoastalIslandParcelFacts := ⟨true, true, false, false, false⟩
example : ¬ seatParcel.establishesCoastalIslandBasisUnderArt20IV := by decide
example : ({ seatParcel with parcelPublicServiceAffectationPreservingUnionDomainCertified := true } :
    CoastalIslandParcelFacts).establishesCoastalIslandBasisUnderArt20IV := by decide
example : ({ seatParcel with parcelInFederalEnvironmentalUnitCertified := true } :
    CoastalIslandParcelFacts).establishesCoastalIslandBasisUnderArt20IV := by decide
example : ¬ (CoastalIslandParcelFacts.mk true false false false true).establishesCoastalIslandBasisUnderArt20IV := by decide
example : unionAssetTitleEstablishedByAnyBasis [.coastalIslandParcel seatParcel, .marineLandOrAccretion true] := by decide
example : ¬ unionAssetTitleEstablishedByAnyBasis [.coastalIslandParcel seatParcel, .existingOrLawfullyAttributed false] := by decide

example : (UnionAssetBasis.vacantLand ⟨true, true, false, false, false, true⟩).establishedUnderArt20 := by decide
example : ¬ (UnionAssetBasis.vacantLand ⟨false, true, false, false, false, true⟩).establishedUnderArt20 := by decide
example : ¬ (UnionAssetBasis.vacantLand ⟨true, true, false, false, false, false⟩).establishedUnderArt20 := by decide
example : (UnionAssetBasis.mineralResourceIncludingSubsoil true).establishedUnderArt20 ∧
    ¬ (UnionAssetBasis.existingOrLawfullyAttributed false).establishedUnderArt20 := by decide
example : unionAssetTitleEstablishedByAnyBasis [.maritimeBeach true] := by decide
example : unionAssetTitleEstablishedByAnyBasis [.traditionallyIndigenousOccupiedLand true] := by decide

example : exploitationRevenueGuaranteeMeetsArt20Paragraph1 .municipality .petroleum true false true := by decide
example : exploitationRevenueGuaranteeMeetsArt20Paragraph1 .union .naturalGas true true false := by decide
example : ¬ exploitationRevenueGuaranteeMeetsArt20Paragraph1 .state .waterForElectricityGeneration true false false := by decide
example : borderStripWidthWithinArt20Paragraph2Limit 150000 := by decide
example : ¬ borderStripWidthWithinArt20Paragraph2Limit 150001 := by decide
example : borderStripRegimeMeetsArt20Paragraph2 true true := by decide
example : ¬ borderStripRegimeMeetsArt20Paragraph2 true false := by decide

end Leis.Tests.UnionAssets
