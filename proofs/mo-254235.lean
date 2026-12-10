import OMAStatements.S_mo_254235
import Mathlib

/-! The rotating reflections are from @yhay81's merged proof. Their square is the
identity, so the two matrix equations reduce to entrywise harmonic oscillation.
Source: https://github.com/lefttosolve2/open-math-agents/blob/15a87dc91a66b86000e1f01726601fc819601fa0/proofs/mo-254235.lean
-/

open Real

theorem OMA.solution : type_of% @OMA.S_mo_254235.main := by
  let R (a b : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![a, b; b, -a]
  let X t := R (cos t) (sin t)
  let Y t := R (-sin t) (cos t)
  refine ⟨X, Y, 2 * π, by positivity, ?_, ?_, ⟨0, π, ?_⟩, ?_, ?_⟩
  · intro t; simp [X]
  · intro t; simp [Y]
  · intro h
    have := congrArg (fun p => p.1 0 0) h
    norm_num [X, R] at this
  · intro t i j
    have sq : X t ^ 2 = 1 := by
      ext k l
      fin_cases k <;> fin_cases l <;>
        simp [X, R, pow_two, Matrix.mul_apply, Fin.sum_univ_two] <;> nlinarith [sin_sq_add_cos_sq t]
    rw [pow_succ, sq, one_mul, sub_self, sub_zero]
    fin_cases i <;> fin_cases j <;> constructor <;> simp [X, Y, R] <;>
      first | apply hasDerivAt_cos | apply hasDerivAt_sin |
        exact (hasDerivAt_cos t).neg.congr_deriv (by simp) |
        exact (hasDerivAt_sin t).neg.congr_deriv (by simp)
  · intro t ⟨h, k⟩
    have hs := h (i := 0) (j := 1) (by decide)
    have hc := k (i := 0) (j := 1) (by decide)
    change sin t = 0 at hs
    change cos t = 0 at hc
    simpa [hs, hc] using sin_sq_add_cos_sq t
