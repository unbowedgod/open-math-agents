import Mathlib

/-!
# Can every set be measurable?

https://mathoverflow.net/questions/330454

The second claim asks whether the completion of every probability measure on
every uncountable set makes all subsets measurable.
-/

namespace OMA.S_mo_330454

open MeasureTheory

theorem main :
    ∀ (X : Type) [Uncountable X] (m : MeasurableSpace X)
      (μ : @Measure X m) [IsProbabilityMeasure μ] (s : Set X),
      NullMeasurableSet s μ := by
  sorry

end OMA.S_mo_330454
