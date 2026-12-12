import Mathlib.Analysis.SpecialFunctions.Arcosh
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic

/-!
# Certificates for hyperbolic polygon area allocation

The perimeter is written in terms of polygon area in curvature -1.
-/

namespace HyperbolicAllocation

open Real

noncomputable section

def perimeter (m : ℕ) (a : ℝ) : ℝ :=
  2 * m * arcosh (cos (π / m) / cos ((a + 2 * π) / (2 * m)))

theorem quadratic_of_common_derivative {t w l : ℝ}
    (hw : 0 < w) (hwt : w < t)
    (derivative : l ^ 2 = t * (1 - w) / (w * (t - w))) :
    l ^ 2 * w ^ 2 - t * (l ^ 2 + 1) * w + t = 0 := by
  have h := (eq_div_iff (mul_pos hw (sub_pos.mpr hwt)).ne').mp derivative
  linarith only [h]

theorem paired_root_products {t l x y : ℝ} (hl : 0 < l) (hxy : x ≠ y)
    (hx : l^2*x^2 - t*(l^2+1)*x + t = 0)
    (hy : l^2*y^2 - t*(l^2+1)*y + t = 0) :
    x*y=t/l^2 ∧ (1-x)*(1-y)=1-t := by
  have hf : (x-y)*(l^2*(x+y)-t*(l^2+1))=0 := by linear_combination hx-hy
  have hs := (mul_eq_zero.mp hf).resolve_left (sub_ne_zero.mpr hxy)
  have hp : x*y*l^2=t := by linear_combination x*hs-hx
  constructor
  · exact (eq_div_iff (pow_ne_zero 2 hl.ne')).mpr hp
  · apply (mul_left_inj' (pow_ne_zero 2 hl.ne') : _).mp
    linear_combination hp-hs

private theorem twice_arcosh {x : ℝ} (hx : 1 ≤ x) :
    arcosh (2*x^2-1) = 2*arcosh x := by
  have h : cosh (2*arcosh x) = 2*x^2-1 := by
    rw [cosh_two_mul, sinh_sq, cosh_arcosh hx]
    ring
  rw [← h, arcosh_cosh (by linarith [arcosh_nonneg hx])]

theorem octagon_tie : perimeter 8 (4*π) = 2*perimeter 8 (2*π) := by
  have hp := Real.pi_pos
  set c := cos (π/8)
  set d := cos (π/4)
  have hc : 0 < c := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hd : 0 < d := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hdc : d ≤ c := cos_le_cos_of_nonneg_of_le_pi (by linarith)
    (by linarith) (by linarith)
  have hdouble : d=2*c^2-1 := by
    dsimp [c,d]
    rw [show π/4=2*(π/8) by ring, cos_two_mul]
  have hdsq : d^2=1/2 := by
    dsimp [d]
    rw [cos_pi_div_four]
    nlinarith [sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)]
  have htriple : cos (3*π/8) = c*(4*c^2-3) := by
    rw [show 3*π/8=3*(π/8) by ring, cos_three_mul]
    dsimp [c]
    ring
  have hnonzero : 4*c^2-3 ≠ 0 := by
    intro h
    have hpos : 0 < cos (3*π/8) := cos_pos_of_mem_Ioo ⟨by linarith,by linarith⟩
    rw [htriple,h,mul_zero] at hpos
    exact (lt_irrefl _ hpos)
  have hprod : (4*c^2-3)*(4*c^2-1)=1 := by
    rw [hdouble] at hdsq
    nlinarith only [hdsq]
  have harg : c/cos (3*π/8) = 2*(c/d)^2-1 := by
    rw [htriple]
    have hcanc : c/(c*(4*c^2-3))=1/(4*c^2-3) := by field_simp
    rw [hcanc,div_pow,hdsq]
    field_simp
    nlinarith only [hprod]
  have harr := twice_arcosh ((one_le_div hd).mpr hdc)
  unfold perimeter
  norm_num only [Nat.cast_ofNat]
  rw [show (4*π+2*π)/16=3*π/8 by ring,
      show (2*π+2*π)/16=π/4 by ring]
  change 16*arcosh (c/cos (3*π/8)) = 2*(16*arcosh (c/d))
  rw [harg,harr]
  ring

#print axioms quadratic_of_common_derivative
#print axioms paired_root_products
#print axioms octagon_tie

end
end HyperbolicAllocation
