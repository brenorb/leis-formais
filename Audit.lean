import Leis
import TestCases.Constitution
import Lean

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut checked := 0
  let mut theorems := 0
  for (name, info) in env.constants do
    if (`Leis).isPrefixOf name then
      if info matches .axiomInfo _ then
        throwError "Axioma local proibido: {name}"
      for axiomName in (← collectAxioms name) do
        unless allowed.contains axiomName do
          throwError "{name} depende de axioma proibido: {axiomName}"
      checked := checked + 1
      if info matches .thmInfo _ then
        theorems := theorems + 1
  if theorems == 0 then
    throwError "Nenhum teorema encontrado; verificar imports da auditoria"
  logInfo m!"Auditoria: {checked} declarações Leis, {theorems} teoremas; axiomas limitados a propext, Classical.choice e Quot.sound."

def main : IO Unit :=
  IO.println "Auditoria de axiomas concluída durante a compilação."
