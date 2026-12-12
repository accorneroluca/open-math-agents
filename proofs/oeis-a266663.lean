import OMAStatements.S_oeis_a266663

/-!
The stage characterization and counting argument follow the proof by
@caa1982, @romechenko and @nigelcarreiro-blip (PRs #22154, #37161,
#43340). The recurrence follows directly from the
second differences of the two parity classes of the stage count.
-/

open OMA.S_oeis_a266663 PowerSeries Finset

private lemma stage (t : ℕ) (i : ℤ) : state t i = decide ((t = 0 ∧ i = 0) ∨ (t = 1 ∧ i ≠ 1) ∨
    (t ≠ 0 ∧ t % 2 = 0 ∧ (i = t - 1 ∨ i = t)) ∨ (3 ≤ t ∧ t % 2 = 1 ∧ i ≠ t - 1 ∧ i ≠ t)) := by
  induction t generalizing i with
  | zero => simp [state]
  | succ t ih =>
    have e : ∀ l c r, eca 47 l c r = (!c && r || !l) := by decide
    rw [Bool.eq_iff_iff, state, e, ih, ih, ih]
    simp
    omega

private lemma count (t : ℕ) (h : 1 < t) : (black t : ℤ) = if t % 2 = 1 then 2 * (t : ℤ) - 1 else 2 := by
  unfold black
  simp only [stage]
  rcases Nat.mod_two_eq_zero_or_one t with h2 | h2
  · rw [show (range (2 * t + 1)).filter _ = {2 * t - 1, 2 * t} by ext k; simp; omega,
      card_pair (by omega)]
    try simp [h2]
  · rw [show (range (2 * t + 1)).filter _ = range (2 * t - 1) by ext k; simp; omega]
    simp [h2]
    omega

private lemma step (n : ℕ) : (a (n+1) : ℤ) = a n + black (n+1) := by
  exact_mod_cast (sum_range_succ black (n+1))

private lemma closedForm (n : ℕ) (hn : 0 < n) :
    2 * (a n : ℤ) = n ^ 2 - (-1) ^ n * n + 2 * n + (-1) ^ n + 3 := by
  induction n, hn using Nat.le_induction with
  | base => decide +kernel
  | succ n hn ih =>
    rw [step, count _ (by omega), pow_succ (-1 : ℤ)]
    rcases Nat.even_or_odd n with h | h <;> rw [h.neg_one_pow] at ih ⊢
    · rw [if_pos (by rw [Nat.even_iff] at h; omega)]
      push_cast
      linarith
    · rw [if_neg (by rw [Nat.odd_iff] at h; omega)]
      push_cast
      linarith

private lemma recurrence (n : ℕ) (hn : 5 < n) :
    (a n : ℤ) = a (n - 1) + 2 * a (n - 2) - 2 * a (n - 3) - a (n - 4) + a (n - 5) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 6 := ⟨n - 6, by omega⟩
  change (a (m+6) : ℤ) = a (m+5) + 2 * a (m+4) - 2 * a (m+3) - a (m+2) + a (m+1)
  rw [step (m+5), step (m+3), step (m+1), count _ (by omega), count _ (by omega), count _ (by omega)]
  split_ifs <;> push_cast <;> omega

theorem OMA.solution : type_of% @OMA.S_oeis_a266663.main := by
  refine ⟨closedForm, recurrence, ?_⟩
  set F := mk fun n => (a n : ℤ)
  rw [show F * ((1 - X) ^ 3 * (1 + X) ^ 2) = F - F * X ^ 1 - (2 : ℤ) • (F * X ^ 2) +
      (2 : ℤ) • (F * X ^ 3) + F * X ^ 4 - F * X ^ 5 by simp only [zsmul_eq_mul]; push_cast; ring,
    show (1 + 2 * X + X ^ 3 - X ^ 4 + X ^ 5 : ℤ⟦X⟧) =
      X ^ 0 + (2 : ℤ) • X ^ 1 + X ^ 3 - X ^ 4 + X ^ 5 by
      simp only [zsmul_eq_mul]; push_cast; ring]
  ext n
  simp only [map_add, map_sub, map_zsmul, coeff_mul_X_pow', F, coeff_mk, coeff_X_pow, smul_eq_mul]
  rcases Nat.lt_or_ge n 6 with h | h
  · interval_cases n <;> decide +kernel
  · have := recurrence n (by omega)
    split_ifs <;> omega
