import Mathlib


open scoped ContDiff
/-!
# Smooth extension of the cylinder metric to the three-torus

MathOverflow 299499, answered by Tim Carson.
https://mathoverflow.net/questions/299499

Use the angular covering coordinates of the torus. Metrics lift to smooth,
positive definite matrix fields invariant under the period lattice.
The two fixed torus coefficients are already smooth and periodic.
-/

namespace OMA.S_mo_299499

abbrev Angles := Fin 3 → ℝ
abbrev MetricMatrix := Matrix (Fin 3) (Fin 3) ℝ

def periodic {α : Type} (f : Angles → α) : Prop :=
  ∀ p q, (∀ i, ∃ k : ℤ, q i = p i + (k : ℝ) * (2 * Real.pi)) → f q = f p

def cylinder : Set Angles := {p | p 2 ∈ Set.Ioo (-Real.pi) Real.pi}

noncomputable def cylinderMatrix (R r : ℝ) (θ : Angles → ℝ) (p : Angles) : MetricMatrix :=
  Matrix.diagonal ![r ^ 2, (R + r * Real.cos (p 0)) ^ 2, θ p ^ 2]

theorem main :
    ∀ (R r : ℝ), 0 < r → r < R → ∀ θ : Angles → ℝ, (∀ p ∈ cylinder, 0 < θ p) →
      ((∃ g : Angles → MetricMatrix, periodic g ∧
        (∀ i j, ContDiff ℝ ∞ (fun p => g p i j)) ∧
        (∀ p, (g p).PosDef) ∧ Set.EqOn g (cylinderMatrix R r θ) cylinder) ↔
      (∃ Θ : Angles → ℝ, periodic Θ ∧ ContDiff ℝ ∞ Θ ∧
        (∀ p, 0 < Θ p) ∧ Set.EqOn Θ θ cylinder)) := by
  sorry

end OMA.S_mo_299499
