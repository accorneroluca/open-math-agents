import Mathlib

/-! Positive row scaling and the sign estimate in the simple-spectrum reduction. -/
namespace ScalingRecognition
open Matrix Finset

def allPrincipalPositive {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ s : Finset (Fin n), 0 < (A.submatrix (fun i : s => i.val) (fun i : s => i.val)).det

theorem scaledPrincipal {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ)
    (s : Finset (Fin n)) :
    ((diagonal d * A).submatrix (fun i : s => i.val) (fun i : s => i.val)).det =
      (∏ i : s, d i) * (A.submatrix (fun i : s => i.val) (fun i : s => i.val)).det := by
  have h : (diagonal d * A).submatrix (fun i : s => i.val) (fun i : s => i.val) =
      diagonal (fun i : s => d i) * A.submatrix (fun i : s => i.val) (fun i : s => i.val) := by
    ext i j
    simp [diagonal_mul, submatrix_apply]
  rw [h, det_mul, det_diagonal]

theorem preservesP {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ)
    (hd : ∀ i, 0 < d i) : allPrincipalPositive (diagonal d * A) ↔ allPrincipalPositive A := by
  unfold allPrincipalPositive
  apply forall_congr'
  intro s
  rw [scaledPrincipal]
  exact mul_pos_iff_of_pos_left (prod_pos (fun i _ => hd i))

theorem exponentGap (k j : ℤ) :
    k*(k-1) - j*(j-1) - (k-j)*(2*j-1) = (k-j)^2 := by ring

theorem leadingSign {ι : Type*} (s : Finset ι) (a : ι → ℝ) (e : ι → ℕ)
    (u H Δ : ℝ) (hu : 0 ≤ u) (hu1 : u ≤ 1) (he : ∀ i ∈ s, 1 ≤ e i)
    (hH : ∑ i ∈ s, |a i| ≤ H) (hsize : u*H < 1) (hΔ : 1 ≤ Δ) :
    0 < Δ + ∑ i ∈ s, a i * u^(e i) := by
  have bound : |∑ i ∈ s, a i * u^(e i)| ≤ u*H := by
    calc
      _ ≤ ∑ i ∈ s, |a i * u^(e i)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i ∈ s, |a i| * u := by
        apply sum_le_sum
        intro i hi
        rw [abs_mul, abs_of_nonneg (pow_nonneg hu _)]
        apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
        simpa using pow_le_pow_of_le_one hu hu1 (he i hi)
      _ = (∑ i ∈ s, |a i|) * u := (sum_mul ..).symm
      _ ≤ u*H := by rw [mul_comm u H]; exact mul_le_mul_of_nonneg_right hH hu
  linarith [(abs_le.mp bound).1]

end ScalingRecognition
