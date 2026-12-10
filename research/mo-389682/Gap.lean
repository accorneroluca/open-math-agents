import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A deterministic second-order error estimate for the Hermitian dilation of a
rank-one rectangular spike. The probabilistic edge and central limit theorems are
inputs to the accompanying mathematical argument. -/

namespace BernoulliGap

open scoped InnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- In the complement of the positive spike, `h` is the action of the unperturbed
compression on the eigenvector component `z`, and `e` is the compressed noise
applied to `z`. The off-diagonal coupling `y` is orthogonal to the negative spike.
Normalize the positive spike component of the eigenvector to one. The two block
eigenvalue equations then give the displayed cubic error for the squared eigenvalue. -/
theorem squared_spike_error {s t l a : ℝ} {y z h e : E}
    (ht : 0 ≤ t) (hgap : 4 * t ≤ s) (hweyl : |l - s| ≤ t) (ha : |a| ≤ t)
    (hy : ‖y‖ ≤ t) (he : ‖e‖ ≤ t * ‖z‖) (hneg : ⟪z, h⟫_ℝ ≤ 0)
    (horth : ⟪y, h⟫_ℝ = 0) (hblock : l • z = y + h + e)
    (hscalar : l = s + a + ⟪y, z⟫_ℝ) :
    s * |l ^ 2 - (s + a) ^ 2 - 2 * ‖y‖ ^ 2| ≤ 12 * t ^ 3 := by
  have hs : 0 ≤ s := by linarith
  have hls := (abs_le.mp hweyl).1
  have hz : s * ‖z‖ ≤ 2 * t := by
    by_cases hz0 : ‖z‖ = 0
    · rw [hz0, mul_zero]
      linarith
    have hpos := lt_of_le_of_ne (norm_nonneg z) (Ne.symm hz0)
    have energy := congrArg (fun w : E => ⟪z, w⟫_ℝ) hblock
    simp only [real_inner_smul_right, real_inner_self_eq_norm_sq, inner_add_right] at energy
    have h1 := (real_inner_le_norm z y).trans
      (mul_le_mul_of_nonneg_left hy (norm_nonneg z))
    have h2 := (real_inner_le_norm z e).trans
      (mul_le_mul_of_nonneg_left he (norm_nonneg z))
    have hprod : ((l - t) * ‖z‖) * ‖z‖ ≤ t * ‖z‖ := by nlinarith only [energy, hneg, h1, h2]
    have hsum := (le_of_mul_le_mul_right hprod hpos)
    have high : s ≤ 2 * (l - t) := by linarith
    nlinarith only [hsum, mul_le_mul_of_nonneg_right high (norm_nonneg z)]
  have hr : |⟪y, z⟫_ℝ| ≤ t * ‖z‖ :=
    (abs_real_inner_le_norm y z).trans (mul_le_mul_of_nonneg_right hy (norm_nonneg z))
  have hp : |⟪y, e⟫_ℝ| ≤ t * (t * ‖z‖) :=
    (abs_real_inner_le_norm y e).trans (mul_le_mul hy he (norm_nonneg _) ht)
  have projected := congrArg (fun w : E => ⟪y, w⟫_ℝ) hblock
  simp only [real_inner_smul_right, inner_add_right, real_inner_self_eq_norm_sq,
    horth, add_zero] at projected
  have herr : |s * ⟪y, z⟫_ℝ - ‖y‖ ^ 2| ≤ 2 * t ^ 2 * ‖z‖ := calc
    |s * ⟪y, z⟫_ℝ - ‖y‖ ^ 2| = |(s - l) * ⟪y, z⟫_ℝ + ⟪y, e⟫_ℝ| :=
      congrArg abs (by linarith only [projected])
    _ ≤ |s - l| * |⟪y, z⟫_ℝ| + |⟪y, e⟫_ℝ| := by
      simpa only [abs_mul] using (abs_add_le ((s - l) * ⟪y, z⟫_ℝ) ⟪y, e⟫_ℝ)
    _ ≤ t * (t * ‖z‖) + t * (t * ‖z‖) := add_le_add
      (mul_le_mul ((abs_sub_comm _ _).trans_le hweyl) hr (abs_nonneg _) ht) hp
    _ = _ := by ring
  have hside : |(l - s) + a| ≤ 2 * t :=
    (abs_add_le _ _).trans (by linarith [hweyl, ha])
  have halg : l ^ 2 - (s + a) ^ 2 - 2 * ‖y‖ ^ 2 =
      ((l - s) + a) * ⟪y, z⟫_ℝ + 2 * (s * ⟪y, z⟫_ℝ - ‖y‖ ^ 2) := by
    rw [hscalar]
    ring
  have habs : |l ^ 2 - (s + a) ^ 2 - 2 * ‖y‖ ^ 2| ≤ 6 * t ^ 2 * ‖z‖ := calc
    _ ≤ |(l - s) + a| * |⟪y, z⟫_ℝ| + 2 * |s * ⟪y, z⟫_ℝ - ‖y‖ ^ 2| := by
      rw [halg]
      calc
        _ ≤ |((l - s) + a) * ⟪y, z⟫_ℝ| + |2 * (s * ⟪y, z⟫_ℝ - ‖y‖ ^ 2)| := abs_add_le _ _
        _ = _ := by rw [abs_mul, abs_mul (2 : ℝ), abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
    _ ≤ (2 * t) * (t * ‖z‖) + 2 * (2 * t ^ 2 * ‖z‖) := add_le_add
      (mul_le_mul hside hr (abs_nonneg _) (by linarith)) (by linarith only [herr])
    _ = _ := by ring
  calc
    _ ≤ s * (6 * t ^ 2 * ‖z‖) := mul_le_mul_of_nonneg_left habs hs
    _ = (6 * t ^ 2) * (s * ‖z‖) := by ring
    _ ≤ (6 * t ^ 2) * (2 * t) := mul_le_mul_of_nonneg_left hz (by positivity)
    _ = _ := by ring

/-- Transfer errors for the two eigenvalues to the centered top gap. The parameters
`u` and `v` denote the square roots of the two dimensions. -/
theorem centered_gap_bound {p variance u v a top bulk rTop rBulk : ℝ}
    (hTop : |top - ((p * u * v) ^ 2 + 2 * p * u * v * a + variance * (u ^ 2 + v ^ 2))| ≤ rTop)
    (hBulk : |bulk - variance * (u + v) ^ 2| ≤ rBulk) :
    |(top - bulk) - (p * u * v) ^ 2 + 2 * variance * u * v - 2 * p * u * v * a| ≤ rTop + rBulk := by
  have hid : (top - bulk) - (p * u * v) ^ 2 + 2 * variance * u * v - 2 * p * u * v * a =
      (top - ((p * u * v) ^ 2 + 2 * p * u * v * a + variance * (u ^ 2 + v ^ 2))) - (bulk - variance * (u + v) ^ 2) := by ring
  rw [hid]
  exact (abs_sub _ _).trans (add_le_add hTop hBulk)

end BernoulliGap
