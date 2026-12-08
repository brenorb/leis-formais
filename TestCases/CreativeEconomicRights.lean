import Leis

namespace Leis.Tests.CreativeEconomicRights
open Constitution

def authorRights : AuthorEconomicRightsGuarantees := ⟨true, true, true, true⟩
example : authorRights.meetsArt5XXVII := by decide
example : ¬ ({ authorRights with exclusiveUtilizationRightAssured := false } : AuthorEconomicRightsGuarantees).meetsArt5XXVII := by decide
example : ¬ ({ authorRights with exclusivePublicationRightAssured := false } : AuthorEconomicRightsGuarantees).meetsArt5XXVII := by decide
example : ¬ ({ authorRights with exclusiveReproductionRightAssured := false } : AuthorEconomicRightsGuarantees).meetsArt5XXVII := by decide
example : ¬ ({ authorRights with transmissibilityToHeirsWithinStatutoryTermAssured := false } : AuthorEconomicRightsGuarantees).meetsArt5XXVII := by decide

-- Índices abstratos, sem fixar prazo de setenta anos ou qualquer outro legal.
def window : HeirEconomicRightsWindow := ⟨true, true, 10, 100, by decide⟩
example : ¬ window.protectionEstablishedAt 9 := by decide
example : window.protectionEstablishedAt 10 := by decide
example : window.protectionEstablishedAt 99 := by decide
example : ¬ window.protectionEstablishedAt 100 := by decide
example : ¬ window.protectionEstablishedAt 101 := by decide
example : ¬ ({ window with successionToClaimedEconomicRightsEstablishedCertified := false } : HeirEconomicRightsWindow).protectionEstablishedAt 50 := by decide
example : ¬ ({ window with applicableStatutoryTermCertified := false } : HeirEconomicRightsWindow).protectionEstablishedAt 50 := by decide

example : (CreativeParticipationProtection.mk true true true).meetsArt5XXVIIIa .sports := by decide
example : (CreativeParticipationProtection.mk true true true).meetsArt5XXVIIIa .other := by decide
example : ¬ (CreativeParticipationProtection.mk false true true).meetsArt5XXVIIIa .sports := by decide
example : ¬ (CreativeParticipationProtection.mk true false true).meetsArt5XXVIIIa .sports := by decide
example : ¬ (CreativeParticipationProtection.mk true true false).meetsArt5XXVIIIa .sports := by decide
example : economicExploitationOversightMeetsArt5XXVIIIb .creator true true := by decide
example : economicExploitationOversightMeetsArt5XXVIIIb .interpreter true true := by decide
example : economicExploitationOversightMeetsArt5XXVIIIb .respectiveUnionRepresentation true true := by decide
example : economicExploitationOversightMeetsArt5XXVIIIb .respectiveAssociationRepresentation true true := by decide
example : ¬ economicExploitationOversightMeetsArt5XXVIIIb .creator true false := by decide
example : ¬ economicExploitationOversightMeetsArt5XXVIIIb .interpreter true false := by decide
example : ¬ economicExploitationOversightMeetsArt5XXVIIIb .respectiveUnionRepresentation true false := by decide
example : ¬ economicExploitationOversightMeetsArt5XXVIIIb .respectiveAssociationRepresentation true false := by decide

def industrialPolicy : IndustrialPropertyPolicy := ⟨true, true, true, true, true, true, true, true⟩
example : industrialPolicy.meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with inventorsTemporaryPrivilegeAssuredUnderLawCertified := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with industrialCreationsProtectionAssured := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with trademarkOwnershipProtectionAssured := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with companyNamesProtectionAssured := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with otherDistinctiveSignsProtectionAssured := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with socialInterestConsideredCertified := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with technologicalDevelopmentPursuedCertified := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide
example : ¬ ({ industrialPolicy with economicDevelopmentPursuedCertified := false } : IndustrialPropertyPolicy).meetsArt5XXIX := by decide

example : (IndustrialInventionPrivilege.mk true true 10 (some 100)).meetsSpecifiedArt5XXIXTemporaryRequirement := by decide
example : ¬ (IndustrialInventionPrivilege.mk true true 10 none).meetsSpecifiedArt5XXIXTemporaryRequirement := by decide
example : ¬ (IndustrialInventionPrivilege.mk true true 10 (some 10)).meetsSpecifiedArt5XXIXTemporaryRequirement := by decide
example : ¬ (IndustrialInventionPrivilege.mk true true 10 (some 9)).meetsSpecifiedArt5XXIXTemporaryRequirement := by decide
example : ¬ (IndustrialInventionPrivilege.mk false true 10 (some 100)).meetsSpecifiedArt5XXIXTemporaryRequirement := by decide
example : ¬ (IndustrialInventionPrivilege.mk true false 10 (some 100)).meetsSpecifiedArt5XXIXTemporaryRequirement := by decide
example : consumerDefensePromotionMeetsArt5XXXII true true := by decide
example : ¬ consumerDefensePromotionMeetsArt5XXXII false true := by decide
example : ¬ consumerDefensePromotionMeetsArt5XXXII true false := by decide

end Leis.Tests.CreativeEconomicRights
