import Leis

namespace Leis.Tests.LegalCertaintyCustody
open Constitution

def preservedRight : LegalCertaintyClaim := ⟨.acquiredRight, true, false⟩
def harmedJudgment : LegalCertaintyClaim := ⟨.resJudicata, true, true⟩
def mereExpectation : LegalCertaintyClaim := ⟨.acquiredRight, false, true⟩

example : newLawApplicationsMeetArt5XXXVI [preservedRight, ⟨.perfectedJuridicalAct, true, false⟩] := by decide
example : ¬ newLawApplicationsMeetArt5XXXVI [preservedRight, harmedJudgment] := by decide
-- Ausência de proteção estabelecida neste inciso não resolve a legalidade global.
example : mereExpectation.newLawApplicationMeetsArt5XXXVI := by decide
example : ¬ (LegalCertaintyClaim.mk .perfectedJuridicalAct true true).newLawApplicationMeetsArt5XXXVI := by decide

def first : SentenceCustodyPlacement := ⟨true, 0, 0, 0, 10⟩
def sameGroups : SentenceCustodyPlacement := ⟨true, 0, 0, 0, 10⟩
def otherNature : SentenceCustodyPlacement := ⟨true, 1, 0, 0, 11⟩
def otherAgeGroup : SentenceCustodyPlacement := ⟨true, 0, 1, 0, 12⟩
def otherSexGroup : SentenceCustodyPlacement := ⟨true, 0, 0, 1, 13⟩
def mixedRoster : List SentenceCustodyPlacement := [first, otherNature, otherAgeGroup, otherSexGroup]

example : sentenceCustodyPlacementsMeetArt5XLVIII mixedRoster := by decide
example : sentenceCustodyPlacementsMeetArt5XLVIII [first, sameGroups] := by decide
example : sentenceCustodyPlacementsMeetArt5XLVIII
    [first, { sameGroups with legallyQualifiedEstablishment := 11 }] := by decide
example : ¬ sentenceCustodyPlacementsMeetArt5XLVIII
    [first, { otherNature with legallyQualifiedEstablishment := 10 }] := by decide
example : ¬ sentenceCustodyPlacementsMeetArt5XLVIII
    [first, { otherAgeGroup with legallyQualifiedEstablishment := 10 }] := by decide
example : ¬ sentenceCustodyPlacementsMeetArt5XLVIII
    [first, { otherSexGroup with legallyQualifiedEstablishment := 10 }] := by decide
example : ¬ sentenceCustodyPlacementsMeetArt5XLVIII
    [first, { otherNature with classificationUnderConstitutionCertified := false }] := by decide
example : sentenceCustodyPlacementsMeetArt5XLVIII [first, otherAgeGroup] :=
  removing_penal_placements_preserves_separation _ mixedRoster (by decide) (by decide)
example : sentenceCustodyPlacementsMeetArt5XLVIII (otherSexGroup :: [first, otherAgeGroup]) :=
  (adding_penal_placement_requires_compatibility_with_existing_roster _ _).mpr (by decide)

end Leis.Tests.LegalCertaintyCustody
