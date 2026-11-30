import Mathlib

/-!
The real root span of a complex semisimple Lie algebra.
https://mathoverflow.net/questions/446100

Every root is an integral combination of the simple roots in any base.
The dual Killing form restricts to a positive definite real symmetric bilinear
form on the real span of all roots.
-/

namespace OMA.S_mo_446100

open LieAlgebra LieAlgebra.IsKilling Module

theorem main : ∀ (L : Type) [LieRing L] [LieAlgebra ℂ L] [FiniteDimensional ℂ L]
    [LieAlgebra.IsSemisimple ℂ L] (H : LieSubalgebra ℂ L) [H.IsCartanSubalgebra],
    let P := rootSystem H
    Nonempty P.Base ∧
    (∀ (b : P.Base) (i), P.root i ∈ Submodule.span ℤ (P.root '' (b.support : Set _))) ∧
    ∃ B : LinearMap.BilinForm ℝ (P.rootSpan ℝ), B.IsSymm ∧ B.toQuadraticMap.PosDef ∧
      ∀ x y : P.rootSpan ℝ,
        (B x y : ℂ) =
          (killingForm ℂ L).restrict H ((cartanEquivDual H).symm x)
            ((cartanEquivDual H).symm y) := by
  sorry

end OMA.S_mo_446100
