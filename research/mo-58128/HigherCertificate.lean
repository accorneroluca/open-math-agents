import Mathlib

/-!
# Exact scalar certificates for the weighted higher-clique bound

The parameter k is the number of base parts. The separate star bound is
proved uniformly for k≥4, including every small exceptional integer case.
-/

namespace HigherCliqueBound
noncomputable section

def slope (k : ℝ) : ℝ := 2*(3*k-2)/(k*(k-1)^2)
def limit (k : ℝ) : ℝ := (2*k-1)/(k^2*(k-1))

theorem nonstar_bound {k x : ℝ} (hk : 4 ≤ k) (hx : 1 < x) :
    (k-1)*(slope k/(2*x)-1/(x^2*(x-1))) ≤ limit k := by
  have h₁ : 0 < k := by linarith
  have h₂ : 0 < k-1 := by linarith
  have h₃ : 0 < x := by linarith
  have h₄ : 0 < x-1 := by linarith
  have hp : 0 < k^2*(k-1)*x^2*(x-1) := by positivity
  have hid : (limit k-(k-1)*(slope k/(2*x)-1/(x^2*(x-1))))*
      (k^2*(k-1)*x^2*(x-1)) = (x-k)^2*((2*k-1)*x+(k-1)^2) := by
    unfold limit slope
    field_simp
    ring
  apply sub_nonneg.mp
  apply (mul_nonneg_iff_of_pos_right hp).mp
  rw [hid]
  exact mul_nonneg (sq_nonneg _) (add_nonneg
    (mul_nonneg (by linarith) h₃.le) (sq_nonneg _))

private theorem star_coefficient {k : ℝ} (hk : 4 ≤ k) :
    k^3*(slope k)^2/(4*(k+2)^2) ≤ limit k := by
  have h₁ : 0 < k := by linarith
  have h₂ : 0 < k-1 := by linarith
  have h₃ : 0 < k+2 := by linarith
  have hp : 0 < k^2*(k-1)^4*(k+2)^2 := by positivity
  let t := k-4
  have ht : 0 ≤ t := by dsimp [t]; linarith
  have hid : (limit k-k^3*(slope k)^2/(4*(k+2)^2))*(k^2*(k-1)^4*(k+2)^2) =
      404+2376*t+2661*t^2+1295*t^3+321*t^4+40*t^5+2*t^6 := by
    unfold limit slope
    dsimp [t]
    field_simp
    ring
  apply sub_nonneg.mp
  apply (mul_nonneg_iff_of_pos_right hp).mp
  rw [hid]
  positivity

theorem star_bound {k j : ℝ} (hk : 4 ≤ k) (hj : 0 < j) (hjk : j ≤ k) :
    k*max 0 (slope k*j-1)/(j+Real.sqrt j)^2 ≤ limit k := by
  have hk₁ : 0 < k := by linarith
  have hk₂ : 0 < k+2 := by linarith
  have hL : 0 ≤ limit k :=
    div_nonneg (by linarith : 0 ≤ 2*k-1) (mul_nonneg (sq_nonneg k) (by linarith))
  rcases le_total (slope k*j-1) 0 with hz|hz
  · simpa [max_eq_left hz] using hL
  rw [max_eq_right hz]
  have hy := Real.sqrt_nonneg j
  have hy₂ := Real.sq_sqrt hj.le
  have h2y : 2*Real.sqrt j ≤ k := by nlinarith [sq_nonneg (Real.sqrt j-2)]
  have hlin : j*(k+2) ≤ k*(j+Real.sqrt j) := by
    nlinarith [mul_nonneg hy (sub_nonneg.mpr h2y)]
  have hsq := pow_le_pow_left₀ (mul_nonneg hj.le hk₂.le) hlin 2
  have ha : 4*(slope k*j-1) ≤ (slope k)^2*j^2 := by nlinarith [sq_nonneg (slope k*j-2)]
  have hb := mul_le_mul_of_nonneg_right ha (sq_nonneg (k+2))
  have hc := mul_le_mul_of_nonneg_left hsq (sq_nonneg (slope k))
  apply le_trans _ (star_coefficient hk)
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  nlinarith only [mul_le_mul_of_nonneg_left hb hk₁.le,mul_le_mul_of_nonneg_left hc hk₁.le]

theorem final_coefficient {k e q s : ℝ} (hk : 4 ≤ k)
    (density : e ≤ (k*(k-1)/2)/k^2) (cost : s ≤ limit k)
    (covered : e-q ≤ (1-slope k)*e+s) :
    e-q ≤ (k*(k-1)/2-1)/k^2 := by
  have hk₁ : 0 < k := by linarith
  have hk₂ : 0 < k-1 := by linarith
  have hpos : 0 ≤ 1-slope k := by
    unfold slope
    apply sub_nonneg.mpr
    apply (div_le_one (by positivity)).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr hk) (sq_nonneg (k-1)),sq_nonneg (k-2)]
  have he := mul_le_mul_of_nonneg_left density hpos
  have hi : (1-slope k)*((k*(k-1)/2)/k^2)+limit k = (k*(k-1)/2-1)/k^2 := by
    unfold slope limit
    field_simp
    ring
  linarith

end
end HigherCliqueBound
