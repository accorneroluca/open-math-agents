import Mathlib

/-! Finite-grid witnesses for the exact-crossing problem asked at https://mathoverflow.net/questions/430132. -/

namespace OrthogonalCrossingSpectrum

inductive Heading where
  | east | north | west | south

def Heading.turn (d : Heading) (left : Bool) : Heading :=
  match d, left with
  | .east, true | .west, false => .north
  | .north, true | .south, false => .west
  | .west, true | .east, false => .south
  | .south, true | .north, false => .east

def next {n : ℕ} (i : Fin n) : Fin n :=
  if h : i.val + 1 < n then ⟨i.val + 1, h⟩ else ⟨0, Nat.zero_lt_of_lt i.isLt⟩

def follows {α : Type} [LinearOrder α] (p q : α × α) : Heading → Prop
  | .east => p.2 = q.2 ∧ p.1 < q.1
  | .north => p.1 = q.1 ∧ p.2 < q.2
  | .west => p.2 = q.2 ∧ q.1 < p.1
  | .south => p.1 = q.1 ∧ q.2 < p.2

def between {α : Type} [LinearOrder α] (x a b : α) : Prop :=
  (a < x ∧ x < b) ∨ (b < x ∧ x < a)

def onInterior {α : Type} [LinearOrder α] (z p q : α × α) : Prop :=
  (p.1 = q.1 ∧ z.1 = p.1 ∧ between z.2 p.2 q.2) ∨
  (p.2 = q.2 ∧ z.2 = p.2 ∧ between z.1 p.1 q.1)

/-- The first edge is horizontal, the second is vertical, and their interiors meet. -/
def crossesHV {α : Type} [LinearOrder α] (p q r s : α × α) : Prop :=
  p.2 = q.2 ∧ r.1 = s.1 ∧ between r.1 p.1 q.1 ∧ between p.2 r.2 s.2

def crossingPairs {α : Type} [LinearOrder α] {n : ℕ} (v : Fin n → α × α) :
    Set (Fin n × Fin n) :=
  {ij | ij.1 < ij.2 ∧
    (crossesHV (v ij.1) (v (next ij.1)) (v ij.2) (v (next ij.2)) ∨
     crossesHV (v ij.2) (v (next ij.2)) (v ij.1) (v (next ij.1)))}

/-- The symbol indexed by `next i` describes the turn at the end of edge `i`. -/
def realizes {α : Type} [LinearOrder α] (word : List Bool) (k : ℕ)
    (v : Fin word.length → α × α) (d : Fin word.length → Heading) : Prop :=
  3 ≤ word.length ∧ Function.Injective v ∧
  (∀ i, follows (v i) (v (next i)) (d i)) ∧
  (∀ i, d (next i) = (d i).turn (word.get (next i))) ∧
  (∀ i j, ¬ onInterior (v j) (v i) (v (next i))) ∧
  (crossingPairs v).ncard = k

private def levels {α : Type} [LinearOrder α] {n : ℕ} (f : Fin n → α) : Finset α :=
  Finset.univ.image f

private def levelAt {α : Type} [LinearOrder α] {n : ℕ} (f : Fin n → α) (i : Fin n) :
    levels f := ⟨f i, Finset.mem_image_of_mem f (Finset.mem_univ i)⟩

/-- Replace a coordinate by its rank among distinct coordinates used by the polygon. -/
noncomputable def coordinateRank {α : Type} [LinearOrder α] {n : ℕ} (f : Fin n → α)
    (i : Fin n) : Fin n :=
  let r := ((levels f).orderIsoOfFin rfl).symm (levelAt f i)
  ⟨r.val, lt_of_lt_of_le r.isLt (by simpa [levels] using (Finset.card_image_le (s := Finset.univ) (f := f)))⟩

private theorem rank_lt {α : Type} [LinearOrder α] {n : ℕ} (f : Fin n → α) (i j : Fin n) :
    coordinateRank f i < coordinateRank f j ↔ f i < f j :=
  ((levels f).orderIsoOfFin rfl).symm.lt_iff_lt

private theorem rank_eq {α : Type} [LinearOrder α] {n : ℕ} (f : Fin n → α) (i j : Fin n) :
    coordinateRank f i = coordinateRank f j ↔ f i = f j := by
  simp only [le_antisymm_iff, ← not_lt, rank_lt]

/-- Applying separate order-preserving relabelings to the used horizontal and vertical
coordinates preserves the entire realization, including every individual crossing. -/
private theorem realizes_of_orders {α β : Type} [LinearOrder α] [LinearOrder β]
    {word : List Bool} {k : ℕ} {u : Fin word.length → α × α} {v : Fin word.length → β × β}
    {d : Fin word.length → Heading}
    (hx : ∀ i j, (v i).1 < (v j).1 ↔ (u i).1 < (u j).1)
    (hy : ∀ i j, (v i).2 < (v j).2 ↔ (u i).2 < (u j).2)
    (hx' : ∀ i j, (v i).1 = (v j).1 ↔ (u i).1 = (u j).1)
    (hy' : ∀ i j, (v i).2 = (v j).2 ↔ (u i).2 = (u j).2) :
    realizes word k v d ↔ realizes word k u d := by
  have hv : ∀ i j, v i = v j ↔ u i = u j := by
    intro i j
    simp only [Prod.ext_iff, hx', hy']
  have hf : ∀ i j h, follows (v i) (v j) h ↔ follows (u i) (u j) h := by
    intro i j h
    cases h <;> simp only [follows, hx, hy, hx', hy']
  have hp : crossingPairs v = crossingPairs u := by
    ext ij
    simp only [crossingPairs, Set.mem_ofPred_eq, crossesHV, between, hx, hy, hx', hy']
  simp only [realizes, Function.Injective, hv, hf, onInterior, between, hx, hy, hx', hy', hp]

/-- A word of length `n` and an exact crossing count have a real realization if and only
if they have one on the `n × n` integer grid. Thus an instance can be witnessed by `n`
pairs of coordinates of at most `ceil(log₂ n)` bits each and `n` headings. -/
theorem finite_grid_certificate (word : List Bool) (k : ℕ) :
    (∃ (u : Fin word.length → ℝ × ℝ) (d : Fin word.length → Heading), realizes word k u d) ↔
    ∃ (v : Fin word.length → Fin word.length × Fin word.length) (d : Fin word.length → Heading),
      realizes word k v d := by
  constructor
  · rintro ⟨u, d, hu⟩
    let v := fun i => (coordinateRank (fun j => (u j).1) i, coordinateRank (fun j => (u j).2) i)
    exact ⟨v, d, (realizes_of_orders (u := u) (v := v) (rank_lt _) (rank_lt _) (rank_eq _) (rank_eq _)).2 hu⟩
  · rintro ⟨v, d, hv⟩
    let u := fun i => (((v i).1.val : ℝ), ((v i).2.val : ℝ))
    refine ⟨u, d, (realizes_of_orders (u := v) (v := u) ?_ ?_ ?_ ?_).2 hv⟩
    · intro i j
      change ((v i).1.val : ℝ) < ((v j).1.val : ℝ) ↔ (v i).1.val < (v j).1.val
      exact Nat.cast_lt
    · intro i j
      change ((v i).2.val : ℝ) < ((v j).2.val : ℝ) ↔ (v i).2.val < (v j).2.val
      exact Nat.cast_lt
    · intro i j
      simp only [u, Nat.cast_inj, Fin.val_inj]
    · intro i j
      simp only [u, Nat.cast_inj, Fin.val_inj]

#print axioms finite_grid_certificate

end OrthogonalCrossingSpectrum
