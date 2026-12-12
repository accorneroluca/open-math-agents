import OMAStatements.S_oeis_a194186

/-!
# A prime-cluster criterion for consecutive large A194186 terms

The paper obtains the interval hypothesis H1 by applying Maynard's theorem
after a congruence construction. This file checks the transfer to the exact
second-kind Ramanujan and Labos prime definitions.
-/

namespace OMA.R_oeis_a194186_R1

open OMA.S_oeis_a194186

/-- Every large dyadic window contains intervals with a long gap and a cluster at half scale. -/
def H1 : Prop := ∀ b k : ℕ, ∃ N : ℕ, ∀ X : ℕ, N ≤ X →
  ∃ u v : ℕ, X ≤ u / 2 ∧ v / 2 ≤ 2 * X ∧ u + b < v ∧
    Nat.primeCounting v = Nat.primeCounting u ∧
    Nat.primeCounting (u / 2) + k ≤ Nat.primeCounting (v / 2)

private theorem growth (hc : H1) (n : ℕ) : ∃ r : ℕ, ∀ x : ℕ, r ≤ x → n ≤ count x := by
  obtain ⟨N, hN⟩ := hc 0 n
  refine ⟨2 * N, ?_⟩
  intro x hx
  obtain ⟨u, v, hl, hr, _, _, hp⟩ := hN (x / 2) (by omega)
  have hlo := Nat.monotone_primeCounting hl
  have hhi := Nat.monotone_primeCounting (show v / 2 ≤ x by omega)
  unfold count
  omega

private theorem count_succ_le (x : ℕ) : count (x + 1) ≤ count x + 1 := by
  have hπ : Nat.primeCounting (x + 1) ≤ Nat.primeCounting x + 1 := by
    change Nat.count Nat.Prime (x + 1 + 1) ≤ Nat.count Nat.Prime (x + 1) + 1
    rw [Nat.count_succ]
    split <;> omega
  have hhalf := Nat.monotone_primeCounting (show x / 2 ≤ (x + 1) / 2 by omega)
  unfold count
  omega

theorem first_visit {n u : ℕ} (hn : 0 < n) (hu : n ≤ count u) : L n ≤ u := by
  induction u with
  | zero => simp [count] at hu; omega
  | succ x ih =>
    by_cases h : n ≤ count x
    · exact (ih h).trans (Nat.le_succ x)
    · have hstep := count_succ_le x
      have heq : count (x + 1) = n := by omega
      exact csInf_le' (show x + 1 ∈ {y : ℕ | 0 < y ∧ count y = n} from ⟨by omega, heq⟩)

theorem later_cutoff (hc : H1) {n v : ℕ} (hv : count v + 1 < n) : v < S n := by
  let t := {p : ℕ | p.Prime ∧ ∀ q : ℕ, p ≤ q → q.Prime → n ≤ count q}
  obtain ⟨r, hr⟩ := growth hc n
  obtain ⟨p, hrp, hp⟩ := Nat.exists_infinite_primes r
  have ht : t.Nonempty := ⟨p, hp, fun q hpq _ => hr q (hrp.trans hpq)⟩
  have hS : sInf t ∈ t := csInf_mem ht
  let q := Nat.nth Nat.Prime (Nat.primeCounting v)
  have hprime : q.Prime := Nat.prime_nth_prime _
  have heq : Nat.primeCounting q = Nat.primeCounting v + 1 :=
    Nat.count_nth_succ_of_infinite Nat.infinite_setOfPred_prime _
  have hq : v < q := by
    by_contra! h
    have := Nat.monotone_primeCounting h
    omega
  have hhalf := Nat.monotone_primeCounting (Nat.div_le_div_right hq.le (c := 2))
  change v < sInf t
  by_contra! hle
  have hgood := hS.2 q (hle.trans hq.le) hprime
  unfold count at hv hgood
  omega

theorem large_blocks (hc : H1) (b len initial : ℕ) :
    ∃ n : ℕ, initial < n ∧ ∀ j : ℕ, j < len → (b : ℤ) < a (n + j) := by
  obtain ⟨N, hN⟩ := hc b (initial + len + 2)
  obtain ⟨u, v, _, _, huv, heq, hdrop⟩ := hN N le_rfl
  have hhalf := Nat.monotone_primeCounting (Nat.div_le_self v 2)
  have hdiff : count v + initial + len + 2 ≤ count u := by unfold count; omega
  refine ⟨count v + initial + 2, by omega, ?_⟩
  intro j hj
  have hl : L (count v + initial + 2 + j) ≤ u := first_visit (by omega) (by omega)
  have hs : v < S (count v + initial + 2 + j) := later_cutoff hc (by omega)
  unfold a
  omega

/-- Shevelev's exact density conjecture, the remaining conjunct. -/
def H2 : Prop := Filter.Tendsto
  (fun N : ℕ => (((Finset.Icc 1 N).filter (fun n => a n ≠ 0)).card : ℝ) / (N : ℝ))
  Filter.atTop (nhds (2 / (Real.exp 2 + 1)))

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a194186.main := by
  intro hc hd
  refine ⟨?_, hd⟩
  intro M
  obtain ⟨n, hn, h⟩ := large_blocks hc M.toNat 1 0
  have hb := h 0 (by decide)
  simp only [Nat.add_zero] at hb
  exact ⟨n, by omega, by omega⟩

end OMA.R_oeis_a194186_R1
