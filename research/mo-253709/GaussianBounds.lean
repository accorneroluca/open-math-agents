import Mathlib

/-!
# Deterministic estimates for nonlinear Gaussian bilinear forms

The derivative retains the individual actions of the matrix and its adjoint.
The finite-sum lemmas treat the envelope and repeated-row sign example.
-/

open scoped InnerProductSpace InnerProduct

namespace GaussianBounds

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]

theorem derivative_formula (A : F →L[ℝ] E) {f : E → F} {x : E} {J : E →L[ℝ] F}
    (hf : HasFDerivAt f J x) (u : E) :
    (fderiv ℝ (fun z => ⟪z, A (f z)⟫_ℝ) x) u =
      ⟪u, A (f x) + (J†) ((A†) x)⟫_ℝ := by
  have h := (hasFDerivAt_id x).inner ℝ (A.hasFDerivAt.comp x hf)
  have eq := congrArg (fun D : E →L[ℝ] ℝ => D u) h.fderiv
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.prod_apply,
    ContinuousLinearMap.id_apply, fderivInnerCLM_apply, Function.comp_apply, id_eq] at eq
  rw [inner_add_right, J.adjoint_inner_right, A.adjoint_inner_right,
    real_inner_comm x (A (J u))]
  simpa [add_comm] using eq

theorem gradient_bound (A : F →L[ℝ] E) (J : E →L[ℝ] F) (x : E) (v : F)
    {L : ℝ} (hJ : ‖J‖ ≤ L) :
    ‖A v + (J†) ((A†) x)‖ ≤ ‖A v‖ + L * ‖(A†) x‖ := by
  calc
    _ ≤ ‖A v‖ + ‖(J†) ((A†) x)‖ := norm_add_le ..
    _ ≤ ‖A v‖ + ‖J†‖ * ‖(A†) x‖ :=
      add_le_add (le_refl ‖A v‖) ((J†).le_opNorm ((A†) x))
    _ ≤ _ := by
      rw [ContinuousLinearMap.adjoint.norm_map]
      exact add_le_add (le_refl ‖A v‖)
        (mul_le_mul_of_nonneg_right hJ (norm_nonneg ((A†) x)))

theorem sign_envelope {m : ℕ} (a s : Fin m → ℝ) (hs : ∀ j, |s j| ≤ 1) :
    |∑ j, a j * s j| ≤ ∑ j, |a j| := by
  calc
    _ ≤ ∑ j, |a j * s j| := Finset.abs_sum_le_sum_abs ..
    _ ≤ _ := Finset.sum_le_sum fun j _ => by
      rw [abs_mul]
      simpa using mul_le_mul_of_nonneg_left (hs j) (abs_nonneg (a j))

theorem repeated_column {m : ℕ} (hm : 0 < m) (z s : ℝ) :
    (∑ _j : Fin m, (z / Real.sqrt m) * s) = Real.sqrt m * z * s := by
  have hpos : 0 < Real.sqrt (m : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hm)
  have hsq := Real.sq_sqrt (show (0 : ℝ) ≤ m by positivity)
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  field_simp
  nlinarith only [congrArg (fun t : ℝ => t*z*s) hsq]

end GaussianBounds
