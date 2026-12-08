import Leis
import TestCases.Constitution

open Leis.Constitution

-- Exemplos aritméticos parametrizados; os totais não são constantes legais.
example : absoluteMajority 513 257 := by decide
example : ¬ absoluteMajority 513 256 := by decide
example : threeFifths 513 308 := by decide
example : ¬ threeFifths 513 307 := by decide
example : threeFifths 81 49 := by decide
example : ¬ threeFifths 81 48 := by decide

#print axioms threeFifths_implies_absoluteMajority

def main : IO Unit :=
  IO.println "Exemplos e teoremas constitucionais verificados pelo kernel Lean."
