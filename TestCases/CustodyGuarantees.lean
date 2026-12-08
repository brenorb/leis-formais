import Leis

namespace Leis.Tests.CustodyGuarantees
open Constitution

def order : ArrestGrounds := ⟨false, true, true, true, false, false⟩
example : order.meetsArt5LXI := by decide
example : ¬ ({ order with judicialOrderWritten := false } : ArrestGrounds).meetsArt5LXI := by decide
example : ¬ ({ order with judicialOrderReasoned := false } : ArrestGrounds).meetsArt5LXI := by decide
example : ¬ ({ order with judicialAuthorityCompetent := false } : ArrestGrounds).meetsArt5LXI := by decide
example : (ArrestGrounds.mk true false false false false false).meetsArt5LXI := by decide
example : (ArrestGrounds.mk false false false false true false).meetsArt5LXI := by decide
example : (ArrestGrounds.mk false false false false false true).meetsArt5LXI := by decide
example : ¬ (ArrestGrounds.mk false false false false false false).meetsArt5LXI := by decide

example : (ArrestCommunication.mk true true false).meetsArt5LXII := by decide
example : (ArrestCommunication.mk true false true).meetsArt5LXII := by decide
example : ¬ (ArrestCommunication.mk false true true).meetsArt5LXII := by decide
example : ¬ (ArrestCommunication.mk true false false).meetsArt5LXII := by decide
-- Um fundamento judicial válido não substitui as comunicações obrigatórias.
example : order.meetsArt5LXI ∧ ¬ (ArrestCommunication.mk false false false).meetsArt5LXII := by decide

def defense : PrisonerDefenseGuarantees := ⟨true, true, true, true, true, true⟩
example : defense.meetsArt5LXIIIAndLXIV := by decide
example : ¬ ({ defense with informedOfRightsIncludingSilence := false } : PrisonerDefenseGuarantees).meetsArt5LXIIIAndLXIV := by decide
example : ¬ ({ defense with familyAssistanceAssured := false } : PrisonerDefenseGuarantees).meetsArt5LXIIIAndLXIV := by decide
example : ¬ ({ defense with lawyerAssistanceAssured := false } : PrisonerDefenseGuarantees).meetsArt5LXIIIAndLXIV := by decide
example : ¬ ({ defense with arrestResponsiblePersonsIdentified := false } : PrisonerDefenseGuarantees).meetsArt5LXIIIAndLXIV := by decide
example : ¬ ({ defense with policeInterrogationResponsiblePersonsIdentified := false } : PrisonerDefenseGuarantees).meetsArt5LXIIIAndLXIV := by decide
example : (PrisonerDefenseGuarantees.mk true true true true false false).meetsArt5LXIIIAndLXIV := by decide

example : (PrisonerIntegrityGuarantees.mk true true false false).meetsArt5XLIXAndL := by decide
example : (PrisonerIntegrityGuarantees.mk true true true true).meetsArt5XLIXAndL := by decide
example : ¬ (PrisonerIntegrityGuarantees.mk true false false true).meetsArt5XLIXAndL := by decide
example : ¬ (PrisonerIntegrityGuarantees.mk false true false true).meetsArt5XLIXAndL := by decide
example : ¬ (PrisonerIntegrityGuarantees.mk true true true false).meetsArt5XLIXAndL := by decide

example : unlawfulCustodyResponseMeetsArt5LXV true true := by decide
example : ¬ unlawfulCustodyResponseMeetsArt5LXV true false := by decide
example : unlawfulCustodyResponseMeetsArt5LXV false false := by decide
example : provisionalFreedomTreatmentMeetsArt5LXVI true false false := by decide
example : ¬ provisionalFreedomTreatmentMeetsArt5LXVI true true false := by decide
example : ¬ provisionalFreedomTreatmentMeetsArt5LXVI true false true := by decide
example : provisionalFreedomTreatmentMeetsArt5LXVI false true true := by decide

example : civilDebtCustodyPassesArt5LXVIIAndSV25 (.maintenanceDefault true true) := by decide
example : ¬ civilDebtCustodyPassesArt5LXVIIAndSV25 (.maintenanceDefault false true) := by decide
example : ¬ civilDebtCustodyPassesArt5LXVIIAndSV25 (.maintenanceDefault true false) := by decide
example : civilDebtCustodyWithinLiteralArt5LXVIIExceptions .unfaithfulDeposit := by decide
example : ¬ civilDebtCustodyPassesArt5LXVIIAndSV25 .unfaithfulDeposit := by decide
example : ¬ civilDebtCustodyPassesArt5LXVIIAndSV25 .otherDebt := by decide
example : stateCompensationGroundUnderArt5LXXV true false := by decide
example : stateCompensationGroundUnderArt5LXXV false true := by decide
example : ¬ stateCompensationGroundUnderArt5LXXV false false := by decide

end Leis.Tests.CustodyGuarantees
