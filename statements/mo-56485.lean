import Mathlib.Analysis.Complex.CoveringMap
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
Question 1 of https://mathoverflow.net/questions/56485 asks whether all maps between
open annuli are homotopic. On every open annulus with inner radius 1, the identity
and the reciprocal map that exchanges its ends give a counterexample.
-/
namespace OMA.S_mo_56485

def Annulus (r : ℝ) : Set ℂ := {z | 1 < ‖z‖ ∧ ‖z‖ < r}

theorem main : ∀ r : ℝ, 1 < r →
    ∃ f : C(Annulus r, Annulus r),
      (∀ z : Annulus r, (f z : ℂ) = (r : ℂ) / (z : ℂ)) ∧
        ¬ (ContinuousMap.id (Annulus r)).Homotopic f := by
  sorry

end OMA.S_mo_56485
