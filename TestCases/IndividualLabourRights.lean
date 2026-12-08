import Leis

namespace Leis.Tests.IndividualLabourRights

open Constitution

example : ¬ salaryReductionMeetsArt7VI 100 99 false := by decide
example : salaryReductionMeetsArt7VI 100 99 true := by decide
example : salaryReductionMeetsArt7VI 100 100 false := by decide
example : ¬ variablePayMeetsArt7VII 1500 1499 := by decide
example : variablePayMeetsArt7VII 1500 1500 := by decide
example : ¬ nightPayMeetsArt7IX 100 100 := by decide
example : nightPayMeetsArt7IX 100 101 := by decide
example : normalDailyWorkMeetsArt7XIII 480 false := by decide
example : ¬ normalDailyWorkMeetsArt7XIII 481 false := by decide
example : rotatingShiftMeetsArt7XIV true false 360 := by decide
example : ¬ rotatingShiftMeetsArt7XIV true false 361 := by decide
example : rotatingShiftMeetsArt7XIV true true 361 := by decide
example : overtimePayMeetsArt7XVI 100 150 := by decide
example : ¬ overtimePayMeetsArt7XVI 100 149 := by decide
example : ¬ overtimePayMeetsArt7XVI 101 151 := by decide
example : overtimePayMeetsArt7XVI 101 152 := by decide
example : vacationPayMeetsArt7XVII 300 400 := by decide
example : ¬ vacationPayMeetsArt7XVII 300 399 := by decide
example : ¬ maternityLeaveMeetsArt7XVIII 119 true true := by decide
example : maternityLeaveMeetsArt7XVIII 120 true true := by decide
example : ¬ maternityLeaveMeetsArt7XVIII 120 true false := by decide
example : ¬ priorNoticeMeetsArt7XXI 29 true := by decide
example : priorNoticeMeetsArt7XXI 30 true := by decide
example : ¬ priorNoticeMeetsArt7XXI 30 false := by decide
example : childAssistanceAgeMeetsArt7XXV 5 true := by decide
example : ¬ childAssistanceAgeMeetsArt7XXV 6 true := by decide
example : ¬ accidentProtectionMeetsArt7XXVIII true true false := by decide
example : accidentProtectionMeetsArt7XXVIII true true true := by decide
example : ¬ minorWorkMeetsArt7XXXIII ⟨13, true, false, false, false⟩ := by decide
example : minorWorkMeetsArt7XXXIII ⟨14, true, false, false, false⟩ := by decide
example : ¬ minorWorkMeetsArt7XXXIII ⟨15, false, false, false, false⟩ := by decide
example : minorWorkMeetsArt7XXXIII ⟨16, false, false, false, false⟩ := by decide
example : ¬ minorWorkMeetsArt7XXXIII ⟨17, true, true, false, false⟩ := by decide
example : ¬ minorWorkMeetsArt7XXXIII ⟨17, true, false, true, false⟩ := by decide
example : minorWorkMeetsArt7XXXIII ⟨18, false, true, true, true⟩ := by decide
example : domesticClauseExpresslyCoveredUnderArt7Paragraph1 16 false := by decide
example : ¬ domesticClauseExpresslyCoveredUnderArt7Paragraph1 9 false := by decide
example : domesticClauseExpresslyCoveredUnderArt7Paragraph1 9 true := by decide

end Leis.Tests.IndividualLabourRights
