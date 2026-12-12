import AreaIdentities

/-!
# Exact upper bounds for Queen Dido's lattice polygons

For each unoriented primitive direction choose a signed integer multiplier.
Positive edges and then negative edges, in the designated slope order in each
half, give the convex ordering. We bound every such closed coefficient word.
The branch-and-bound computation works in the Lean kernel.
-/

namespace Dido.ClosedWord

structure Direction where
  x : ℤ
  y : ℤ
  cap : ℕ
  rate : ℤ
  deriving DecidableEq, Repr

def determinant (x y u v : ℤ) := x*v-y*u

/-- Sum of the maximal unoriented vectors, and their internal determinant sum. -/
structure Suffix where
  x : ℤ
  y : ℤ
  score : ℤ
  deriving Repr

def summary : List Direction → Suffix
  | [] => ⟨0,0,0⟩
  | d :: ds =>
    let b := summary ds
    ⟨d.cap*d.x+b.x,d.cap*d.y+b.y,
      d.cap*determinant d.x d.y b.x b.y+b.score⟩

/-- Prefix resultants are the sum of absolute-multiplier vectors and the signed
sum. The last field is twice the sum of the two half-list shoelace scores. -/
structure State where
  ax : ℤ
  ay : ℤ
  tx : ℤ
  ty : ℤ
  score : ℤ
  deriving Repr

def put (s : State) (d : Direction) (k : ℤ) : State :=
  ⟨s.ax+|k| *d.x, s.ay+|k| *d.y, s.tx+k*d.x, s.ty+k*d.y,
   s.score+|k| *determinant s.ax s.ay d.x d.y+
     k*determinant s.tx s.ty d.x d.y⟩

def choices (m : ℕ) : List ℤ := (List.range (2*m+1)).map fun (i : ℕ) => (i:ℤ)-(m:ℤ)

theorem mem_choices {m : ℕ} {k : ℤ} : k ∈ choices m ↔ |k| ≤ (m : ℤ) := by
  simp only [choices,List.mem_map,List.mem_range,abs_le]
  constructor
  · rintro ⟨i,hi,rfl⟩
    omega
  · rintro ⟨hl,hu⟩
    refine ⟨(k+m).toNat,?_,?_⟩ <;> omega

def nextRate : List Direction → ℤ
  | [] => -18
  | d :: _ => d.rate

def potential (s : State) (r : ℤ) (b : Suffix) : ℤ :=
  6*s.score - 6*s.tx*s.ty + r*s.ty^2 +
   6*(determinant s.ax s.ay b.x b.y+b.score)

def Before (s : State) (ds : List Direction) : Prop :=
  ∀ d ∈ ds, 0 ≤ determinant s.ax s.ay d.x d.y

def Sorted : List Direction → Prop
  | [] => True
  | d :: ds => d.rate*d.y=6*d.x ∧ nextRate ds ≤ d.rate ∧
      (∀ e ∈ ds, 0 ≤ determinant d.x d.y e.x e.y) ∧ Sorted ds

private theorem cross_total_nonneg (u v : ℤ) (ds : List Direction)
    (h : ∀ e ∈ ds, 0 ≤ determinant u v e.x e.y) :
    0 ≤ determinant u v (summary ds).x (summary ds).y := by
  induction ds with
  | nil => simp [determinant,summary]
  | cons d ds ih =>
    have hd := h d (by simp)
    have hs := ih (fun e he => h e (by simp [he]))
    have hc : (0:ℤ) ≤ d.cap := by exact_mod_cast Nat.zero_le _
    have heq : determinant u v (summary (d::ds)).x (summary (d::ds)).y =
        d.cap*determinant u v d.x d.y+determinant u v (summary ds).x (summary ds).y := by
      simp [determinant,summary]
      ring
    rw [heq]
    exact add_nonneg (mul_nonneg hc hd) hs

private theorem before_put {s : State} {d : Direction} {ds : List Direction}
    (hb : Before s (d::ds)) (ho : Sorted (d::ds)) (k : ℤ) : Before (put s d k) ds := by
  intro e he
  have h := hb e (by simp [he])
  have h' := mul_nonneg (abs_nonneg k) (ho.2.2.1 e he)
  change 0 ≤ (s.ax+|k| *d.x)*e.y-(s.ay+|k| *d.y)*e.x
  unfold determinant at h h'
  linarith only [h,h']

private theorem potential_put {s : State} {d : Direction} {ds : List Direction} {k : ℤ}
    (hk : |k| ≤ (d.cap:ℤ)) (hb : Before s (d::ds)) (ho : Sorted (d::ds)) :
    potential (put s d k) (nextRate ds) (summary ds) ≤
      potential s (nextRate (d::ds)) (summary (d::ds)) := by
  let rest := summary ds
  let newY := s.ty+k*d.y
  have hpen := mul_nonneg (sub_nonneg.mpr hk)
    (add_nonneg (hb d (by simp)) (cross_total_nonneg d.x d.y ds ho.2.2.1))
  have hcurv := mul_nonneg (sub_nonneg.mpr ho.2.1) (sq_nonneg newY)
  have hid :
      potential s (nextRate (d::ds)) (summary (d::ds)) -
        potential (put s d k) (nextRate ds) (summary ds) =
      6*(d.cap-|k|)*(determinant s.ax s.ay d.x d.y + determinant d.x d.y rest.x rest.y) +
        (d.rate-nextRate ds)*newY^2 := by
    simp only [potential,summary,nextRate,put,determinant,rest,newY]
    linear_combination -(2*k*s.ty+k^2*d.y)*ho.1
  dsimp only [rest] at hid
  linarith only [hid,hpen,hcurv]

/-- Fold over a bounded word of exactly the supplied lengths. -/
inductive Run : List Direction → State → State → Prop
  | nil (s) : Run [] s s
  | cons {d ds s t} (k : ℤ) (hk : |k| ≤ (d.cap:ℤ))
      (tail : Run ds (put s d k) t) : Run (d::ds) s t

private theorem bound_closed {ds : List Direction} {s t : State}
    (hr : Run ds s t) (hb : Before s ds) (ho : Sorted ds)
    (hx : t.tx=0) (hy : t.ty=0) :
    6*t.score ≤ potential s (nextRate ds) (summary ds) := by
  induction hr with
  | nil => simp [summary,nextRate,potential,determinant,hx,hy]
  | cons k hk _ ih =>
    exact (ih (before_put hb ho k) ho.2.2.2 hx hy).trans (potential_put hk hb ho)

private theorem projected_run {ds : List Direction} {s t : State}
    (hr : Run ds s t) (u v : ℤ) (ho : ∀ e ∈ ds, 0 ≤ determinant u v e.x e.y) :
    |determinant u v (t.tx-s.tx) (t.ty-s.ty)| ≤ determinant u v (summary ds).x (summary ds).y := by
  induction hr with
  | nil => simp [summary,determinant]
  | @cons d ds s t k hk hr ih =>
    have hd := ho d (by simp)
    have ht := ih (fun e he => ho e (List.mem_cons_of_mem _ he))
    have hb := mul_le_mul_of_nonneg_right hk hd
    have heq : determinant u v (t.tx-s.tx) (t.ty-s.ty) =
        determinant u v (t.tx-(put s d k).tx) (t.ty-(put s d k).ty)+
        k*determinant u v d.x d.y := by
      simp [put,determinant]
      ring
    rw [heq]
    apply (abs_add_le ..).trans
    rw [abs_mul,abs_of_nonneg hd]
    apply (add_le_add ht hb).trans_eq
    simp [summary,determinant]
    ring

def possible (d : Direction) (ds : List Direction) (s : State) : Prop :=
  |determinant d.x d.y s.tx s.ty| ≤
    determinant d.x d.y (summary (d::ds)).x (summary (d::ds)).y

instance (d : Direction) (ds : List Direction) (s : State) : Decidable (possible d ds s) :=
  inferInstanceAs (Decidable (_ ≤ _))

def check (limit : ℤ) (ds : List Direction) (s : State) : Bool :=
  if potential s (nextRate ds) (summary ds) < 12*(limit+1) then true
  else match ds with
    | [] => decide (s.tx≠0 ∨ s.ty≠0 ∨ s.score < 2*(limit+1))
    | d :: rest => if possible d rest s then
        (choices d.cap).all (fun k => check limit rest (put s d k))
      else true

theorem check_sound {limit : ℤ} {ds : List Direction} {s t : State}
    (hr : Run ds s t) (hb : Before s ds) (ho : Sorted ds)
    (h : check limit ds s = true) (hx : t.tx=0) (hy : t.ty=0) :
    t.score < 2*(limit+1) := by
  induction hr with
  | nil =>
    rw [check] at h
    split at h
    · rename_i hpr
      simp only [nextRate,summary,potential,determinant,hx,hy] at hpr
      omega
    · simpa [hx,hy] using h
  | @cons d ds s t k hk hr ih =>
    rw [check] at h
    split at h
    · have hbound := bound_closed (.cons k hk hr) hb ho hx hy
      omega
    · have hpos : possible d ds s := by
        have hdirs : ∀ e ∈ d::ds, 0 ≤ determinant d.x d.y e.x e.y := by
          intro e he
          rcases List.mem_cons.mp he with rfl | he
          · simp [determinant,mul_comm]
          · exact ho.2.2.1 e he
        have hab := projected_run (.cons k hk hr) d.x d.y hdirs
        rw [hx,hy,zero_sub,zero_sub] at hab
        have he : determinant d.x d.y (-s.tx) (-s.ty) = -determinant d.x d.y s.tx s.ty := by
          unfold determinant
          ring
        simpa [possible,he] using hab
      rw [if_pos hpos] at h
      exact ih (before_put hb ho k) ho.2.2.2
        ((List.all_eq_true.mp h) k (mem_choices.mpr hk)) hx hy

def zeroState : State := ⟨0,0,0,0,0⟩

def horizontal (m : ℕ) : Direction := ⟨1,0,m,0⟩

def packed (p n : List Vec) : State :=
  ⟨p.sum.1+n.sum.1,p.sum.2+n.sum.2,p.sum.1-n.sum.1,p.sum.2-n.sum.2,
    2*(twice p+twice n)⟩

def vector (d : Direction) (k : ℤ) : Vec := (k*d.x,k*d.y)

def nextPositive (p : List Vec) (d : Direction) (k : ℤ) :=
  if 0 < k then p ++ [vector d k] else p

def nextNegative (n : List Vec) (d : Direction) (k : ℤ) :=
  if k < 0 then n ++ [vector d (-k)] else n

theorem packed_update (p n : List Vec) (d : Direction) (k : ℤ) :
    put (packed p n) d k =
      packed (nextPositive p d k) (nextNegative n d k) := by
  have one (v : Vec) : twice [v]=0 := by simp [twice,cross]
  obtain hk | rfl | hk := lt_trichotomy k 0
  · simp [nextPositive,nextNegative,hk,not_lt.mpr hk.le,packed,put,vector,determinant,
      abs_of_neg hk,twice_append,one,cross]
    ring_nf
    simp
  · simp [nextPositive,nextNegative,packed,put]
  · simp [nextPositive,nextNegative,hk,not_lt.mpr hk.le,packed,put,vector,determinant,
      abs_of_pos hk,twice_append,one,cross]
    ring_nf
    simp

/-- Process the coefficient word in slope order, retaining the two half lists
separately. A negative multiplier contributes its positive magnitude to the
second list, which is negated when making the actual polygon. -/
def halves (ds : List Direction) (ks : List ℤ) (p n : List Vec) : List Vec × List Vec :=
  match ds,ks with
  | d :: rest, k :: tail =>
    halves rest tail (nextPositive p d k) (nextNegative n d k)
  | _,_ => (p,n)

def Fits (ds : List Direction) (ks : List ℤ) : Prop :=
  List.Forall₂ (fun d k => |k| ≤ (d.cap:ℤ)) ds ks

theorem halves_run {ds : List Direction} {ks : List ℤ} (hf : Fits ds ks) (p n : List Vec) :
    Run ds (packed p n) (packed (halves ds ks p n).1 (halves ds ks p n).2) := by
  induction hf generalizing p n with
  | nil => exact .nil _
  | @cons d k rest tail hk _ ih =>
    apply Run.cons k hk
    rw [packed_update]
    exact ih _ _

def halfWord (ds : List Direction) (ks : List ℤ) := halves ds ks [] []

def edges (ds : List Direction) (ks : List ℤ) : List Vec :=
  let w := halfWord ds ks
  w.1 ++ w.2.map Neg.neg

private theorem sum_negate (n : List Vec) : (n.map Neg.neg).sum = -n.sum := by
  induction n with
  | nil => simp
  | cons h n ih => simp [ih,add_comm]

def checkAxis (limit : ℤ) (m : ℕ) (ds : List Direction) : Bool :=
  (choices m).all (fun k => check limit ds (put zeroState (horizontal m) k))

theorem axis_sound {limit : ℤ} {m : ℕ} {ds : List Direction}
    (hs : Sorted ds) (hup : ∀ d ∈ ds, 0 ≤ d.y) (hc : checkAxis limit m ds=true)
    {ks : List ℤ} (hfit : Fits (horizontal m::ds) ks)
    (hclosed : (edges (horizontal m::ds) ks).sum=0) :
    twice (edges (horizontal m::ds) ks) ≤ limit := by
  let h := halfWord (horizontal m::ds) ks
  change (h.1 ++ h.2.map Neg.neg).sum=0 at hclosed
  rw [List.sum_append,sum_negate] at hclosed
  have heq : h.1.sum=h.2.sum :=
    sub_eq_zero.mp (by simpa [sub_eq_add_neg] using hclosed)
  change twice (h.1 ++ h.2.map Neg.neg) ≤ limit
  rw [closed_halves _ _ heq]
  have hr : Run (horizontal m::ds) zeroState (packed h.1 h.2) := by
    have hr' := halves_run hfit [] []
    have hz : packed [] [] = zeroState := by simp [packed,zeroState,twice]
    rw [hz] at hr'
    exact hr'
  cases hr with
  | cons k hk tail =>
    have hbefore : Before (put zeroState (horizontal m) k) ds := by
      intro d hd
      simpa [zeroState,put,horizontal,determinant] using mul_nonneg (abs_nonneg k) (hup d hd)
    have hs' := check_sound tail hbefore hs
       ((List.all_eq_true.mp hc) k (mem_choices.mpr hk))
       (by simp [packed,heq]) (by simp [packed,heq])
    change 2*(twice h.1+twice h.2)<2*(limit+1) at hs'
    omega

def slopes10 : List Direction :=
  [⟨3,1,1,18⟩,⟨2,1,1,12⟩,⟨1,1,2,6⟩,⟨1,2,1,3⟩,⟨1,3,1,2⟩,⟨0,1,3,0⟩,
   ⟨-1,3,1,-2⟩,⟨-1,2,1,-3⟩,⟨-1,1,2,-6⟩,⟨-2,1,1,-12⟩,⟨-3,1,1,-18⟩]

def slopes13 (axisCap : ℕ := 3) : List Direction :=
  [⟨3,1,1,18⟩,⟨2,1,1,12⟩,⟨3,2,1,9⟩,⟨1,1,2,6⟩,⟨2,3,1,4⟩,⟨1,2,1,3⟩,
   ⟨1,3,1,2⟩,⟨0,1,axisCap,0⟩,⟨-1,3,1,-2⟩,⟨-1,2,1,-3⟩,⟨-2,3,1,-4⟩,
   ⟨-1,1,2,-6⟩,⟨-3,2,1,-9⟩,⟨-2,1,1,-12⟩,⟨-3,1,1,-18⟩]

instance sortedDec : (ds : List Direction) → Decidable (Sorted ds)
  | [] => isTrue trivial
  | _d::ds =>
    letI := sortedDec ds
    show Decidable (_ ∧ _ ∧ _ ∧ Sorted ds) from
      inferInstance

end Dido.ClosedWord
