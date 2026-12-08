import Leis

namespace Leis.Tests.ConcurrentCompetence
open Constitution

example : commonMaterialCompetenceUnderArt23 .union .healthAssistanceAndDisabilityProtection ∧
    commonMaterialCompetenceUnderArt23 .municipality .healthAssistanceAndDisabilityProtection := by decide
example : (CommonCompetenceCooperationFramework.mk true true true).meetsArt23SoleParagraph := by decide
example : ¬ (CommonCompetenceCooperationFramework.mk true true false).meetsArt23SoleParagraph := by decide
example : regionalConcurrentLegislativeBasisUnderArt24 .socialInsuranceAndHealthProtection .state true
    (.fullForPeculiarities true true) := by decide
example : ¬ regionalConcurrentLegislativeBasisUnderArt24 .socialInsuranceAndHealthProtection .state true
    (.fullForPeculiarities false true) := by decide
example : regionalConcurrentLegislativeBasisUnderArt24 .productionAndConsumption .federalDistrict true
    (.supplementary true) := by decide
example : ¬ regionalConcurrentLegislativeBasisUnderArt24 .productionAndConsumption .municipality true
    (.fullForPeculiarities true true) := by decide
example : federalGeneralLegislativeBasisUnderArt24 .budget .union true true := by decide
example : ¬ federalGeneralLegislativeBasisUnderArt24 .budget .union true false := by decide

def conflicting : ConcurrentStateProvision := ⟨"part-A", true, true⟩
def compatible : ConcurrentStateProvision := ⟨"part-B", true, false⟩
def ctx : ConcurrentLawSupervenienceCase :=
  ⟨"state-law-v1", 10, 20, by decide, true, true, true,
    [conflicting, compatible], by decide⟩

example : concurrentProvisionEffectAt ctx 9 conflicting = .notYetEffective := by decide
example : concurrentProvisionEffectAt ctx 10 conflicting = .effective := by decide
example : concurrentProvisionEffectAt ctx 19 conflicting = .effective := by decide
example : concurrentProvisionEffectAt ctx 20 conflicting = .efficacySuspendedByFederalGeneralNorm := by decide
example : concurrentProvisionEffectAt ctx 21 conflicting = .efficacySuspendedByFederalGeneralNorm := by decide
example : concurrentProvisionEffectAt ctx 20 compatible = .effective := by decide
example : (ctx.evaluateAt 20).provisionEffects =
    [("part-A", .efficacySuspendedByFederalGeneralNorm), ("part-B", .effective)] := by decide
example : (ctx.evaluateAt 20).originalStateLawText = "state-law-v1" ∧
    (ctx.evaluateAt 20).formalExistenceCertified = true := by decide
example : concurrentProvisionEffectAt
    { ctx with originallyValidFullRegionalEnactmentCertified := false } 20 conflicting = .requiresOtherAssessment := by decide
example : concurrentProvisionEffectAt
    { ctx with federalGeneralNormAndConflictAssessmentQualifiedCertified := false } 20 conflicting = .requiresOtherAssessment := by decide

end Leis.Tests.ConcurrentCompetence
