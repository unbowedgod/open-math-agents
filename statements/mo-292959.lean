import Mathlib

/-!
# Dimension of the closed fiber of a local homomorphism

The edit to https://mathoverflow.net/questions/292959 asserts that
the sum of the source and closed-fiber dimensions is at most the
target dimension for a local homomorphism of finite flat dimension.
-/

namespace OMA.S_mo_292959

/-- A finite flat resolution, expressed as iterated short exact sequences. -/
inductive HasFiniteFlatDimension (R : Type) [CommRing R] : ModuleCat.{0} R → Prop
  | flat (M : ModuleCat.{0} R) : Module.Flat R M → HasFiniteFlatDimension R M
  | step {K F M : ModuleCat.{0} R} (i : K →ₗ[R] F) (p : F →ₗ[R] M) :
      Function.Injective i → Function.Exact i p → Function.Surjective p →
      Module.Flat R F → HasFiniteFlatDimension R K → HasFiniteFlatDimension R M

theorem main :
    ∀ (R S : Type) [CommRing R] [CommRing S]
      [IsLocalRing R] [IsLocalRing S] [IsNoetherianRing R] [IsNoetherianRing S]
      [Algebra R S] [IsLocalHom (algebraMap R S)],
      HasFiniteFlatDimension R (ModuleCat.of R S) →
      ringKrullDim R + ringKrullDim (S ⧸ (IsLocalRing.maximalIdeal R).map (algebraMap R S))
        ≤ ringKrullDim S := by
  sorry

end OMA.S_mo_292959
