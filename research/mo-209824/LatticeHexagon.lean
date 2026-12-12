import Mathlib

/-! A finite obstruction to lattice parallelograms enclosing a six-point set.
All the numerical tests reduce in Lean's kernel. -/

namespace LatticeHexagon

abbrev Point := ℤ × ℤ

def cross (u v : Point) : ℤ := u.1*v.2-u.2*v.1

def vertices : List Point := [(6,1),(0,8),(1,8),(8,7),(8,6),(7,0)]

def upperHalf (z : Point) : Prop := 0 < z.2 ∨ (z.2 = 0 ∧ 0 < z.1)

/-- In positive determinant orientation these inequalities express that all
six points lie in the closed parallelogram with the given origin and sides. -/
def covers (o u v : Point) : Prop :=
  ∀ p ∈ vertices, cross u o ≤ cross u p ∧ cross u p ≤ cross u o + cross u v ∧
    cross o v ≤ cross p v ∧ cross p v ≤ cross o v + cross u v

private structure Side where
  z : Point
  lo : ℤ
  hi : ℤ
  deriving DecidableEq

private def side (z : Point) : Side :=
  let t1 := cross z (6,1)
  let t2 := cross z (0,8)
  let t3 := cross z (1,8)
  let t4 := cross z (8,7)
  let t5 := cross z (8,6)
  let t6 := cross z (7,0)
  ⟨z, min t1 (min t2 (min t3 (min t4 (min t5 t6)))),
      max t1 (max t2 (max t3 (max t4 (max t5 t6))))⟩

private def interval (a b : ℤ) : List ℤ :=
  (List.range (b-a+1).toNat).map (fun i : ℕ => a+(i : ℤ))

private theorem mem_interval {a b x : ℤ} (ha : a ≤ x) (hb : x ≤ b) :
    x ∈ interval a b := by
  apply List.mem_map.mpr
  refine ⟨(x-a).toNat, List.mem_range.mpr ?_, ?_⟩ <;> omega

private def candidates : List Side :=
  ((interval (-16) 16).flatMap fun x => (interval 0 9).map fun y => side (x,y)).filter
    fun s => decide (s.hi-s.lo ≤ 63)

private def passes (u v : Side) : Bool :=
  let n := cross u.z v.z
  if n ≤ 0 ∨ 63 < n ∨ n < u.hi-u.lo ∨ n < v.hi-v.lo then true else
    (interval (u.hi-n) u.lo).all fun b =>
      (interval (-v.lo-n) (-v.hi)).all fun c =>
        decide ((c*u.z.1+b*v.z.1)%n ≠ 0 ∨ (c*u.z.2+b*v.z.2)%n ≠ 0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem table :
    candidates.all (fun u => candidates.all fun v => passes u v) = true := by
  decide +kernel

private theorem candidate {z : Point} (hx : -16 ≤ z.1 ∧ z.1 ≤ 16)
    (hy : 0 ≤ z.2 ∧ z.2 ≤ 9) (hw : (side z).hi-(side z).lo ≤ 63) : side z ∈ candidates := by
  apply List.mem_filter.mpr
  refine ⟨?_, decide_eq_true hw⟩
  apply List.mem_flatMap.mpr
  refine ⟨z.1, mem_interval hx.1 hx.2, ?_⟩
  exact List.mem_map.mpr ⟨z.2, mem_interval hy.1 hy.2, by rfl⟩

private theorem coords {z : Point} (hh : upperHalf z) {n : ℤ} (hn : n ≤ 63)
    (h1 : -n ≤ z.1+8*z.2 ∧ z.1+8*z.2 ≤ n)
    (h2 : -n ≤ 8*z.1+7*z.2 ∧ 8*z.1+7*z.2 ≤ n) :
    -16 ≤ z.1 ∧ z.1 ≤ 16 ∧ 0 ≤ z.2 ∧ z.2 ≤ 9 := by
  have : 0 ≤ z.2 := by rcases hh with h | h <;> omega
  omega

set_option maxHeartbeats 1000000 in
theorem min_area {o u v : Point} (hu : upperHalf u) (hv : upperHalf v)
    (hpos : 0 < cross u v) (hc : covers o u v) : 64 ≤ cross u v := by
  by_contra! hsmall
  let n := cross u v
  have hn : n ≤ 63 := by omega
  have H (p : Point) (hp : p ∈ vertices) := hc p hp
  have h₁ := H (6,1) (by decide)
  have h₂ := H (0,8) (by decide)
  have h₃ := H (1,8) (by decide)
  have h₄ := H (8,7) (by decide)
  have h₅ := H (8,6) (by decide)
  have h₆ := H (7,0) (by decide)
  change cross u o ≤ _ ∧ _ ≤ cross u o + n ∧ cross o v ≤ _ ∧ _ ≤ cross o v + n at h₁ h₂ h₃ h₄ h₅ h₆
  have reverseCross (p q : Point) : cross p q = -cross q p := by simp only [cross]; ring
  rw [reverseCross (6,1) v] at h₁
  rw [reverseCross (0,8) v] at h₂
  rw [reverseCross (1,8) v] at h₃
  rw [reverseCross (8,7) v] at h₄
  rw [reverseCross (8,6) v] at h₅
  rw [reverseCross (7,0) v] at h₆
  have extrema (z : Point) (q : ℤ)
      (H₁ : q ≤ cross z (6,1) ∧ cross z (6,1) ≤ q+n)
      (H₂ : q ≤ cross z (0,8) ∧ cross z (0,8) ≤ q+n)
      (H₃ : q ≤ cross z (1,8) ∧ cross z (1,8) ≤ q+n)
      (H₄ : q ≤ cross z (8,7) ∧ cross z (8,7) ≤ q+n)
      (H₅ : q ≤ cross z (8,6) ∧ cross z (8,6) ≤ q+n)
      (H₆ : q ≤ cross z (7,0) ∧ cross z (7,0) ≤ q+n) :
      (side z).hi ≤ q+n ∧ q ≤ (side z).lo := by
    simp only [side,max_le_iff,le_min_iff];omega
  have EU := extrema u (cross u o) ⟨h₁.1,h₁.2.1⟩ ⟨h₂.1,h₂.2.1⟩ ⟨h₃.1,h₃.2.1⟩
    ⟨h₄.1,h₄.2.1⟩ ⟨h₅.1,h₅.2.1⟩ ⟨h₆.1,h₆.2.1⟩
  have EV := extrema v (-cross o v-n) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega)
  have projU : (side u).hi-n ≤ cross u o ∧ cross u o ≤ (side u).lo := by omega
  have projV : -(side v).lo-n ≤ cross o v ∧ cross o v ≤ -(side v).hi := by omega
  have getCoords (z : Point) (h : upperHalf z) (q : ℤ)
      (H2 : q ≤ cross z (0,8) ∧ cross z (0,8) ≤ q+n)
      (H4 : q ≤ cross z (8,7) ∧ cross z (8,7) ≤ q+n)
      (H6 : q ≤ cross z (7,0) ∧ cross z (7,0) ≤ q+n) := by
    simp only [cross, mul_zero, sub_zero, zero_sub] at H2 H4 H6
    exact coords h hn (by omega) (by omega)
  obtain ⟨ux₁,ux₂,uy₁,uy₂⟩ := getCoords u hu (cross u o) ⟨h₂.1,h₂.2.1⟩
    ⟨h₄.1,h₄.2.1⟩ ⟨h₆.1,h₆.2.1⟩
  obtain ⟨vx₁,vx₂,vy₁,vy₂⟩ := getCoords v hv (-cross o v-n)
    ⟨by omega,by omega⟩ ⟨by omega,by omega⟩ ⟨by omega,by omega⟩
  have check := List.all_eq_true.mp (List.all_eq_true.mp table (side u)
    (candidate ⟨ux₁,ux₂⟩ ⟨uy₁,uy₂⟩ (by omega))) (side v) (candidate ⟨vx₁,vx₂⟩ ⟨vy₁,vy₂⟩ (by omega))
  have bounds : ¬ (n ≤ 0 ∨ 63 < n ∨ n < (side u).hi-(side u).lo ∨ n < (side v).hi-(side v).lo) := by omega
  change (if n ≤ 0 ∨ 63 < n ∨ n < (side u).hi-(side u).lo ∨ n < (side v).hi-(side v).lo then _ else _) = true at check
  rw [if_neg bounds] at check
  have bad := of_decide_eq_true (List.all_eq_true.mp
    (List.all_eq_true.mp check _ (mem_interval projU.1 projU.2)) _ (mem_interval projV.1 projV.2))
  have hX : cross o v*u.1+cross u o*v.1 = o.1*n := by dsimp [n,cross];ring
  have hY : cross o v*u.2+cross u o*v.2 = o.2*n := by dsimp [n,cross];ring
  change (cross o v*u.1+cross u o*v.1)%n ≠ 0 ∨ (cross o v*u.2+cross u o*v.2)%n ≠ 0 at bad
  simp [hX,hY] at bad

private theorem turn {o u v : Point} (hc : covers o u v) : covers (o+u) v (-u) := by
  intro p hp
  have h := hc p hp
  simp only [cross, Prod.fst_add, Prod.snd_add, Prod.fst_neg, Prod.snd_neg] at h ⊢
  obtain ⟨h₁,h₂,h₃,h₄⟩ := h
  constructor
  · nlinarith only [h₄]
  constructor
  · nlinarith only [h₃]
  constructor
  · nlinarith only [h₁]
  · nlinarith only [h₂]

private theorem opposite {z : Point} (hz : z ≠ 0) (hh : ¬upperHalf z) : upperHalf (-z) := by
  unfold upperHalf at *
  have h : ¬(z.1=0 ∧ z.2=0) := by
    rintro ⟨hx,hy⟩;exact hz (Prod.ext hx hy)
  simp only [Prod.fst_neg,Prod.snd_neg]
  omega

private theorem turn_det (u v : Point) : cross v (-u) = cross u v := by
  simp only [cross,Prod.fst_neg,Prod.snd_neg];ring

/-- Every positively oriented lattice parallelogram containing the six vertices
has determinant at least 64. No sign assumption on the individual vectors is needed. -/
theorem lower_bound {o u v : Point} (hpos : 0 < cross u v) (hc : covers o u v) :
    64 ≤ cross u v := by
  have un : u ≠ 0 := by rintro rfl;simp [cross] at hpos
  have vn : v ≠ 0 := by rintro rfl;simp [cross] at hpos
  by_cases hu : upperHalf u
  · by_cases hv : upperHalf v
    · exact min_area hu hv hpos hc
    have hh := turn (turn (turn hc))
    have hm := min_area (opposite vn hv) (show upperHalf (- -u) by simpa)
      (show 0 < cross (-v) (- -u) by simpa only [turn_det] using hpos) hh
    simpa only [turn_det] using hm
  by_cases hv : upperHalf v
  · have hm := min_area hv (opposite un hu) (by rwa [turn_det]) (turn hc)
    rwa [turn_det] at hm
  have hm := min_area (opposite un hu) (opposite vn hv) (by simpa only [turn_det] using hpos)
    (turn (turn hc))
  simpa only [turn_det] using hm

theorem square_witness : covers (0,0) (8,0) (0,8) ∧ cross (8,0) (0,8) = 64 := by
  constructor
  · intro p hp
    simp only [vertices,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with h|h|h|h|h|h <;> subst p <;> decide
  · decide

/-- Absolute shoelace sum, twice the ordinary area of the displayed hexagon. -/
def doubledArea : ℤ := |(vertices.zipWith cross (vertices.drop 1 ++ vertices.take 1)).sum|

theorem doubledArea_eq : doubledArea = 60 := by decide

theorem ratio_bound {o u v : Point} (hpos : 0 < cross u v) (hc : covers o u v) :
    16*doubledArea ≤ 15*cross u v := by
  have h := lower_bound hpos hc
  rw [doubledArea_eq]
  omega

end LatticeHexagon
