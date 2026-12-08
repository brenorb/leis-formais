import Leis

namespace Leis.Tests.PublicPayCeiling
open Constitution

def transition : QualifiedIndemnityCeilingRegime := ⟨.ec135Article3Transition, true⟩
def nationalLaw : QualifiedIndemnityCeilingRegime := ⟨.nationalOrdinaryLawRegime, true⟩
def salary : PublicPayCeilingComponent := ⟨1, 90, false, false, false, false, false, true⟩
def personal : PublicPayCeilingComponent := ⟨2, 20, true, false, false, false, false, true⟩
def indemnity : PublicPayCeilingComponent := ⟨3, 20, false, true, true, false, false, true⟩
def ceiling : PublicCeilingSelection := ⟨.nationalSTF, 100, 100, 100, true, false, false⟩
def ledger : PublicPayCeilingLedger := ⟨ceiling, transition, true, [salary, indemnity]⟩

example : indemnity.indemnityExclusionEstablished transition := by decide
example : ¬ indemnity.indemnityExclusionEstablished nationalLaw := by decide
example : ({ indemnity with
    expressCoverageByCongressApprovedOrdinaryLawCertified := true
    nationalLawAppliesToAllPowersAndAutonomousBodiesCertified := true }).indemnityExclusionEstablished nationalLaw := by decide
example : ¬ ({ indemnity with expressCoverageByCongressApprovedOrdinaryLawCertified := true }).indemnityExclusionEstablished nationalLaw := by decide
example : ¬ ({ indemnity with provisionInApplicableLegislationCertified := false }).indemnityExclusionEstablished transition := by decide
example : ¬ ({ indemnity with applicableJudicialAndOtherExclusionConditionsMetCertified := false }).indemnityExclusionEstablished transition := by decide
example : ¬ personal.indemnityExclusionEstablished transition := by decide
example : personal.countedAmount transition = 20 := by decide
example : publicPayCeilingBase [salary, indemnity] transition = 90 := by decide
example : publicPayCeilingBase [salary, indemnity] nationalLaw = 110 := by decide
example : ledger.meetsModeledCeiling := by decide
example : ¬ ({ ledger with indemnityRegime := nationalLaw }).meetsModeledCeiling := by decide
example : ¬ ({ ledger with components := [salary, personal] }).meetsModeledCeiling := by decide
example : ¬ ({ ledger with components := [indemnity, indemnity] }).meetsModeledCeiling := by decide
example : ¬ ({ ledger with completePaymentsAndSingleIncidenceUnitLegallyQualifiedCertified := false }).meetsModeledCeiling := by decide
example : ¬ ({ ledger with indemnityRegime := ⟨.ec135Article3Transition, false⟩ }).meetsModeledCeiling := by decide

def tjCeiling : PublicCeilingSelection := ⟨.qualifiedTJSubsidyWithin9025Percent, 9025, 10000, 9025, true, false, false⟩
example : tjCeiling.meetsArt37XIAndParagraph12Recut := by decide
example : ¬ ({ tjCeiling with selectedCeiling := 9026, applicableReferenceAuthoritySubsidy := 9026 }).meetsArt37XIAndParagraph12Recut := by decide
example : ({ tjCeiling with
    route := .qualifiedStateDFUnifiedParagraph12
    stateConstitutionOrDFOrganicLawAmendmentEstablishedCertified := true }).meetsArt37XIAndParagraph12Recut := by decide
example : ¬ ({ tjCeiling with route := .qualifiedStateDFUnifiedParagraph12 }).meetsArt37XIAndParagraph12Recut := by decide
example : ¬ ({ tjCeiling with
    route := .qualifiedStateDFUnifiedParagraph12
    stateConstitutionOrDFOrganicLawAmendmentEstablishedCertified := true
    recipientIsStateOrDistrictDeputyOrCouncilorCertified := true }).meetsArt37XIAndParagraph12Recut := by decide
example : ({ ceiling with
    route := .qualifiedMunicipalMayor
    selectedCeiling := 80
    applicableReferenceAuthoritySubsidy := 80 }).meetsArt37XIAndParagraph12Recut := by decide
example : ¬ ({ ceiling with
    route := .qualifiedMunicipalMayor
    selectedCeiling := 101
    applicableReferenceAuthoritySubsidy := 101 }).meetsArt37XIAndParagraph12Recut := by decide
example : ¬ ({ ceiling with recipientRouteAndPrecedentsLegallyQualifiedCertified := false }).meetsArt37XIAndParagraph12Recut := by decide

example : stateCompanyCeilingAppliesUnderArt37Paragraph9 true true false false := by decide
example : stateCompanyCeilingAppliesUnderArt37Paragraph9 true false true false := by decide
example : ¬ stateCompanyCeilingAppliesUnderArt37Paragraph9 true false false true := by decide
example : ¬ stateCompanyCeilingAppliesUnderArt37Paragraph9 false true true true := by decide

end Leis.Tests.PublicPayCeiling
