import Mathlib

/-! Scalar estimates used in the near-disk average-centralness bounds for MO 414317. -/

namespace NearDiskCentralness

open Set MeasureTheory

theorem mixed_area_level {A a t : ℝ} (hA : 0 < A) (ht : 0 ≤ t) :
    (A - 2 * t * (A * (1 + 2 * a)) + t ^ 2 * A) / (A * (1 + t) ^ 2) =
      (1 + a) * ((1 - t) / (1 + t)) ^ 2 - a := by
  have hd : 1 + t ≠ 0 := by linarith
  field_simp [hA.ne', hd]
  ring

theorem constant_width_area_level {R b l : ℝ} (hA : 0 < R ^ 2 - 4 * b ^ 2) :
    let a := 4 * b ^ 2 / (R ^ 2 - 4 * b ^ 2)
    ((l*R)^2 - 4*b^2) / (R^2 - 4*b^2) = (1+a)*l^2 - a := by
  dsimp only
  field_simp [hA.ne']
  ring

/-- The kernel from the positive part of the mixed-area lower bound has
integral at least 2 / (3(1+u)^2). Multiplication by 2 δ u gives (1). -/
theorem lower_remainder_integral {u : ℝ} (hu : 0 ≤ u) :
    (2 / 3 : ℝ) / (1 + u)^2 ≤
      ∫ v in (0 : ℝ)..1, (1 - v^2) / (1+u*v)^2 := by
  have hnum : (∫ v in (0 : ℝ)..1, (1 - v^2 : ℝ)) = 2/3 := by
    rw [intervalIntegral.integral_sub]
    · norm_num [intervalIntegral.integral_const, integral_pow]
    · exact intervalIntegrable_const
    · exact (continuous_id.pow 2).intervalIntegrable _ _
  have hleft : IntervalIntegrable (fun v : ℝ => (1-v^2)/(1+u)^2) volume 0 1 :=
    (by fun_prop : Continuous (fun v : ℝ => (1-v^2)/(1+u)^2)).intervalIntegrable _ _
  have hright : IntervalIntegrable (fun v : ℝ => (1-v^2)/(1+u*v)^2) volume 0 1 := by
    apply ContinuousOn.intervalIntegrable
    intro v hv
    rw [uIcc_of_le (by norm_num)] at hv
    have hd : 1 + u*v ≠ 0 := by nlinarith [mul_nonneg hu hv.1]
    fun_prop (disch := positivity)
  have hcomp := intervalIntegral.integral_mono_on (by norm_num : (0:ℝ) ≤ 1) hleft hright
    (fun v hv => by
      have hv2 : v^2 ≤ 1 := by nlinarith [mul_nonneg hv.1 (sub_nonneg.mpr hv.2)]
      have huv := mul_nonneg hu hv.1
      have hden : (1+u*v)^2 ≤ (1+u)^2 := by
        apply pow_le_pow_left₀ (by linarith)
        linarith [mul_nonneg hu (sub_nonneg.mpr hv.2)]
      exact div_le_div_of_nonneg_left (sub_nonneg.mpr hv2) (by positivity) hden)
  simpa only [div_eq_mul_inv, intervalIntegral.integral_mul_const, hnum] using hcomp

/-- The terminal interval is exactly the error budget of a profile agreeing
with its quadratic part up to c and exceeding it by at most d afterwards. -/
theorem tail_remainder (f : ℝ → ℝ) (c d : ℝ) (hc : 0 ≤ c) (hc' : c ≤ 1)
    (hleft : IntervalIntegrable f volume 0 c) (hright : IntervalIntegrable f volume c 1)
    (hzero : ∀ t ∈ Icc 0 c, f t = 0) (hcap : ∀ t ∈ Icc c 1, f t ≤ d) :
    (∫ t in (0 : ℝ)..1, f t) ≤ (1 - c) * d := by
  have hfirst : (∫ t in (0 : ℝ)..c, f t) = 0 := by
    have h : (∫ t in (0 : ℝ)..c, f t) = ∫ _t in (0 : ℝ)..c, (0 : ℝ) :=
      intervalIntegral.integral_congr (fun t ht => hzero t (by rwa [uIcc_of_le hc] at ht))
    simpa using h
  have hlast := intervalIntegral.integral_mono_on hc' hright
    (intervalIntegrable_const (μ := volume) (a := c) (b := 1) (c := d)) hcap
  rw [← intervalIntegral.integral_add_adjacent_intervals hleft hright, hfirst, zero_add]
  simpa only [intervalIntegral.integral_const, smul_eq_mul] using hlast

end NearDiskCentralness
