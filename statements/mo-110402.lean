import Mathlib

/-!
# Vanishing criterion for the Ext group of a divisor quotient

MathOverflow 110402, the long exact sequence criterion in answer 110406.
https://mathoverflow.net/a/110406

For the short exact sequence with first two terms the negative twists of
the divisor and its reduction, cohomology of the positive twists is
expressed as Ext from the negative twists to the structure sheaf. The
criterion in this form applies to any short exact sequence of sheaves
of modules on a scheme.
-/

open AlgebraicGeometry CategoryTheory CategoryTheory.Abelian

universe u

namespace OMA.S_mo_110402

scoped instance (X : Scheme.{u}) : HasExt.{u + 1} X.Modules :=
  HasExt.standard X.Modules

theorem main :
    ∀ (X : Scheme.{u}) (S : ShortComplex X.Modules), S.ShortExact →
      let O : X.Modules := SheafOfModules.unit X.ringCatSheaf
      let pull (n : ℕ) := (Ext.mk₀ S.f).precomp O (zero_add n)
      Subsingleton (Ext S.X₃ O 2) ↔
        Function.Surjective (pull 1) ∧ Function.Injective (pull 2) := by
  sorry

end OMA.S_mo_110402
