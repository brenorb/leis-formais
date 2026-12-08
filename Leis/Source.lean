import Std

namespace Leis

inductive ConstitutionalSection where
  | permanent
  | adct
  deriving DecidableEq, BEq, Repr

inductive SourceBlockKind where
  | article
  | scaffolding
  deriving DecidableEq, BEq, Repr

/-- Fatia literal do Markdown; seção + número identificam cada artigo.
    Linhas são inclusivas e referem-se a sources/constituicao.md. -/
structure SourceBlock where
  part : ConstitutionalSection
  kind : SourceBlockKind
  number : String
  startLine : Nat
  endLine : Nat
  text : String
  deriving Repr

end Leis
