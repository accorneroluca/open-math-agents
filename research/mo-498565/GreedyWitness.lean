import Mathlib

/-!
# A tie under greedy minimization at order six

A legal row is a permutation of the symbols. Bit position n*i+s records
writing symbol s in column i. Thus disjoint row masks encode the Latin
column condition. The list of rows enumerates every permutation.

Stanley asks about this greedy rule in MathOverflow question 498565.
-/

namespace LatinGreedy

def mask (n : ℕ) (p : List ℕ) : ℕ :=
  p.zipIdx.foldl (fun acc e ↦ acc ||| (1 <<< (n*e.2 + e.1))) 0

def allRows (n : ℕ) : List ℕ := (List.range n).permutations'.map (mask n)

def legalAfter (rows : List ℕ) (choice : ℕ) : List ℕ :=
  rows.filter (fun r ↦ r &&& choice == 0)

def countAfter (rows : List ℕ) (choice : ℕ) : ℕ :=
  rows.countP (fun r ↦ r &&& choice == 0)

def minimizes (rows : List ℕ) (choice : ℕ) (count : ℕ) : Bool :=
  rows.contains choice && countAfter rows choice == count &&
  rows.all (fun r ↦ count ≤ countAfter rows r)

def root6 := legalAfter (allRows 6) (mask 6 [0,1,2,3,4,5])
def secondA := mask 6 [1,0,3,2,5,4]
def secondB := mask 6 [1,0,3,4,5,2]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_minimum_tie :
    root6.length = 265 ∧
    minimizes root6 secondA 80 = true ∧
    minimizes root6 secondB 80 = true ∧
    minimizes (legalAfter root6 secondA) (mask 6 [2,3,4,5,0,1]) 17 = true ∧
    minimizes (legalAfter root6 secondB) (mask 6 [2,3,0,5,1,4]) 18 = true := by
  decide +kernel

end LatinGreedy
