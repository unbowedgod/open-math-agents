import Mathlib

/-!
# Convergent nets and finite-dimensional subspaces

Bruno B asks whether a net tending to zero in an infinite-dimensional vector
space presented as an inductive limit of its finite-dimensional subspaces has
a subnet eventually contained in one finite-dimensional subspace.
https://mathoverflow.net/questions/488068

The net in the conclusion tends to zero and eventually avoids each such
subspace, so the same avoidance holds for every subnet.
-/

namespace OMA.S_mo_488068

open Filter
open scoped Topology

universe u

theorem main :
    ∀ (K : Type*) [NontriviallyNormedField K] (E : Type u) [AddCommGroup E]
      [Module K E] [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul K E],
      ¬ FiniteDimensional K E →
      ∃ (ι : Type u) (_ : Preorder ι) (x : ι → E),
        (atTop : Filter ι).NeBot ∧ Tendsto x atTop (𝓝 0) ∧
        ∀ (S : Submodule K E), FiniteDimensional K S → ∀ᶠ i in atTop, x i ∉ S := by
  sorry

end OMA.S_mo_488068
