import Mathlib

/-!
# Weak convergence as weak-star convergence

MathOverflow 264486, fourth question.
https://mathoverflow.net/questions/264486/what-is-vague-convergence-and-what-does-it-accomplish

Integration against a finite positive measure defines a continuous linear functional
on the bounded continuous test functions. For Borel probability measures, weak
convergence is exactly weak-star convergence of these functionals. The result
applies to arbitrary filters and to real or complex test functions.
-/

open MeasureTheory Filter Topology
open scoped BoundedContinuousFunction

namespace OMA.S_mo_264486

noncomputable def integralFunctional {X 𝕜 : Type*} [TopologicalSpace X] [MeasurableSpace X]
    [OpensMeasurableSpace X] [RCLike 𝕜] (μ : Measure X) [IsFiniteMeasure μ] :
    WeakDual 𝕜 (X →ᵇ 𝕜) :=
  StrongDual.toWeakDual <|
    LinearMap.mkContinuous
      { toFun := fun f ↦ ∫ x, f x ∂μ
        map_add' := fun f g ↦ integral_add (f.integrable μ) (g.integrable μ)
        map_smul' := fun c f ↦ integral_smul c (f : X → 𝕜) }
      (μ.real Set.univ) (fun f ↦ f.norm_integral_le_mul_norm μ)

theorem main :
    ∀ {X I 𝕜 : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X] [RCLike 𝕜]
      (l : Filter I) (μs : I → ProbabilityMeasure X) (μ : ProbabilityMeasure X),
      Tendsto μs l (𝓝 μ) ↔
        Tendsto (fun i ↦ integralFunctional (𝕜 := 𝕜) (μs i : Measure X)) l
          (𝓝 (integralFunctional (𝕜 := 𝕜) (μ : Measure X))) := by
  sorry

end OMA.S_mo_264486
