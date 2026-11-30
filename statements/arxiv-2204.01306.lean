import Mathlib

/-!
# Convexity and normalization of power penalties

Jérôme Bolte, Laurent Miclo, and Stéphane Villeneuve,
*Swarm gradient dynamics for global optimization: the density case*,
Remark 1(a), equation (7).
https://arxiv.org/abs/2204.01306

The power penalty is strictly convex on the nonnegative half-line and twice
continuously differentiable on the positive half-line. Its unique zero is at
one, where its first derivative vanishes and its second derivative equals one.
-/

namespace OMA.S_arxiv_2204_01306

noncomputable def powerPenalty (m r : ℝ) : ℝ :=
  (r ^ m - 1 - m * (r - 1)) / (m * (m - 1))

theorem main : ∀ m : ℝ, 0 < m → m ≠ 1 →
    StrictConvexOn ℝ (Set.Ici 0) (powerPenalty m) ∧
    ContDiffOn ℝ 2 (powerPenalty m) (Set.Ioi 0) ∧
    powerPenalty m 1 = 0 ∧ deriv (powerPenalty m) 1 = 0 ∧
    deriv (deriv (powerPenalty m)) 1 = 1 ∧
    (∀ r : ℝ, 0 ≤ r → r ≠ 1 → 0 < powerPenalty m r) := by
  sorry

end OMA.S_arxiv_2204_01306
