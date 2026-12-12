import Mathlib

/-! A coordinate certificate for the forbidden cone in the pentagon-packing proof.
The first edge starts at the origin with slope s. The second starts at (x,-y)
with horizontal displacement t per unit vertical displacement. The constructed
intersection lies inside edges extending more than 1/2 in their main directions. -/

namespace PentagonPacking

theorem crossing_in_open_edges (s t x y : ℝ)
    (hs : |s| ≤ 1 / 4) (ht : |t| ≤ 1 / 4)
    (hx : 0 < x) (hy : 0 < y)
    (hx' : x < 1 / 4) (hy' : y < 1 / 4)
    (hxy : x ≤ 2 * y) (hyx : y ≤ 2 * x) :
    ∃ a b : ℝ, 0 < a ∧ a < 1 / 2 ∧ 0 < b ∧ b < 1 / 2 ∧
      a = x + t * b ∧ s * a = -y + b := by
  have hst : |s * t| ≤ (1 / 4 : ℝ) * (1 / 4) := by
    rw [abs_mul]
    exact mul_le_mul hs ht (abs_nonneg _) (by norm_num)
  have hsx : |s * x| ≤ (1 / 4 : ℝ) * x := by
    rw [abs_mul, abs_of_pos hx]
    exact mul_le_mul_of_nonneg_right hs hx.le
  have hty : |t * y| ≤ (1 / 4 : ℝ) * y := by
    rw [abs_mul, abs_of_pos hy]
    exact mul_le_mul_of_nonneg_right ht hy.le
  obtain ⟨_, hst'⟩ := abs_le.mp hst
  obtain ⟨hsx₁, hsx₂⟩ := abs_le.mp hsx
  obtain ⟨hty₁, hty₂⟩ := abs_le.mp hty
  have hd : 0 < 1 - s * t := by linarith
  have equations (d : ℝ) (hd₀ : d ≠ 0) (hdv : d = 1 - s * t) :
      (x + t * y) / d = x + t * ((y + s * x) / d) ∧
      s * ((x + t * y) / d) = -y + (y + s * x) / d := by
    constructor <;> field_simp [hd₀] <;> rw [hdv] <;> ring
  refine ⟨(x + t * y) / (1 - s * t), (y + s * x) / (1 - s * t),
    div_pos (by linarith) hd, (div_lt_iff₀ hd).mpr (by linarith),
    div_pos (by linarith) hd, (div_lt_iff₀ hd).mpr (by linarith),
    equations _ hd.ne' rfl⟩

theorem model_area_bounds {e : ℝ} (he : 0 < e) (hsmall : e ≤ 1 / 4) :
    e ^ 2 / 2 ≤ (e ^ 2 + 2 * e ^ 3 - e ^ 6) / 2 ∧
    (e ^ 2 + 2 * e ^ 3 - e ^ 6) / 2 ≤ e ^ 2 := by
  have hone : e ≤ 1 := by linarith
  have hthree : e ^ 3 ≤ 1 := by simpa using pow_le_pow_left₀ he.le hone 3
  have hpos : 0 < e ^ 3 := by positivity
  constructor
  · nlinarith [mul_nonneg hpos.le (sub_nonneg.mpr hthree)]
  · nlinarith [mul_nonneg (sq_nonneg e) (sub_nonneg.mpr hsmall), sq_nonneg (e ^ 3)]

/-- Count marked corners using their normalized projections on an interval.
The floor of the projection is an injective map into the available unit bins. -/
theorem card_bound_of_separated_projections {α : Type*} (S : Finset α)
    (projection : α → ℝ) (N : ℕ)
    (hpos : ∀ i ∈ S, 0 ≤ projection i)
    (hbound : ∀ i ∈ S, projection i < N)
    (hsep : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → 1 ≤ |projection i - projection j|) :
    S.card ≤ N := by
  classical
  let index := fun i => ⌊projection i⌋₊
  have maps : Set.MapsTo index (S : Set α) (Finset.range N : Set ℕ) := by
    intro i hi
    exact Finset.mem_range.mpr ((Nat.floor_lt (hpos i hi)).mpr (hbound i hi))
  have inj : (S : Set α).InjOn index := by
    intro i hi j hj heq
    change ⌊projection i⌋₊ = ⌊projection j⌋₊ at heq
    have il := Nat.floor_le (hpos i hi)
    have iu := Nat.lt_floor_add_one (projection i)
    have jl := Nat.floor_le (hpos j hj)
    have ju := Nat.lt_floor_add_one (projection j)
    rw [← heq] at jl ju
    by_contra hne
    have hlt : |projection i - projection j| < 1 := abs_lt.mpr ⟨by linarith, by linarith⟩
    exact (not_lt_of_ge (hsep i hi j hj hne)) hlt
  simpa using Finset.card_le_card_of_injOn index maps inj

/-- Positivity for individual shapes and arbitrarily small packing densities
give the claimed greatest lower bound and rule out any minimizing shape. -/
theorem infimum_and_nonattainment {Shape : Type*} (eligible : Shape → Prop)
    (density : Shape → ENNReal)
    (positive : ∀ P, eligible P → 0 < density P)
    (small : ∀ ε, 0 < ε → ∃ P, eligible P ∧ density P < ε) :
    IsGLB {d | ∃ P, eligible P ∧ density P = d} 0 ∧
      ¬∃ P, eligible P ∧ ∀ Q, eligible Q → density P ≤ density Q := by
  constructor
  · refine ⟨fun _ _ => bot_le, ?_⟩
    intro a ha
    by_contra hn
    obtain ⟨P, hP, hlt⟩ := small a (lt_of_not_ge hn)
    exact (not_lt_of_ge (ha (show density P ∈ {d | ∃ Q, eligible Q ∧ density Q = d}
      from ⟨P, hP, rfl⟩))) hlt
  · rintro ⟨P, hP, hmin⟩
    obtain ⟨Q, hQ, hlt⟩ := small (density P) (positive P hP)
    exact (not_lt_of_ge (hmin Q hQ)) hlt

end PentagonPacking
