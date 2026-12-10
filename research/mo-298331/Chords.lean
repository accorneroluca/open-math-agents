import Mathlib

/-! Secants of the Veronese conic, and the logarithmic excess mass of their
intersections with a fixed line under Fubini--Study sampling. -/

namespace RandomChords

def chord {R : Type*} [CommRing R] (s t x y z : R) : R :=
  s * t * x - (s + t) * y + z

theorem veronese_restriction {R : Type*} [CommRing R] (s t v : R) :
    chord s t 1 v (v ^ 2) = (v - s) * (v - t) := by
  unfold chord
  ring

theorem graph_intersection {R : Type*} [CommRing R] (s t a w : R) :
    chord s t 1 a (-w) = 0 ↔ w = s * t - (s + t) * a := by
  unfold chord
  constructor <;> intro h <;> linear_combination -h

theorem dual_discriminant {R : Type*} [CommRing R] (s t : R) :
    (-(s + t)) ^ 2 - 4 * (s * t) = (s - t) ^ 2 := by ring

theorem radial_partial_fractions {x y : ℝ} (hx : 0 < x) (hx1 : x ≠ 1) (hy : 0 ≤ y) :
    x / ((x + y) * (1 + y) ^ 2) =
      x / (1 - x) ^ 2 * (1 / (x + y) - 1 / (1 + y)) -
        x / (1 - x) * (1 / (1 + y) ^ 2) := by
  have hxy : 0 < x + y := add_pos_of_pos_of_nonneg hx hy
  have hy1 : 0 < 1 + y := by linarith
  field_simp [hxy.ne', hy1.ne', sub_ne_zero.mpr hx1.symm]
  ring

/-- For independent Fubini--Study samples on the projective line, conditioning
on the first squared radius y gives the product-radius probability kernel
x / ((x + y) (1 + y)²). Even its contribution from x ≤ y ≤ 1 has order
at least x log(1/x). -/
theorem radial_product_mass (x : ℝ) (hx : 0 < x) (hx1 : x ≤ 1) :
    x / 8 * Real.log (1 / x) ≤ ∫ y in x..1, x / ((x + y) * (1 + y) ^ 2) := by
  have hleft : ContinuousOn (fun y : ℝ => x / 8 * y⁻¹) (Set.Icc x 1) :=
    continuousOn_const.mul (continuousOn_id.inv₀ (fun y hy => (hx.trans_le hy.1).ne'))
  have hright : ContinuousOn (fun y : ℝ => x / ((x + y) * (1 + y) ^ 2)) (Set.Icc x 1) := by
    apply continuousOn_const.div (by fun_prop)
    intro y hy
    have hypos := hx.trans_le hy.1
    positivity
  calc
    x / 8 * Real.log (1 / x) = ∫ y in x..1, x / 8 * y⁻¹ := by
      rw [intervalIntegral.integral_const_mul, integral_inv_of_pos hx zero_lt_one]
    _ ≤ _ := by
      apply intervalIntegral.integral_mono_on hx1 (hleft.intervalIntegrable_of_Icc hx1)
        (hright.intervalIntegrable_of_Icc hx1)
      intro y hy
      have hxy : x ≤ y := hy.1
      have hy1 : y ≤ 1 := hy.2
      have hy0 : 0 < y := hx.trans_le hxy
      have hsquare : (1 + y) ^ 2 ≤ 4 := by nlinarith [mul_nonneg (sub_nonneg.mpr hy1) (by linarith : 0 ≤ 3+y)]
      have hden : (x + y) * (1 + y) ^ 2 ≤ 8 * y := by
        calc
          _ ≤ (2 * y) * 4 := mul_le_mul (by linarith) hsquare (sq_nonneg _) (by positivity)
          _ = _ := by ring
      calc
        x / 8 * y⁻¹ = x / (8 * y) := by ring
        _ ≤ _ := div_le_div_of_nonneg_left hx.le (by positivity) hden

end RandomChords
