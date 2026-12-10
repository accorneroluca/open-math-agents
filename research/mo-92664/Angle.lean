import Mathlib

/-! The squared-angle Haar moment and the strict translated-density test used
in the angular maximum-entropy formula for rotations. -/

namespace RotationAngle

open MeasureTheory

private noncomputable def primitive (x : ℝ) : ℝ :=
  x ^ 3 / 3 - x ^ 2 * Real.sin x - 2 * x * Real.cos x + 2 * Real.sin x

theorem haar_second_moment :
    (∫ x in (0 : ℝ)..Real.pi, x ^ 2 * (1 - Real.cos x)) / Real.pi =
      Real.pi ^ 2 / 3 + 2 := by
  have hd (x : ℝ) : HasDerivAt primitive (x ^ 2 * (1 - Real.cos x)) x := by
    have h := (((((hasDerivAt_id x).pow 3).div_const 3).sub
      (((hasDerivAt_id x).pow 2).mul (Real.hasDerivAt_sin x))).sub
      (((hasDerivAt_id x).const_mul 2).mul (Real.hasDerivAt_cos x))).add
      ((Real.hasDerivAt_sin x).const_mul 2)
    convert h using 1 <;> first | rfl | (dsimp; ring)
  have hi : IntervalIntegrable (fun x : ℝ => x ^ 2 * (1 - Real.cos x))
      volume 0 Real.pi :=
    Continuous.intervalIntegrable (by fun_prop) _ _
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hd x) hi]
  simp [primitive]
  field_simp [Real.pi_ne_zero]

theorem translated_risk {β own other divergence : ℝ} (hβ : 0 < β)
    (hid : divergence = β * (other - own)) (h : 0 < divergence) :
    own < other := by
  rw [hid] at h
  exact sub_pos.mp (pos_of_mul_pos_right h hβ.le)

end RotationAngle
