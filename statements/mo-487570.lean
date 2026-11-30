import Mathlib

/-!
# Levelwise homotopy equivalences of inverse systems

https://mathoverflow.net/questions/487570
https://stacks.math.columbia.edu/tag/091F

The abelian-group case of the step asked about in the Stacks Project proof.
A strictly commuting map of towers of cochain complexes whose components are
homotopy equivalences becomes an isomorphism in the derived category of towers.
-/

open CategoryTheory

namespace OMA.S_mo_487570

abbrev Tower := ℕᵒᵖ ⥤ Ab

noncomputable def atLevel (n : ℕᵒᵖ) : CochainComplex Tower ℤ ⥤ CochainComplex Ab ℤ :=
  ((evaluation ℕᵒᵖ Ab).obj n).mapHomologicalComplex (ComplexShape.up ℤ)

theorem main :
    ∀ [HasDerivedCategory Tower] {K M : CochainComplex Tower ℤ} (f : K ⟶ M),
      (∀ n, ∃ e : HomotopyEquiv ((atLevel n).obj K) ((atLevel n).obj M),
        e.hom = (atLevel n).map f) →
      IsIso (DerivedCategory.Q.map f) := by
  sorry

end OMA.S_mo_487570
