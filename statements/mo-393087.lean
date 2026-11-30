import Mathlib

/-!
# Krull dimension of finite-type subalgebras of formal power series

Jinhyun Park, finite type k-subalgebras of k[[t]].
https://mathoverflow.net/questions/393087/finite-type-k-subalgebras-of-kt

As in Mohan's comment, the dimension equals the transcendence degree.
Both are finite, so the common value is expressed as a natural number.
-/

namespace OMA.S_mo_393087

theorem main :
    ∀ (k : Type*) [Field k] (R : Subalgebra k (PowerSeries k))
      [Algebra.FiniteType k R],
      ∃ n : ℕ, ringKrullDim R = n ∧ Algebra.trdeg k R = n := by
  sorry

end OMA.S_mo_393087
