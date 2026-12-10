import Mathlib

/-! Unit facet normals control the length of every projected edge in MO 503252. -/
namespace GaussianShell

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem capRadius (u w : E) (η : ℝ) (hη : 0 ≤ η) (hu : ‖u‖ = 1) (hw : ‖w‖ = 1)
    (huw : 1 - 2 * η ≤ inner ℝ u w) : dist u w ≤ 2 * Real.sqrt η := by
  have hs := norm_sub_sq_real u w
  rw [hu, hw] at hs
  rw [dist_eq_norm]
  nlinarith [Real.sq_sqrt hη, Real.sqrt_nonneg η, norm_nonneg (u - w),
    sq_nonneg (‖u - w‖ - 2 * Real.sqrt η)]

theorem shellRatio (η : ℝ) (hη : 0 ≤ η) :
    1 - 2 * η ≤ (1 - η) / (1 + η) := by
  rw [le_div_iff₀ (by linarith : 0 < 1 + η)]
  nlinarith [sq_nonneg η]

theorem edgeLength (u v w : E) (η : ℝ) (hη : 0 ≤ η) (hu : ‖u‖ = 1)
    (hv : ‖v‖ = 1) (hw : ‖w‖ = 1) (huw : (1 - η) / (1 + η) ≤ inner ℝ u w)
    (hvw : (1 - η) / (1 + η) ≤ inner ℝ v w) : dist u v ≤ 4 * Real.sqrt η := by
  have h₁ := capRadius u w η hη hu hw ((shellRatio η hη).trans huw)
  have h₂ := capRadius v w η hη hv hw ((shellRatio η hη).trans hvw)
  rw [dist_comm v w] at h₂
  linarith [dist_triangle u w v]

theorem pathBound {X : Type*} [PseudoMetricSpace X] (v : ℕ → X) (n : ℕ) (b : ℝ)
    (hsteps : ∀ i < n, dist (v i) (v (i+1)) ≤ b) : dist (v 0) (v n) ≤ n * b := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := ih (fun i hi => hsteps i (by omega))
    have hlast := hsteps n (by omega)
    push_cast
    linarith [dist_triangle (v 0) (v n) (v (n+1))]

end GaussianShell
