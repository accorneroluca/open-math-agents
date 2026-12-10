import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Oscillating conformal metrics on the square flat torus

Analytic certificate for https://mathoverflow.net/questions/336143.
For the metric `exp (2*u) (dx² + dy²)` on the square of side `2π` with
opposite sides identified, the area density is `exp (2*u)` and Gaussian
curvature is `-exp (-2*u) * Δu`. Here `u` only depends on `x`.
We use those coordinate formulas as definitions and compute their values.
The general compactness and change-of-coordinates arguments are separate.
-/

namespace OscillatingConformalTorus

open Real MeasureTheory
open scoped Interval

noncomputable section

def u (j : ℕ) (x : ℝ) : ℝ := sin (j * x) / (j : ℝ) ^ 2

def areaDensity (j : ℕ) (x : ℝ) : ℝ := exp (2 * u j x)

def gaussCurvature (j : ℕ) (x : ℝ) : ℝ :=
  -exp (-(2 * u j x)) * deriv (deriv (u j)) x

theorem firstDerivative (j : ℕ) (hj : 0 < j) :
    deriv (u j) = fun x => cos (j * x) / (j : ℝ) := by
  have h : (j : ℝ) ≠ 0 := by exact_mod_cast hj.ne'
  funext x
  calc
    deriv (u j) x = (cos (j * x) * ((j : ℝ) * 1)) / (j : ℝ) ^ 2 :=
      (((hasDerivAt_id x).const_mul (j : ℝ)).sin.div_const ((j : ℝ) ^ 2)).deriv
    _ = _ := by field_simp

theorem secondDerivative (j : ℕ) (hj : 0 < j) (x : ℝ) :
    deriv (deriv (u j)) x = -sin (j * x) := by
  rw [firstDerivative j hj]
  have h : (j : ℝ) ≠ 0 := by exact_mod_cast hj.ne'
  have hd := (((hasDerivAt_id x).const_mul (j : ℝ)).cos.div_const (j : ℝ)).deriv
  simpa [div_eq_mul_inv, mul_assoc, h] using hd

/-- Explicit uniform bounds for convergence of the conformal factor in C¹. -/
theorem factorBounds (j : ℕ) (hj : 0 < j) (x : ℝ) :
    |u j x| ≤ 1 / (j : ℝ) ^ 2 ∧ |deriv (u j) x| ≤ 1 / (j : ℝ) := by
  rw [firstDerivative j hj]
  constructor
  · simp only [u, abs_div, abs_of_nonneg (sq_nonneg (j : ℝ))]
    exact div_le_div_of_nonneg_right (abs_sin_le_one _) (sq_nonneg _)
  · simp only [abs_div, abs_of_nonneg (Nat.cast_nonneg j : 0 ≤ (j : ℝ))]
    exact div_le_div_of_nonneg_right (abs_cos_le_one _) (Nat.cast_nonneg j)

theorem curvatureDensity (j : ℕ) (hj : 0 < j) (x : ℝ) :
    gaussCurvature j x * areaDensity j x = sin (j * x) := by
  rw [gaussCurvature, secondDerivative j hj, areaDensity, Real.exp_neg]
  field_simp

private theorem absSinHalfPeriod : (∫ x in (0 : ℝ)..π, |sin x|) = 2 := by
  calc
    _ = ∫ x in (0 : ℝ)..π, sin x := by
      apply intervalIntegral.integral_congr
      intro x hx
      rw [Set.uIcc_of_le pi_pos.le] at hx
      exact abs_of_nonneg (sin_nonneg_of_nonneg_of_le_pi hx.1 hx.2)
    _ = 2 := by norm_num

theorem absSinFrequency (j : ℕ) (hj : 0 < j) :
    (∫ x in (0 : ℝ)..2 * π, |sin (j * x)|) = 4 := by
  have h : (j : ℝ) ≠ 0 := by exact_mod_cast hj.ne'
  have hp : Function.Periodic (fun x : ℝ => |sin x|) π := by
    intro x
    simp only [sin_add_pi, abs_neg]
  have periods := hp.intervalIntegral_add_zsmul_eq (2 * (j : ℤ)) 0
    (fun a b => continuous_sin.abs.intervalIntegrable a b)
  simp only [zsmul_eq_mul, Int.cast_mul, Int.cast_ofNat, Int.cast_natCast,
    zero_add, absSinHalfPeriod] at periods
  rw [intervalIntegral.integral_comp_mul_left (fun x : ℝ => |sin x|) h]
  rw [mul_zero, show (j : ℝ) * (2 * π) = (2 * j) * π by ring, periods]
  norm_num [smul_eq_mul, h, mul_comm, mul_left_comm]

/-- Every positive frequency has the same positive absolute curvature mass.
The outer factor integrates the independent `y` coordinate. -/
theorem totalAbsoluteCurvature (j : ℕ) (hj : 0 < j) :
    (2 * π) * (∫ x in (0 : ℝ)..2 * π,
      |gaussCurvature j x| * areaDensity j x) = 8 * π := by
  have density (x : ℝ) : |gaussCurvature j x| * areaDensity j x = |sin (j * x)| := by
    simpa [abs_mul, abs_of_pos (exp_pos (2 * u j x)), areaDensity] using
      congrArg abs (curvatureDensity j hj x)
  simp_rw [density]
  rw [absSinFrequency j hj]
  ring

end

end OscillatingConformalTorus
