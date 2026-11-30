import Mathlib

/-!
# Finite abelian subgroups as algebraic subgroups

MathOverflow 220233 asks whether a maximal elementary abelian subgroup over
a finite field is the rational points of a commutative algebraic subgroup.
Nick Gill's comment uses the finite subgroup itself as a closed subgroup.
https://mathoverflow.net/questions/220233/maximal-elementary-abelian-p-subgroups-of-finite-groups-of-lie-type

Use an affine coordinate realization of the geometric points and their
rational points. The equations defining the subgroup are over the base field.
The assertion applies to every finite abelian subgroup of rational points.
-/

namespace OMA.S_mo_220233

universe u v w z

theorem main :
    ∀ {K : Type u} {k : Type v} [Field K] [Field k] (ι : K →+* k)
      {G₀ : Type w} {G : Type z} [Group G₀] [Group G]
      (j : G₀ →* G) (_ : Function.Injective j) (n : ℕ)
      (coord : G → Fin n → k) (_ : Function.Injective coord)
      (coord₀ : G₀ → Fin n → K) (_ : ∀ x i, coord (j x) i = ι (coord₀ x i))
      (E : Subgroup G₀) [Finite E],
    (∀ x ∈ E, ∀ y ∈ E, Commute x y) →
    ∃ H : Subgroup G, (∀ x ∈ H, ∀ y ∈ H, Commute x y) ∧ H.comap j = E ∧
      ∃ equations : Set (MvPolynomial (Fin n) K),
        ∀ x : G, x ∈ H ↔ ∀ P ∈ equations, P.eval₂ ι (coord x) = 0 := by
  sorry

end OMA.S_mo_220233
