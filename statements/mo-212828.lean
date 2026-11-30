import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring

/-!
# Recurrence for the all-to-all Ising Hamiltonian

The first question at https://mathoverflow.net/questions/212828 asks whether a
nondecaying interaction forces a positive commutator lower bound at all late
times. Norbert Schuch gives the all-to-all Ising model as a counterexample.
The basis consists of spin configurations and the Hamiltonian is diagonal,
with each ordered site pair contributing the product of its two Pauli Z signs.
-/

namespace OMA.S_mo_212828

open scoped Matrix.Norms.L2Operator

abbrev Spin (N : ℕ) := Fin N → Bool

def spinSign (b : Bool) : ℤ := if b then 1 else -1

def energy {N : ℕ} (σ : Spin N) : ℤ :=
  ∑ i : Fin N, ∑ j : Fin N, spinSign (σ i) * spinSign (σ j)

noncomputable def evolution {N : ℕ} (t : ℝ) : Matrix (Spin N) (Spin N) ℂ :=
  Matrix.diagonal fun σ => Complex.exp ((t : ℂ) * Complex.I * (energy σ : ℂ))

def SupportedOn {N : ℕ} (X : Finset (Fin N)) (A : Matrix (Spin N) (Spin N) ℂ) :
    Prop :=
  ∃ a : Matrix (X → Bool) (X → Bool) ℂ, ∀ σ τ,
    A σ τ =
      if ∀ i ∉ X, σ i = τ i then a (fun i => σ i) (fun i => τ i) else 0

theorem main : ∀ N : ℕ, 2 ≤ N →
    ¬ ∃ (X Y : Finset (Fin N)) (A B : Matrix (Spin N) (Spin N) ℂ) (t₀ s : ℝ),
      X.Nonempty ∧ Y.Nonempty ∧ Disjoint X Y ∧ SupportedOn X A ∧ SupportedOn Y B ∧
      Commute A B ∧ 0 < t₀ ∧ 0 < s ∧
      ∀ t > t₀, s ≤ ‖(evolution t * A * evolution (-t)) * B -
        B * (evolution t * A * evolution (-t))‖ := by
  sorry

end OMA.S_mo_212828
