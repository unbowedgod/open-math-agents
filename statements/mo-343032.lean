import Mathlib

/-!
# Nonuniqueness of discrepancy coefficients under linear equivalence

Tukudani, Definition of discrepancy, and Travis Schedler's answer.
https://mathoverflow.net/questions/343032/definition-of-discrepancy

Take the affine blowup chart (s,t) ↦ (s,st) at the origin of the affine plane.
Both affine planes have zero canonical representatives from their coordinate
volume forms, and we take zero boundary and Cartier index one. Divisors of
rational functions on the source are described by the differences of the prime
factor multiplicities of numerator and denominator in its factorial ring.
The contracted prime divisor E is principal, so every integer coefficient of
E satisfies the linear equivalence in the question, including zero and one.
-/

namespace OMA.S_mo_343032

open Polynomial UniqueFactorizationMonoid

abbrev Plane := Polynomial (Polynomial ℚ)
noncomputable def s : Plane := X
noncomputable def t : Plane := C X
noncomputable def exceptional : Ideal Plane := Ideal.span {s}

noncomputable def substitute (a b : Plane) : Plane →+* Plane :=
  eval₂RingHom (eval₂RingHom (C.comp C) b) a

noncomputable def chart : Plane →+* Plane := substitute s (s * t)

abbrev Away := Localization.Away s

noncomputable def divisor (p q : Plane) (r : Plane) : ℤ :=
  open Classical in (Multiset.count r (normalizedFactors p) : ℤ) -
    (Multiset.count r (normalizedFactors q) : ℤ)

theorem main :
    (∃ e : Away ≃+* Away, ∀ p : Plane,
      e (algebraMap Plane Away p) = algebraMap Plane Away (chart p)) ∧
    exceptional.IsPrime ∧ exceptional.height = 1 ∧
    exceptional < exceptional.comap chart ∧
    (∀ n : ℤ, ∃ p q : Plane, p ≠ 0 ∧ q ≠ 0 ∧
      ∀ r : Plane, divisor p q r = if r = normalize s then n else 0) := by
  sorry

end OMA.S_mo_343032
