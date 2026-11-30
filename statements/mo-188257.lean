import Mathlib

/-!
# Lebesgue points everywhere imply local integrability

This is the local integrability implication in fedja's reply to
https://mathoverflow.net/questions/188257/lebesgue-point-and-regularity-of-functions
Use the extended nonnegative integral in the Lebesgue point condition so that
the mean oscillation is defined before local integrability is established.
-/

namespace OMA.S_mo_188257

open Filter MeasureTheory Metric
open scoped ENNReal Topology

def IsLebesguePoint {d : ℕ} (f : EuclideanSpace ℝ (Fin d) → ℝ)
    (x : EuclideanSpace ℝ (Fin d)) : Prop :=
  Tendsto (fun r : ℝ ↦
    (∫⁻ y in ball x r, ‖f y - f x‖ₑ ∂volume) / volume (ball x r))
    (𝓝[>] (0 : ℝ)) (𝓝 0)

theorem main : ∀ (d : ℕ) (f : EuclideanSpace ℝ (Fin d) → ℝ),
    AEMeasurable f volume → (∀ x, IsLebesguePoint f x) → LocallyIntegrable f volume := by
  sorry

end OMA.S_mo_188257
