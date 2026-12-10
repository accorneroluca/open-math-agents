import Mathlib

/-! The contact-grid mass in the even-degree case of MO 417353. -/
namespace TriangleMajorant

private theorem halfSum (m : ℕ) :
    (∑ j ∈ Finset.range m, ((j : ℝ) + 1 / 2)) = (m : ℝ)^2 / 2 := by
  induction m with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

theorem contactValue (m j : ℕ) :
    |((m : ℝ) - j) / (2 * m + 1) - 1 / 2| =
      ((j : ℝ) + 1 / 2) / (2 * m + 1) := by
  have hM : 0 < 2 * (m : ℝ) + 1 := by positivity
  have h : ((m : ℝ) - j) / (2 * m + 1) ≤ 1 / 2 := by
    rw [div_le_iff₀ hM]
    have hj0 : 0 ≤ (j : ℝ) := by positivity
    linarith
  rw [abs_of_nonpos (sub_nonpos.mpr h)]
  field_simp
  ring

noncomputable def gridMean (m : ℕ) (endpoint : ℝ) (atPair : ℕ → ℝ) : ℝ :=
  (endpoint + 2 * ∑ j ∈ Finset.range m, atPair j) / (2 * m + 1)

theorem targetMean (m : ℕ) :
    gridMean m (1 / 2) (fun j => ((j : ℝ) + 1 / 2) / (2 * m + 1)) =
      1 / 4 + 1 / (4 * (2 * (m : ℝ) + 1)^2) := by
  unfold gridMean
  rw [← Finset.sum_div, halfSum]
  have hM : 0 < 2 * (m : ℝ) + 1 := by positivity
  field_simp
  ring

theorem lowerBound (m : ℕ) (endpoint : ℝ) (atPair : ℕ → ℝ)
    (hend : 1 / 2 ≤ endpoint)
    (hpairs : ∀ j ∈ Finset.range m, ((j : ℝ) + 1 / 2) / (2 * m + 1) ≤ atPair j) :
    1 / 4 + 1 / (4 * (2 * (m : ℝ) + 1)^2) ≤ gridMean m endpoint atPair := by
  rw [← targetMean]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact add_le_add hend (mul_le_mul_of_nonneg_left (Finset.sum_le_sum hpairs) (by norm_num))

end TriangleMajorant
