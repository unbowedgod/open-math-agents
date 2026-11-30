import Mathlib

/-!
# Regular functions on the complement of an ideal

Eisenbud–Harris's description of the structure sheaf, as used in the answer
https://mathoverflow.net/a/19700 to https://mathoverflow.net/questions/19678.

The sections on the complement of the zero locus of an ideal are the inverse
limit of the principal localizations indexed by elements of its radical.
We express this by unique gluing of families compatible on the principal
opens' pairwise intersections. Each local ring of sections is realized as
the corresponding localization of the original ring.
-/

open CategoryTheory Opposite PrimeSpectrum TopologicalSpace

namespace OMA.S_mo_19678

def idealOpen {R : Type*} [CommRing R] (I : Ideal R) : Opens (AlgebraicGeometry.PrimeSpectrum.Top R) :=
  ⟨(zeroLocus (I : Set R))ᶜ, (isClosed_zeroLocus _).isOpen_compl⟩

theorem main : ∀ (R : Type) [CommRing R] (I : Ideal R),
    let F := (AlgebraicGeometry.Spec.structureSheaf R).presheaf
    let D : I.radical → Opens (AlgebraicGeometry.PrimeSpectrum.Top R) := fun f => basicOpen (f : R)
    (idealOpen I = iSup D) ∧
    (∀ f : I.radical, @IsLocalization.Away R _ (f : R)
      ((AlgebraicGeometry.Spec.structureSheaf R).obj.obj (op (basicOpen (f : R)))) _
      (AlgebraicGeometry.StructureSheaf.openAlgebra R (op (basicOpen (f : R))))) ∧
    (∀ s : ∀ f, F.obj (op (D f)),
      TopCat.Presheaf.IsCompatible F D s →
      ∃! t : F.obj (op (iSup D)), TopCat.Presheaf.IsGluing F D s t) := by
  sorry

end OMA.S_mo_19678
