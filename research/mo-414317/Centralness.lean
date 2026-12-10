import Mathlib

/-! Deterministic ingredients for planar area averages of the pointwise Minkowski
symmetry ratio: an inscribed homothet, exact triangle superlevels, and their integrals. -/

namespace Centralness

noncomputable section

open Set MeasureTheory

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- The images of all body points under reflection in `x` and dilation by `t`
must remain in the body. For `t ≥ 0` these are the chord-ratio superlevels. -/
def centers (K : Set E) (t : ℝ) : Set E := {x | ∀ y ∈ K, (1 + t) • x - t • y ∈ K}

/-- If the reflected body is contained in its `q`-fold dilation about zero,
the superlevel contains a homothet of scale `(1-q*t)/(1+t)` about zero. -/
theorem inner_homothet {K : Set E} (hK : Convex ℝ K) {q t : ℝ} (hq : 0 ≤ q)
    (ht : 0 ≤ t) (hqt : q * t ≤ 1) (href : ∀ y ∈ K, ∃ z ∈ K, -y = q • z)
    {k : E} (hk : k ∈ K) : ((1 - q * t) / (1 + t)) • k ∈ centers K t := by
  intro y hy
  obtain ⟨z, hz, heq⟩ := href y hy
  have hscale : (1 + t) * ((1 - q * t) / (1 + t)) = 1 - q * t := by
    field_simp [show 1 + t ≠ 0 by linarith]
  rw [smul_smul, hscale, sub_eq_add_neg, ← smul_neg, heq, smul_smul, mul_comm t q]
  exact hK hk hz (sub_nonneg.mpr hqt) (mul_nonneg hq ht) (by ring)

/-- The affine standard triangle in barycentric coordinates. -/
def triangle : Set (Fin 3 → ℝ) := {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i = 1}

/-- A triangle superlevel is exactly the triangle cut out by the three lower
barycentric bounds, including the point and empty degeneracies. -/
theorem triangle_centers {t : ℝ} (ht : 0 ≤ t) (x : Fin 3 → ℝ) :
    x ∈ centers triangle t ↔ (∀ i, t / (1 + t) ≤ x i) ∧ ∑ i, x i = 1 := by
  have hpos : 0 < 1 + t := by linarith
  let e (i j : Fin 3) : ℝ := if j = i then 1 else 0
  have he (i : Fin 3) : e i ∈ triangle := by
    constructor
    · intro j
      dsimp [e]
      split <;> norm_num
    · simp [e]
  constructor
  · intro hx
    constructor
    · intro i
      have h := (hx (e i) (he i)).1 i
      change 0 ≤ (1 + t) * x i - t * e i i at h
      simpa [e, div_le_iff₀ hpos, mul_comm, sub_nonneg] using h
    · have h := (hx (e 0) (he 0)).2
      change ∑ i, ((1 + t) * x i - t * e 0 i) = 1 at h
      rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, (he 0).2] at h
      apply (mul_left_cancel₀ hpos.ne' (b := ∑ i, x i) (c := 1))
      linarith only [h]
  · rintro ⟨hb, hs⟩ y hy
    constructor
    · intro i
      have yi : y i ≤ 1 := by
        rw [← hy.2]
        exact Finset.single_le_sum (fun j _ => hy.1 j) (Finset.mem_univ i)
      change 0 ≤ (1 + t) * x i - t * y i
      have hh := (div_le_iff₀ hpos).mp (hb i)
      nlinarith only [hh, mul_le_mul_of_nonneg_left yi ht]
    · change ∑ i, ((1 + t) * x i - t * y i) = 1
      rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hs, hy.2]
      ring

/-- For a body described by linear inequalities, the opposite supporting value
for each facet determines that facet's new offset in the superlevel. In a regular
odd polygon every opposite supporting value is the circumradius. -/
theorem facet_centers {ι : Type*} (f : ι → E →ₗ[ℝ] ℝ) (b R : ι → ℝ)
    (K : Set E) (hK : ∀ x, x ∈ K ↔ ∀ i, f i x ≤ b i)
    (hmin : ∀ i, ∃ y ∈ K, f i y = -R i)
    (hlower : ∀ i y, y ∈ K → -R i ≤ f i y)
    {t : ℝ} (ht : 0 ≤ t) (x : E) :
    x ∈ centers K t ↔ ∀ i, f i x ≤ (b i - t * R i) / (1 + t) := by
  have hpos : 0 < 1 + t := by linarith
  constructor
  · intro hx i
    obtain ⟨y, hy, hit⟩ := hmin i
    have h := (hK _).mp (hx y hy) i
    simp only [map_sub, map_smul, smul_eq_mul, hit] at h
    apply (le_div_iff₀ hpos).mpr
    nlinarith only [h]
  · intro hx y hy
    apply (hK _).mpr
    intro i
    simp only [map_sub, map_smul, smul_eq_mul]
    have h := (le_div_iff₀ hpos).mp (hx i)
    nlinarith only [h, mul_le_mul_of_nonneg_left (hlower i y hy) ht]

def areaProfile (q t : ℝ) : ℝ := ((1 - q * t) / (1 + t)) ^ 2

private def primitive (q t : ℝ) : ℝ :=
  q ^ 2 * t - 2 * q * (q + 1) * Real.log (1 + t) - (q + 1) ^ 2 / (1 + t)

/-- Integrating the complete planar homothetic area profile for any positive `q`. -/
theorem integral_profile {q : ℝ} (hq : 0 < q) :
    (∫ t in (0 : ℝ)..(1 / q), areaProfile q t) =
      2 * q + 1 - 2 * q * (q + 1) * Real.log (1 + 1 / q) := by
  have hx0 {x : ℝ} (hx : x ∈ uIcc 0 (1 / q)) : 0 ≤ x := by
    rw [uIcc_of_le (by positivity)] at hx
    exact hx.1
  have hd {x : ℝ} (hx : x ∈ uIcc 0 (1 / q)) :
      HasDerivAt (primitive q) (areaProfile q x) x := by
    have hn : 1 + x ≠ 0 := by linarith [hx0 hx]
    have hlin : HasDerivAt (fun z : ℝ => 1 + z) 1 x := by
      simpa using (hasDerivAt_id x).const_add (1 : ℝ)
    have h := (((hasDerivAt_id x).const_mul (q ^ 2)).sub
      ((hlin.log hn).const_mul (2 * q * (q + 1)))).sub
      ((hasDerivAt_const x ((q + 1) ^ 2)).div hlin hn)
    have heq : areaProfile q x = q ^ 2 * 1 - 2 * q * (q + 1) * (1 / (1 + x)) -
        (0 * (1 + x) - (q + 1) ^ 2 * 1) / (1 + x) ^ 2 := by
      unfold areaProfile
      field_simp [hn]
      ring
    rw [heq]
    exact h
  have hi : IntervalIntegrable (areaProfile q) volume 0 (1 / q) := by
    apply ContinuousOn.intervalIntegrable
    intro x hx
    unfold areaProfile
    fun_prop (disch := linarith [hx0 hx])
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => hd hx) hi]
  unfold primitive
  rw [add_zero, Real.log_one]
  have hp : q + 1 ≠ 0 := by linarith
  field_simp
  ring

theorem symmetric_average : (∫ t in (0 : ℝ)..1, areaProfile 1 t) = 3 - 4 * Real.log 2 := by
  convert integral_profile (q := 1) (by norm_num) using 1 <;> norm_num

theorem triangle_average : (∫ t in (0 : ℝ)..(1 / 2), areaProfile 2 t) =
    5 - 12 * Real.log (3 / 2) := by
  convert integral_profile (q := 2) (by norm_num) using 1
  norm_num

end

end Centralness
