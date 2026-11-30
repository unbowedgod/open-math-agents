import Mathlib

/-!
# The homotopy category as a localization of the category of cycles

Zhaoting Wei, https://mathoverflow.net/questions/319665
A full linear functor bijective on objects presents the degree-zero quotient:
its kernel on each hom is the subspace of boundaries. Conversely every such
functor is realized by a dg category. Put the source homs in degree zero and
the kernel homs in degree minus one, with differential the inclusion. Compose
using the ideal actions and set products of two degree-minus-one maps to zero.
The Leibniz rule there holds because the two terms are the same ideal product
with opposite signs. Thus this presentation ranges over exactly the quotient
functors relevant to the question.
-/

namespace OMA.S_mo_319665

open CategoryTheory

universe u v

def homotopyEquivalences {C D : Type u} [Category.{v} C] [Category.{v} D]
    (q : C ⥤ D) : MorphismProperty C := fun _ _ f => IsIso (q.map f)

theorem main : ∀ (k : Type) [Field k] (C D : Type)
    [SmallCategory C] [SmallCategory D] [Preadditive C] [Preadditive D]
    [CategoryTheory.Linear k C] [CategoryTheory.Linear k D]
    (q : C ⥤ D) [q.Additive] [q.Linear k] [q.Full],
    Function.Bijective q.obj → Nonempty ((homotopyEquivalences q).Localization ≌ D) := by
  sorry

end OMA.S_mo_319665
