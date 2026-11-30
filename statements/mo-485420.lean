import Mathlib

/-!
# Matrix-coefficient orthogonality over the ground field

MathOverflow 485420 asks for the relation between the coefficients after a
representation over its endomorphism division algebra is embedded over K.
https://mathoverflow.net/questions/485420

The coefficient sums over K are the entries of the trace-dual matrix in
the commutant. This applies to the embedded representation, and more
generally to every matrix representation when the group order is invertible.
-/

namespace OMA.S_mo_485420

open scoped BigOperators

theorem main :
    ∀ (K G n : Type*) [Field K] [Group G] [Fintype G] [Fintype n] [DecidableEq n]
      (R : G →* Matrix n n K), (Fintype.card G : K) ≠ 0 → ∀ i₁ i₂ : n,
        ∃ P : Matrix n n K,
          (∀ j₂ j₁, P j₂ j₁ = (Fintype.card G : K)⁻¹ *
            ∑ g : G, R g⁻¹ j₂ i₂ * R g i₁ j₁) ∧
          (∀ g, R g * P = P * R g) ∧
          (∀ B : Matrix n n K, (∀ g, R g * B = B * R g) →
            (P * B).trace = B i₁ i₂) ∧
          (∀ Q : Matrix n n K, (∀ g, R g * Q = Q * R g) →
            (∀ B : Matrix n n K, (∀ g, R g * B = B * R g) →
              (Q * B).trace = B i₁ i₂) → Q = P) := by
  sorry

end OMA.S_mo_485420
