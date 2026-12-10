import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

/-!
# The spherical metric of the three order-two cone orbifold

On the unit sphere the four entries in `peak` are the dot products with the
orbit of the second point under the coordinate half-turns. The quotient angle
is the arccosine of their maximum.
-/

namespace OctantMetric

def peak (a b c : ℝ) : ℝ :=
  max (max (a+b+c) (a-b-c)) (max (-a+b-c) (-a-b+c))

private theorem dot_le (a b c : ℝ) :
    a+b+c ≤ peak a b c ∧ a-b-c ≤ peak a b c ∧
    -a+b-c ≤ peak a b c ∧ -a-b+c ≤ peak a b c := by
  unfold peak
  exact ⟨le_max_of_le_left (le_max_left ..), le_max_of_le_left (le_max_right ..),
    le_max_of_le_right (le_max_left ..), le_max_of_le_right (le_max_right ..)⟩

theorem peak_nonneg (a b c : ℝ) : 0 ≤ peak a b c := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := dot_le a b c
  linarith

theorem peak_eq_zero (a b c : ℝ) : peak a b c = 0 ↔ a=0 ∧ b=0 ∧ c=0 := by
  constructor
  · intro h
    obtain ⟨h₁,h₂,h₃,h₄⟩ := dot_le a b c
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl,rfl,rfl⟩
    norm_num [peak]

/-- The four sign patterns are the vertices of a regular tetrahedron. -/
theorem sum_squares_le (a b c : ℝ) : a^2+b^2+c^2 ≤ 3*(peak a b c)^2 := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := dot_le a b c
  have t₁ := sub_nonneg.mpr h₁
  have t₂ := sub_nonneg.mpr h₂
  have t₃ := sub_nonneg.mpr h₃
  have t₄ := sub_nonneg.mpr h₄
  nlinarith only [mul_nonneg t₁ t₂, mul_nonneg t₁ t₃, mul_nonneg t₁ t₄,
    mul_nonneg t₂ t₃, mul_nonneg t₂ t₄, mul_nonneg t₃ t₄]

noncomputable def orbitAngle (x y : Fin 3 → ℝ) : ℝ :=
  Real.arccos (peak (x 0*y 0) (x 1*y 1) (x 2*y 2))

theorem orbitAngle_le (x y : Fin 3 → ℝ) : orbitAngle x y ≤ Real.pi/2 :=
  Real.arccos_le_pi_div_two.mpr (peak_nonneg ..)

theorem orbitAngle_eq (x y : Fin 3 → ℝ) :
    orbitAngle x y = Real.pi/2 ↔ ∀ i, x i=0 ∨ y i=0 := by
  rw [orbitAngle, Real.arccos_eq_pi_div_two, peak_eq_zero]
  simp only [mul_eq_zero]
  constructor
  · rintro ⟨h₀,h₁,h₂⟩ i
    fin_cases i <;> assumption
  · intro h
    exact ⟨h 0,h 1,h 2⟩

theorem coordinate_distance : orbitAngle ![1,0,0] ![0,1,0] = Real.pi/2 := by
  apply (orbitAngle_eq ..).mpr
  intro i
  fin_cases i <;> simp

noncomputable def center : Fin 3 → ℝ := fun _ => 1 / Real.sqrt 3

/-- Every point on the unit sphere is within the claimed radius of the
positive octant center. -/
theorem center_bound (y : Fin 3 → ℝ) (hy : y 0^2 + y 1^2 + y 2^2 = 1) :
    orbitAngle center y ≤ Real.arccos (1/3) := by
  apply Real.arccos_le_arccos
  change 1/3 ≤ peak (1 / Real.sqrt 3 * y 0) (1 / Real.sqrt 3 * y 1)
    (1 / Real.sqrt 3 * y 2)
  let a := 1 / Real.sqrt 3 * y 0
  let b := 1 / Real.sqrt 3 * y 1
  let c := 1 / Real.sqrt 3 * y 2
  have root : (Real.sqrt 3)^2 = 3 := Real.sq_sqrt (by norm_num)
  have sum : a^2+b^2+c^2 = 1/3 := by
    dsimp [a,b,c]
    simp only [mul_pow, div_pow, one_pow, root]
    linarith
  have bound := sum_squares_le a b c
  have nn := peak_nonneg a b c
  change 1/3 ≤ peak a b c
  nlinarith

theorem center_antipode : orbitAngle center (-center) = Real.arccos (1/3) := by
  have root : (Real.sqrt 3)^2 = 3 := Real.sq_sqrt (by norm_num)
  have h : (1 / Real.sqrt 3) * -(1 / Real.sqrt 3) = -(1/3) := by
    rw [mul_neg, ← sq, div_pow, one_pow, root]
  change Real.arccos (peak (1/Real.sqrt 3 * -(1/Real.sqrt 3))
    (1/Real.sqrt 3 * -(1/Real.sqrt 3)) (1/Real.sqrt 3 * -(1/Real.sqrt 3))) = _
  rw [h]
  norm_num [peak]

/-- Stereographic parameter on the quotient by z ↦ -z and z ↦ 1/z. -/
noncomputable def parameter (z : ℂ) : ℂ := (z^2 + 1/z^2) / 2

theorem branch_factors {z : ℂ} (hz : z ≠ 0) :
    parameter z - 1 = (z^2-1)^2 / (2*z^2) ∧
    parameter z + 1 = (z^2+1)^2 / (2*z^2) := by
  constructor <;> unfold parameter <;> field_simp [hz] <;> ring

theorem slope_factor {z : ℂ} (hz : z ≠ 0) :
    (z-1/z^3)^2 = 4*(parameter z ^ 2 - 1)/z^2 := by
  unfold parameter
  field_simp [hz]
  ring

end OctantMetric
