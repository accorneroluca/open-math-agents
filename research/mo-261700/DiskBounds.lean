import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic

/-! # The angular integral and perimeter estimates for the two-disk Beer index -/

namespace TwoDiskVisibility
open Real MeasureTheory Set
open scoped Interval

noncomputable section

def invisible (s : ℝ) : ℝ := 2*s^2+s*sin (2*s)-4*(sin s)^2

private def primitive (s x : ℝ) : ℝ :=
  4*s*x-2*x^2-2*(s-x)*sin (2*x)+cos (2*x)-cos (2*s-2*x)+x*sin (2*s)+cos (2*s-4*x)/4

private theorem primitive_derivative (s x : ℝ) :
    HasDerivAt (primitive s) (16*(sin x)^2*((s-x)/2-sin (2*(s-x))/4)) x := by
  have dx := hasDerivAt_id x
  have ds := hasDerivAt_const x s
  have d2 := dx.const_mul 2
  have d4 := dx.const_mul 4
  have d2s := hasDerivAt_const x (2*s)
  have prod := two_mul_sin_mul_cos (2*s-2*x) (2*x)
  rw [show 2*s-2*x-2*x=2*s-4*x by ring, show 2*s-2*x+2*x=2*s by ring] at prod
  have h := (((((((dx.const_mul (4*s)).sub ((dx.pow 2).const_mul 2)).sub
    (((ds.sub dx).const_mul 2).mul d2.sin)).add d2.cos).sub (d2s.sub d2).cos).add
    (dx.mul_const (sin (2*s)))).add ((d2s.sub d4).cos.div_const 4))
  apply h.congr_deriv
  norm_num [Pi.sub_apply]
  rw [show 2*(s-x)=2*s-2*x by ring, cos_two_mul_eq_one_sub]
  rw [cos_two_mul_eq_one_sub] at prod
  linear_combination -prod

theorem angular_integral (s : ℝ) :
    (∫ x in 0..s, 16*(sin x)^2*(∫ y in 0..(s-x), (sin y)^2)) = invisible s := by
  have inner (x : ℝ) : (∫ y in 0..(s-x), (sin y)^2) =
      (s-x)/2 - sin (2*(s-x))/4 := by
    rw [integral_sin_sq, sin_two_mul]
    simp
    ring
  simp_rw [inner]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := primitive s) (fun x _ => primitive_derivative s x)
    ((by fun_prop : Continuous (fun x : ℝ => 16*(sin x)^2*((s-x)/2-sin (2*(s-x))/4))).intervalIntegrable _ _)]
  unfold primitive invisible
  rw [show 2*s-4*s= -(2*s) by ring, cos_neg]
  simp only [sub_self, sin_zero, cos_zero, mul_zero, zero_mul, sub_zero]
  rw [cos_two_mul_eq_one_sub]
  ring

theorem invisible_le (s : ℝ) (hs : 0 ≤ s) (hs' : s ≤ π) : invisible s ≤ 2*s^2 := by
  let g (x : ℝ) := sin x - x*cos x
  have hd (x : ℝ) : HasDerivAt g (x*sin x) x := by
    apply ((hasDerivAt_sin x).sub ((hasDerivAt_id x).mul (hasDerivAt_cos x))).congr_deriv
    simp
  have hm : MonotoneOn g (Icc 0 π) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc 0 π) (by unfold g; fun_prop)
      (by unfold g; fun_prop)
    intro x hx
    have hx' := interior_subset hx
    rw [(hd x).deriv]
    exact mul_nonneg hx'.1 (sin_nonneg_of_nonneg_of_le_pi hx'.1 hx'.2)
  have hp := hm (show (0:ℝ) ∈ Icc 0 π from ⟨le_rfl, pi_pos.le⟩) ⟨hs,hs'⟩ hs
  simp [g] at hp
  have hsin := sin_nonneg_of_nonneg_of_le_pi hs hs'
  unfold invisible
  rw [sin_two_mul]
  nlinarith only [mul_nonneg hsin (sub_nonneg.mpr hp), sq_nonneg (sin s)]

theorem affine_perimeter_estimate (a b c x y : ℝ) (ha : 0 < a) (hc : 0 ≤ c)
    (hc' : c ≤ a) (hb : a/2 ≤ b^2) (hx : 0 < x) (hy : 0 ≤ y) (hy' : 3*y ≤ x) :
    a*b^2*x^3 ≤ (a*x+c*y)*(b^2*x^2-c*y^2) := by
  have hxy : 0 ≤ x*y := mul_nonneg hx.le hy
  have hbound : 0 ≤ b^2*x^2-a*x*y-c*y^2 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hb) (sq_nonneg x),
      mul_nonneg (sub_nonneg.mpr hc') (sq_nonneg y),
      mul_nonneg ha.le (mul_nonneg (show 0 ≤ x-3*y by linarith) (show 0 ≤ x+3*y by linarith)),
      mul_nonneg ha.le (mul_nonneg (show 0 ≤ x-3*y by linarith) hx.le),
      mul_nonneg ha.le (sq_nonneg y)]
  nlinarith only [mul_nonneg (mul_nonneg hc hy) hbound]

theorem angle_factor (s : ℝ) (hs : 0 ≤ s) (hs' : s < π) :
    8*π*s^2 < (π+s)^3 := by
  have hp := pi_pos
  have h := mul_nonneg hs (show 0 ≤ 4*π-s by linarith)
  nlinarith only [mul_pos (sub_pos.mpr hs') (show 0 < π^2+4*π*s-s^2 by
    nlinarith only [sq_pos_of_pos hp,h])]

#print axioms angular_integral
#print axioms invisible_le
#print axioms affine_perimeter_estimate
#print axioms angle_factor

end
end TwoDiskVisibility
