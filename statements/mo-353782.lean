import Mathlib

/-!
# Derivatives of a subordinate partition of unity

https://mathoverflow.net/questions/353782

The derivative question in the original post and its correction: on a subset of
the real line without isolated points, the derivatives of a locally finite
subordinate partition sum to zero and retain the same subordination.
Supports use the topology of the subset and derivatives are taken within it.
-/

open Set Filter Function
open scoped Topology

namespace OMA.S_mo_353782

theorem main : ∀ {ι : Type*} {K : Set ℝ} (_hK : ∀ x ∈ K, AccPt x (𝓟 K))
    (V : ι → Set K) (ρ : PartitionOfUnity ι K) (_hV : ρ.IsSubordinate V)
    (f : ι → ℝ → ℝ) (_hf : ∀ i (x : K), f i x = ρ i x)
    (_hd : ∀ i, DifferentiableOn ℝ (f i) K),
    (∀ x : K, (∑' i, derivWithin (f i) K x) = 0) ∧
      (∀ i, tsupport (fun x : K ↦ derivWithin (f i) K x) ⊆ V i) := by
  sorry

end OMA.S_mo_353782
