import Mathlib

/-!
# Antipode of a unitary corepresentation
https://mathoverflow.net/questions/149348

The coefficient equation for a finite-dimensional unitary corepresentation
forces its entrywise antipode to be its conjugate transpose. The algebraic
statement applies to the coefficient Hopf algebra without a dimension bound
on the Hopf algebra itself.
-/

open scoped TensorProduct BigOperators

namespace OMA.S_mo_149348

theorem main :
    ∀ (A : Type*) [Semiring A] [StarRing A] [HopfAlgebra ℂ A]
      (ι : Type*) [Fintype ι] [DecidableEq ι] (U : Matrix ι ι A),
      U ∈ unitary (Matrix ι ι A) →
      (∀ i j, Coalgebra.comul (R := ℂ) (U i j) = ∑ k, U i k ⊗ₜ[ℂ] U k j) →
      ∀ i j, HopfAlgebra.antipode ℂ (U i j) = star (U j i) := by
  sorry

end OMA.S_mo_149348
