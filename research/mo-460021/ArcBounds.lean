import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

/-!
# Projection estimates for an ellipse inside the convex hull of an elliptic arc

Here a = sin²(α/2), d = sin α, and (u,v) is a first-quadrant unit covector.
The three alternatives count the turning points in the projected circular arc.
-/

namespace EllipticalArc

noncomputable section

def arcVariation (a d u v : ℝ) : ℝ :=
  if u < 1-2*a then 2*v*d else if u < -(1-2*a) then 4-2*v*d
  else 2*(1-u*(1-2*a))

theorem in_segment (a w h : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 1) (hw : -1 ≤ w)
    (unit : w^2+h^2=1) :
    1-2*a ≤ 1-a+a*w ∧ (1-a+a*w)^2+(Real.sqrt a*h)^2 ≤ 1 := by
  constructor
  · nlinarith only [mul_nonneg ha (show 0 ≤ 1+w by linarith)]
  · rw [mul_pow,Real.sq_sqrt ha]
    have hid : (1-a+a*w)^2+a*h^2 = 1-a*(1-a)*(1-w)^2 := by
      linear_combination a*unit
    rw [hid]
    nlinarith only [mul_nonneg (mul_nonneg ha (sub_nonneg.mpr ha')) (sq_nonneg (1-w))]

theorem projection_comparison (a d u v : ℝ) (ha : 0 < a) (ha' : a < 1)
    (hd : 0 ≤ d) (hu : 0 ≤ u) (hv : 0 ≤ v) (unit : u^2+v^2=1)
    (angle : d^2=4*a*(1-a)) :
    (arcVariation a d u v)^2 ≤ 16*(a^2*u^2+a*v^2) ∧
      (0 < v → (arcVariation a d u v)^2 < 16*(a^2*u^2+a*v^2)) := by
  have hu' : u ≤ 1 := by nlinarith [sq_nonneg v, sq_nonneg (u-1)]
  unfold arcVariation
  split
  · have eq : 16*(a^2*u^2+a*v^2)-(2*v*d)^2=16*a^2 := by
      linear_combination 16*a^2*unit - 4*v^2*angle
    have hp : 0 < a^2 := sq_pos_of_pos ha
    constructor <;> intros <;> linarith only [eq,hp]
  · split
    · rename_i h
      have hhalf : 1/2 < a := by linarith
      have hsq : u^2 ≤ (1-2*a)^2 := by
        nlinarith only [mul_nonneg (show 0 ≤ -(1-2*a)-u by linarith)
          (show 0 ≤ -(1-2*a)+u by linarith)]
      have hdv : d ≤ v := by
        by_contra! hbad
        have := mul_pos (sub_pos.mpr hbad) (show 0 < d+v by linarith)
        nlinarith only [this,angle,unit,hsq]
      have eq : 16*(a^2*u^2+a*v^2)-(4-2*v*d)^2=16*(a^2-1+v*d) := by
        linear_combination 16*a^2*unit - 4*v^2*angle
      have hp := mul_pos (sub_pos.mpr ha') (show 0 < 3*a-1 by linarith)
      have hmul := mul_nonneg (sub_nonneg.mpr hdv) hd
      constructor <;> intros <;> nlinarith only [eq,hp,hmul,angle]
    · rename_i h₂
      have eq : 16*(a^2*u^2+a*v^2)-(2*(1-u*(1-2*a)))^2 =
          4*(1-u)*(1+u-2*(1-2*a)) := by
        linear_combination 16*a*unit
      have hpos : 0 < 1+u-2*(1-2*a) := by linarith
      constructor
      · have := mul_nonneg (sub_nonneg.mpr hu') hpos.le
        linarith only [eq,this]
      · intro hv'
        have hu_lt : u < 1 := by
          by_contra! hb
          have hu_eq := le_antisymm hu' hb
          rw [hu_eq] at unit
          nlinarith [sq_pos_of_pos hv']
        have := mul_pos (sub_pos.mpr hu_lt) hpos
        linarith only [eq,this]

#print axioms in_segment
#print axioms projection_comparison

end
end EllipticalArc
