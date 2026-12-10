import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Tactic

/-!
# A quantile comparison for Gaussian transport dual potentials

The geometric hypothesis is the complement-of-enlargement bound supplied by
Gaussian isoperimetry. The conclusion compares sums of quantiles for any
two probability measures separately dominated by twice the reference law.
-/

open Set MeasureTheory
open scoped ENNReal

namespace GaussianSplit

variable {E : Type*} [MeasurableSpace E]

/-- Quantile with upper-tail parameter t. -/
noncomputable def upperQuantile (μ : Measure E) (f : E → ℝ) (t : ℝ≥0∞) : ℝ :=
  sSup {a : ℝ | t < μ {x | a < f x}}

theorem tail_of_lt_quantile {μ : Measure E} [IsProbabilityMeasure μ]
    {f : E → ℝ} (lower : BddBelow (range f)) {t : ℝ≥0∞} (ht : t < 1)
    {a : ℝ} (ha : a < upperQuantile μ f t) : t < μ {x | a < f x} := by
  obtain ⟨L, hL⟩ := lower
  have full : {x | L - 1 < f x} = univ := eq_univ_of_forall fun x => by
    change L - 1 < f x
    have h := hL (mem_range_self x)
    linarith
  have nonempty : ({b : ℝ | t < μ {x | b < f x}}).Nonempty :=
    ⟨L - 1, by simpa [full] using ht⟩
  by_contra! h
  apply (not_le_of_gt ha)
  apply csSup_le nonempty
  intro b hb
  by_contra! hab
  have mono : μ {x | b < f x} ≤ μ {x | a < f x} :=
    measure_mono fun x hx => lt_trans hab hx
  exact (not_lt_of_ge (mono.trans h)) hb

private theorem base_mass {μ γ : Measure E} (hμ : μ ≤ (2 : ℝ≥0∞) • γ)
    {A : Set E} {t : ℝ≥0∞} (ht : 2*t < μ A) : t < γ A := by
  by_contra! h
  have bound : μ A ≤ 2 * γ A := by simpa using hμ A
  exact (not_lt_of_ge (bound.trans (mul_le_mul_right h 2))) ht

variable [PseudoMetricSpace E]

/-- The exterior of the open R-neighborhood of a set. -/
def exterior (R : ℝ) (A : Set E) : Set E := {y | ∀ x ∈ A, R ≤ dist x y}

/-- Isoperimetric enlargement yields a pointwise upper bound for the
two opposite quantiles in the Kantorovich dual objective. -/
theorem quantile_sum_le {γ μ ν : Measure E} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hμ : μ ≤ (2 : ℝ≥0∞) • γ) (hν : ν ≤ (2 : ℝ≥0∞) • γ)
    {α β : ℝ≥0∞} (hα : 2*α < 1) (hβ : 2*β < 1) {R : ℝ}
    (enlarge : ∀ A : Set E, MeasurableSet A → α < γ A → γ (exterior R A) ≤ β)
    {f g : E → ℝ} (mf : Measurable f) (bf : BddBelow (range f)) (bg : BddBelow (range g))
    (dual : ∀ x y, f x + g y ≤ dist x y ^ 2) :
    upperQuantile μ f (2*α) + upperQuantile ν g (2*β) ≤ R^2 := by
  let F := upperQuantile μ f (2*α)
  let G := upperQuantile ν g (2*β)
  change F + G ≤ R^2
  by_contra! h
  let e := (F+G-R^2)/4
  have he : 0 < e := by dsimp [e]; linarith
  let A := {x | F-e < f x}
  let B := {y | G-e < g y}
  have massA : α < γ A := base_mass hμ (tail_of_lt_quantile bf hα (by change F-e<F; linarith))
  have massB : β < γ B := base_mass hν (tail_of_lt_quantile bg hβ (by change G-e<G; linarith))
  have bound := enlarge A (measurableSet_lt measurable_const mf) massA
  have near : ∃ x ∈ A, ∃ y ∈ B, dist x y < R := by
    by_contra! far
    have sub : B ⊆ exterior R A := fun y hy x hx => far x hx y hy
    exact (not_lt_of_ge ((measure_mono sub).trans bound)) massB
  obtain ⟨x,hx,y,hy,hd⟩ := near
  change F-e < f x at hx
  change G-e < g y at hy
  have sq : dist x y ^ 2 < R ^ 2 := by nlinarith [dist_nonneg (x := x) (y := y)]
  have cost := dual x y
  dsimp [e] at hx hy
  linarith

omit [PseudoMetricSpace E] in
/-- In the proposed generalization each summand is dominated by twice the
Gaussian. The comparison above only requires the separate bounds. -/
theorem dominated_of_split {μ ν γ : Measure E} (split : μ+ν = (2 : ℝ≥0∞) • γ) :
    μ ≤ (2 : ℝ≥0∞) • γ ∧ ν ≤ (2 : ℝ≥0∞) • γ := by
  rw [← split]
  constructor <;> intro A
  · exact le_self_add
  · exact le_add_self

end GaussianSplit
