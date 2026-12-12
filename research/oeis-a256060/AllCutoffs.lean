import SharpAreas

/-!
# Every entry in the original Queen Dido table

The explicit directions cover every allowed primitive slope, with the largest
integer capacity permitted by the stated squared-length cutoff. The processed
coefficient model, including its zero baseline, has the given exact optimum.
-/

namespace Dido.ClosedWord

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def remaining (n : ℕ) : List Direction := (slopes13 3).filterMap fun d =>
  let len := (d.x^2+d.y^2).toNat
  if len ≤ n then some { d with cap := (n/len).sqrt } else none

def table (n : ℕ) := horizontal n.sqrt :: remaining n

def maximum (n : ℕ) : ℤ :=
  [0,0,1,1,2,36,36,36,50,53,155,155,155,331,331,331,384][n]?.getD 0

def rawWitness : ℕ → List ℤ
  | 0 => [0]
  | 1 => [0,0]
  | 2 | 3 => [-1,0,1,-1]
  | 4 => [-2,1,0,-1]
  | 5 | 6 | 7 => [-2,-1,1,1,-2,1,-1,-1]
  | 8 => [-2,-1,2,-1,2,1,-2,-1]
  | 9 => [-3,-1,2,1,-3,1,-1,-1]
  | 10 | 11 | 12 => [-3,-1,1,1,-1,1,-3,1,-1,2,-1,-1]
  | 13 | 14 | 15 => [-3,-1,1,1,-2,-1,1,1,-3,1,-1,1,-1,-1,1,-1]
  | _ => [-4,1,-1,1,-2,-1,1,1,-4,1,-1,1,-2,1,-1,-1]

private theorem small_checks : ∀ n ∈ List.range 10,
    Sorted (remaining n) ∧ (∀ d ∈ remaining n, 0 ≤ d.y) ∧
      checkAxis (maximum n) n.sqrt (remaining n) = true := by decide +kernel

private theorem witnesses : ∀ n ∈ List.range 17,
    Attains (table n) (rawWitness n) (maximum n) := by
  unfold Attains Fits
  decide +kernel

private theorem last_cutoffs : ∀ n ∈ List.range 17, 10 ≤ n →
    table n = (if n < 13 then horizontal 3 :: slopes10
      else if n < 16 then horizontal 3 :: slopes13 3 else horizontal 4 :: slopes13 4) ∧
    maximum n = (if n < 13 then 155 else if n < 16 then 331 else 384) := by
  decide +kernel

theorem exact_table {n : ℕ} (hn : n ≤ 16) :
    Attains (table n) (rawWitness n) (maximum n) ∧
    ∀ ks, Fits (table n) ks → (edges (table n) ks).sum=0 →
      twice (edges (table n) ks) ≤ maximum n := by
  refine ⟨witnesses n (List.mem_range.mpr (by omega)),?_⟩
  intro ks hf hc
  by_cases hsmall : n < 10
  · have hs := small_checks n (List.mem_range.mpr hsmall)
    exact axis_sound hs.1 hs.2.1 hs.2.2 hf hc
  · have hlo : 10 ≤ n := by omega
    obtain ⟨hdirs,hval⟩ := last_cutoffs n (List.mem_range.mpr (by omega)) hlo
    rw [hdirs] at hf hc ⊢
    rw [hval]
    by_cases h₁ : n < 13
    · simp [h₁] at hf hc ⊢
      exact upper10 ks hf hc
    · by_cases h₂ : n < 16
      · simp [h₁,h₂] at hf hc ⊢
        exact upper13 ks hf hc
      · simp [h₁,h₂] at hf hc ⊢
        exact upper16 ks hf hc

def primitive (n : ℕ) (x y : ℤ) : Prop :=
  (0 < y ∨ y=0 ∧ 0 < x) ∧ x^2+y^2 ≤ n ∧ Nat.gcd x.natAbs y.natAbs=1

def fitsSlope (n : ℕ) (x y : ℤ) (d : Direction) : Prop :=
  d.x=x ∧ d.y=y ∧ (d.cap:ℤ)^2*(x^2+y^2) ≤ n ∧
    (n:ℤ) < ((d.cap:ℤ)+1)^2*(x^2+y^2)

private theorem grid_check : ∀ n ∈ List.range 17, ∀ x ∈ choices 4, ∀ y ∈ choices 4,
    primitive n x y → ∃ d ∈ table n, fitsSlope n x y d := by
  unfold primitive fitsSlope
  decide +kernel

private theorem coord_bound {w z : ℤ} (h : w^2+z^2≤16) : |w|≤4 := by
  by_contra! hbad
  have hl : 5 ≤ |w| := by omega
  have hsq := mul_self_le_mul_self (by decide : (0:ℤ) ≤ 5) hl
  rw [← sq,← sq,sq_abs] at hsq
  nlinarith only [h,hsq,sq_nonneg z]

theorem direction_coverage {n : ℕ} (hn : n≤16) {x y : ℤ} (h : primitive n x y) :
    ∃ d ∈ table n, fitsSlope n x y d := by
  have hsq : x^2+y^2≤16 := by have := h.2.1; omega
  apply grid_check n (List.mem_range.mpr (by omega)) x (mem_choices.mpr (coord_bound hsq))
    y (mem_choices.mpr (coord_bound (w := y) (z := x) (by linarith only [hsq])))
  exact h

theorem capacity_exact {n : ℕ} {x y k : ℤ} {d : Direction} (hs : fitsSlope n x y d)
    (hxy : 0 < x^2+y^2) : k^2*(x^2+y^2) ≤ n ↔ |k| ≤ (d.cap:ℤ) := by
  constructor
  · intro hk
    by_contra! hlarge
    have hnext : (d.cap:ℤ)+1 ≤ |k| := by omega
    have hp := mul_self_le_mul_self (show (0:ℤ) ≤ d.cap+1 by positivity) hnext
    rw [← sq,← sq,sq_abs] at hp
    have hm := mul_le_mul_of_nonneg_right hp hxy.le
    linarith only [hk,hm,hs.2.2.2]
  · intro hk
    have hp := mul_self_le_mul_self (abs_nonneg k) hk
    rw [← sq,← sq,sq_abs] at hp
    exact (mul_le_mul_of_nonneg_right hp hxy.le).trans hs.2.2.1

#print axioms exact_table
#print axioms direction_coverage
#print axioms capacity_exact

end Dido.ClosedWord
