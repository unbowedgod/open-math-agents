import Mathlib.Algebra.Group.Int.TypeTags
import Mathlib.Algebra.GroupWithZero.Invertible
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.RepresentationTheory.Invariants

/-!
# Roots of the local polynomial of an unramified twist

MathOverflow 318808, https://mathoverflow.net/questions/318808.
This is the root-class claim of Step 4 of Dokchitser and Dokchitser,
https://arxiv.org/abs/1112.4889.

The group data used here are the Weil group W with its integer degree map,
the subgroup L for an extension, and a Frobenius lift in L of residue degree f.
Inertia is the kernel of the degree map on L. The Artin representation
factors through Q, and the unramified character factors through the degree.
-/

namespace OMA.S_mo_318808

open scoped Polynomial

section

variable {W Q V : Type*} [Group W] [Group Q] [AddCommGroup V] [Module ℂ V]

def twist (degree : W →* Multiplicative ℤ) (q : W →* Q)
    (A : Representation ℂ Q V) (ψ : Multiplicative ℤ →* ℂˣ) : Representation ℂ W V where
  toFun w := (ψ (degree w) : ℂ) • A (q w)
  map_one' := by simp
  map_mul' a b := by simp only [map_mul, Units.val_mul, smul_mul_smul_comm]

noncomputable def inertiaInvariants (degree : W →* Multiplicative ℤ)
    (L : Subgroup W) (ρ : Representation ℂ W V) : Submodule ℂ V :=
  Representation.invariants (ρ.comp (L.subtype.comp (degree.comp L.subtype).ker.subtype))

noncomputable def frobeniusOnInvariants (degree : W →* Multiplicative ℤ) (L : Subgroup W)
    (ρ : Representation ℂ W V) (g : L) : Module.End ℂ (inertiaInvariants degree L ρ) := by
  let d := degree.comp L.subtype
  let r := ρ.comp L.subtype
  refine (r g).restrict ?_
  intro v hv
  change ∀ i : d.ker, r (i : L) v = v at hv
  change ∀ i : d.ker, r (i : L) (r g v) = r g v
  intro i
  have hi : d (i : L) = 1 := i.property
  have hj : g⁻¹ * (i : L) * g ∈ d.ker := by
    change d (g⁻¹ * (i : L) * g) = 1
    simp [hi]
  have hmul : (i : L) * g = g * (g⁻¹ * (i : L) * g) := by
    simp [← mul_assoc]
  rw [← Module.End.mul_apply, ← map_mul, hmul, map_mul, Module.End.mul_apply]
  rw [hv ⟨_, hj⟩]

noncomputable def localPolynomial [FiniteDimensional ℂ V]
    (degree : W →* Multiplicative ℤ) (L : Subgroup W)
    (ρ : Representation ℂ W V) (g : L) : ℂ[X] :=
  (frobeniusOnInvariants degree L ρ g⁻¹).charpoly.reverse

end

theorem main : ∀ {W Q V : Type*} [Group W] [Group Q] [AddCommGroup V] [Module ℂ V]
    [Finite Q] [FiniteDimensional ℂ V]
    (degree : W →* Multiplicative ℤ) (L : Subgroup W)
    (q : W →* Q) (A : Representation ℂ Q V) (ψ : Multiplicative ℤ →* ℂˣ)
    (g : L) (f : ℕ) (hf : 0 < f)
    (hg : degree (g : W) = Multiplicative.ofAdd (1 : ℤ) ^ f)
    (z : ℂ) (hz : (localPolynomial degree L (twist degree q A ψ) g).IsRoot z),
    ∃ n : ℕ, 0 < n ∧ (z / (ψ (Multiplicative.ofAdd (1 : ℤ)) : ℂ) ^ f) ^ n = 1 := by
  sorry

end OMA.S_mo_318808
