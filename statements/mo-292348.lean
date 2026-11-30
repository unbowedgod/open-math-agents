import Mathlib

/-!
# Entrywise geometric interpolation of nonnegative operators on ℓ²

https://mathoverflow.net/questions/292348

For bounded operators with nonnegative matrix entries in the standard basis,
the entrywise weighted geometric mean defines a bounded operator on the
whole complex ℓ² space. Its operator norm is bounded by the corresponding
weighted geometric mean of the two operator norms.
-/

namespace OMA.S_mo_292348

noncomputable abbrev L2 := lp (fun _ : ℕ => ℂ) 2

noncomputable def entry (A : L2 →L[ℂ] L2) (i j : ℕ) : ℂ :=
  A (lp.single 2 j 1) i

theorem main :
    ∀ (A B : L2 →L[ℂ] L2) (a b : ℕ → ℕ → ℝ),
      (∀ i j, 0 ≤ a i j) → (∀ i j, 0 ≤ b i j) →
      (∀ i j, entry A i j = (a i j : ℂ)) →
      (∀ i j, entry B i j = (b i j : ℂ)) →
      ∀ (t : ℝ), 0 ≤ t → t ≤ 1 →
        ∃ C : L2 →L[ℂ] L2,
          (∀ i j, entry C i j = (a i j ^ t * b i j ^ (1 - t) : ℝ)) ∧
          ‖C‖ ≤ ‖A‖ ^ t * ‖B‖ ^ (1 - t) := by
  sorry

end OMA.S_mo_292348
