import Mathlib

/-!
# Total variation and moments in the measure-valued ODE

https://mathoverflow.net/questions/370790

On the countable discrete space of natural numbers a finite positive measure is
represented by its nonnegative singleton masses, and total variation is the
sum of the absolute differences of those masses. The proposed uniform estimate
is tested even with common bounds on the mass and second moment and a common
positive lower bound on the first moment.
-/

namespace OMA.S_mo_370790

noncomputable def moment (p : ℕ) (μ : ℕ → ℝ) : ℝ :=
  ∑' n : ℕ, (n : ℝ) ^ p * μ n

noncomputable def totalVariation (μ ν : ℕ → ℝ) : ℝ :=
  ∑' n, |μ n - ν n|

def Admissible (μ : ℕ → ℝ) : Prop :=
  (∀ n, 0 ≤ μ n) ∧ (∀ p ≤ 2, Summable (fun n : ℕ => (n : ℝ) ^ p * μ n)) ∧
    moment 0 μ ≤ 2 ∧ 1 ≤ moment 1 μ ∧ moment 2 μ ≤ 2

theorem main :
    ∃ p : ℕ, (p = 1 ∨ p = 2) ∧ ∃ C : ℝ,
      ∀ μ ν : ℕ → ℝ, Admissible μ → Admissible ν →
        |moment p μ - moment p ν| ≤ C * totalVariation μ ν := by
  sorry

end OMA.S_mo_370790
