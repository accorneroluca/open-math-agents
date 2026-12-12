import ClosedWordBounds

/-!
# Certified finite upper bounds for the corrected Dido table

Each theorem quantifies over every coefficient word of the indicated lengths.
The first entry is for the horizontal direction. The remaining entries are in
decreasing order of x/y, as specified by the direction lists.
-/

namespace Dido.ClosedWord

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem upper10 (ks : List ℤ) (hf : Fits (horizontal 3 :: slopes10) ks)
    (hc : (edges (horizontal 3 :: slopes10) ks).sum=0) :
    twice (edges (horizontal 3 :: slopes10) ks) ≤ 155 := by
  apply axis_sound (by decide +kernel) (by decide +kernel) _ hf hc
  decide +kernel

theorem upper13 (ks : List ℤ) (hf : Fits (horizontal 3 :: slopes13 3) ks)
    (hc : (edges (horizontal 3 :: slopes13 3) ks).sum=0) :
    twice (edges (horizontal 3 :: slopes13 3) ks) ≤ 331 := by
  apply axis_sound (by decide +kernel) (by decide +kernel) _ hf hc
  decide +kernel

theorem upper16 (ks : List ℤ) (hf : Fits (horizontal 4 :: slopes13 4) ks)
    (hc : (edges (horizontal 4 :: slopes13 4) ks).sum=0) :
    twice (edges (horizontal 4 :: slopes13 4) ks) ≤ 384 := by
  apply axis_sound (by decide +kernel) (by decide +kernel) _ hf hc
  decide +kernel

def Attains (ds : List Direction) (ks : List ℤ) (value : ℤ) : Prop :=
  Fits ds ks ∧ (edges ds ks).sum=0 ∧ twice (edges ds ks)=value

theorem attaining_words :
    Attains (horizontal 3 :: slopes10) [-3,-1,1,1,-1,1,-3,1,-1,2,-1,-1] 155 ∧
    Attains (horizontal 3 :: slopes13 3) [-3,-1,1,1,-2,-1,1,1,-3,1,-1,1,-1,-1,1,-1] 331 ∧
    Attains (horizontal 4 :: slopes13 4) [-4,1,-1,1,-2,-1,1,1,-4,1,-1,1,-2,1,-1,-1] 384 := by
  unfold Attains Fits
  decide +kernel

#print axioms upper16
#print axioms upper10
#print axioms upper13
#print axioms attaining_words

end Dido.ClosedWord
