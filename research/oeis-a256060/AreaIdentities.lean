import Mathlib

/-!
# Exact area calculations for Queen Dido's lattice polygons

The append and move identities justify the scoring operations in the exact
search. Three winning polygons from the corrected OEIS table are checked by
kernel reduction. Source: https://oeis.org/A256060

Credit: @accorneroluca
-/

namespace Dido

abbrev Vec := ℤ × ℤ

def cross (u v : Vec) : ℤ := u.1 * v.2 - u.2 * v.1

private theorem cross_add_l (u v w : Vec) :
    cross (u + v) w = cross u w + cross v w := by
  simp [cross]
  ring

private theorem cross_add_r (u v w : Vec) :
    cross u (v + w) = cross u v + cross u w := by
  simp [cross]
  ring

private theorem cross_swap (v w : Vec) : cross v w = -cross w v := by
  simp [cross]
  ring

/-- Sum of determinants over ordered pairs of edges. For a closed list this
is the signed doubled shoelace area. -/
def twice : List Vec → ℤ
  | [] => 0
  | v :: tail => cross v tail.sum + twice tail

theorem twice_append (a b : List Vec) :
    twice (a ++ b) = twice a + twice b + cross a.sum b.sum := by
  induction a with
  | nil => simp [twice, cross]
  | cons v a h =>
    simp only [List.cons_append, twice, List.sum_append, List.sum_cons,
      cross_add_l, cross_add_r, h]
    ring

/-- Moving an edge past a block changes the doubled area by its determinant
against the block's resultant, with a factor of minus two. -/
theorem move_past_block (v : Vec) (b c : List Vec) :
    twice (b ++ v :: c) - twice (v :: (b ++ c)) = -2 * cross v b.sum := by
  rw [twice_append]
  simp only [twice, List.sum_cons, List.sum_append, twice_append, cross_add_r]
  rw [cross_swap b.sum v]
  ring

private theorem cross_neg (u v : Vec) : cross (-u) (-v) = cross u v := by
  simp [cross]

private theorem sum_neg (a : List Vec) :
    (a.map Neg.neg).sum = -a.sum := by
  induction a with
  | nil => simp
  | cons h t ht => simp [ht, add_comm]

theorem twice_negate (a : List Vec) : twice (a.map Neg.neg) = twice a := by
  induction a with
  | nil => rfl
  | cons h t ht => simp [twice, sum_neg, cross_neg, ht]

/-- For a closed positive half followed by a negated half, the mixed part
of the score vanishes. -/
theorem closed_halves (p n : List Vec) (h : p.sum = n.sum) :
    twice (p ++ n.map Neg.neg) = twice p + twice n := by
  rw [twice_append, twice_negate, sum_neg, h]
  simp [cross, mul_comm]

def squaredLength (u : Vec) : ℤ := u.1^2 + u.2^2

/-- Every vertex other than the two ends of an edge lies strictly to its
left. Repeated terminal vertex is removed before testing. -/
def strictSupport (edges : List Vec) : Bool := Id.run do
  let vertices := (edges.scanl (· + ·) (0 : Vec)).dropLast
  for (p,e) in vertices.zip edges do
    for q in vertices do
      if q != p && q != p + e && cross e (q - p) ≤ 0 then return false
  return vertices.Nodup

def valid (n : ℤ) (e : List Vec) : Prop :=
  3 ≤ e.length ∧ e.sum = 0 ∧ e.Pairwise (fun u v => cross u v ≠ 0) ∧
  (∀ v ∈ e, squaredLength v ≤ n) ∧ strictSupport e = true

instance (n : ℤ) (e : List Vec) : Decidable (valid n e) := by
  unfold valid
  infer_instance

def edges10 : List Vec :=
  [(2,1),(1,1),(1,3),(-1,3),(-2,2),(-3,0),(-3,-1),(-1,-2),(0,-3),
   (1,-2),(2,-1),(3,-1)]

def edges13 : List Vec :=
  [(2,1),(3,2),(1,2),(1,3),(-1,3),(-2,3),(-2,1),(-3,0),(-3,-1),
   (-2,-2),(-2,-3),(0,-3),(1,-2),(1,-1),(3,-2),(3,-1)]

def edges16 : List Vec :=
  [(3,1),(3,2),(1,2),(1,3),(-1,3),(-2,3),(-3,2),(-4,0),(-2,-1),
   (-2,-2),(-2,-3),(0,-4),(1,-2),(2,-2),(2,-1),(3,-1)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1200000 in
theorem extremal_witnesses :
    (valid 10 edges10 ∧ twice edges10 = 155) ∧
    (valid 13 edges13 ∧ twice edges13 = 331) ∧
    (valid 16 edges16 ∧ twice edges16 = 384) := by decide +kernel

end Dido
