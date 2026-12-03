import OMAReductions.R_oeis_a380974_R1

/-!
For the five families in OEIS A380974, use blocks of repeated digits to
write out the decimal expansion of each product. The associated repunit
converts division by three or six into polynomial identities.
-/

namespace OMA.A380974Proof

theorem nine_decimal_replicate (n a : ℕ) :
    9 * Nat.ofDigits 10 (List.replicate n a) + a = a * 10^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, Nat.ofDigits_cons, pow_succ]
    nlinarith

theorem decimal_replicate_eq (n a : ℕ) :
    Nat.ofDigits 10 (List.replicate n a) =
      a * Nat.ofDigits 10 (List.replicate n 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.replicate_succ, Nat.ofDigits_cons, Nat.ofDigits_cons, ih]
    ring

private theorem decimal_pair {L : List ℕ} {a b : ℕ} (hab : a ≠ b)
    (ha : a < 10) (hb : b < 10)
    (hmem : ∀ i, i ∈ L ↔ i = a ∨ i = b)
    (hlast : ∀ h : L ≠ [], L.getLast h ≠ 0) :
    (Nat.digits 10 (Nat.ofDigits 10 L)).toFinset.card = 2 := by
  rw [Nat.digits_ofDigits 10 (by decide) L (by
    intro i hi
    rcases (hmem i).mp hi with rfl | rfl <;> assumption) hlast]
  have hs : L.toFinset = {a,b} := by
    ext i
    simpa using hmem i
  rw [hs]
  simp [hab]

theorem decimal_two_runs (n a b : ℕ) (hn : 0 < n) (ha : a < 10) (hb : b < 10)
    (hab : a ≠ b) (hb0 : b ≠ 0) :
    (Nat.digits 10 (a * Nat.ofDigits 10 (List.replicate n 1) +
      10^n * (b * Nat.ofDigits 10 (List.replicate n 1)))).toFinset.card = 2 := by
  let L := List.replicate n a ++ List.replicate n b
  have hval : Nat.ofDigits 10 L = a * Nat.ofDigits 10 (List.replicate n 1) +
      10^n * (b * Nat.ofDigits 10 (List.replicate n 1)) := by
    dsimp [L]
    rw [Nat.ofDigits_append, List.length_replicate,
      decimal_replicate_eq n a, decimal_replicate_eq n b]
  rw [← hval]
  apply decimal_pair hab ha hb
  · intro i
    simp [L, Nat.ne_of_gt hn]
  · intro h
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
    simp [L, List.replicate_succ', hb0]

theorem decimal_first_family (n : ℕ) (hn : 0 < n) :
    (Nat.digits 10 (2 * Nat.ofDigits 10 (List.replicate n 1) +
      10^n * (7 * Nat.ofDigits 10 (List.replicate n 1) + 10^n * 2))).toFinset.card = 2 := by
  let L := List.replicate n 2 ++ (List.replicate n 7 ++ [2])
  have hval : Nat.ofDigits 10 L = 2 * Nat.ofDigits 10 (List.replicate n 1) +
      10^n * (7 * Nat.ofDigits 10 (List.replicate n 1) + 10^n * 2) := by
    dsimp [L]
    rw [Nat.ofDigits_append, Nat.ofDigits_append, Nat.ofDigits_singleton,
      List.length_replicate, List.length_replicate,
      decimal_replicate_eq n 2, decimal_replicate_eq n 7]
  rw [← hval]
  apply decimal_pair (a := 2) (b := 7) (by decide) (by decide) (by decide)
  · intro i
    simp [L, Nat.ne_of_gt hn, or_comm]
  · intro h
    simp [L]

theorem decimal_power_product (n : ℕ) (hn : 0 < n) :
    (Nat.digits 10 (10^n * (10^n - 1))).toFinset.card = 2 := by
  have h := nine_decimal_replicate n 1
  have hpow : 9 * Nat.ofDigits 10 (List.replicate n 1) = 10^n - 1 := by
    simpa using (Nat.eq_sub_of_add_eq (by simpa using h :
      9 * Nat.ofDigits 10 (List.replicate n 1) + 1 = 10^n))
  simpa [hpow] using decimal_two_runs n 0 9 hn (by decide) (by decide) (by decide) (by decide)

theorem decimal_successor_product (n : ℕ) (hn : 0 < n) :
    (Nat.digits 10 ((10^n + 1) * 10^n)).toFinset.card = 2 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  let L := List.replicate (k+1) 0 ++ (1 :: (List.replicate k 0 ++ [1]))
  have hval : Nat.ofDigits 10 L = (10^(k+1) + 1) * 10^(k+1) := by
    simp only [L, Nat.ofDigits_append, Nat.ofDigits_cons, Nat.ofDigits_replicate_zero,
      List.length_replicate, Nat.ofDigits_nil, Nat.mul_zero, Nat.add_zero, Nat.zero_add, Nat.mul_one]
    rw [pow_succ]
    ring
  rw [← hval]
  apply decimal_pair (a := 0) (b := 1) (by decide) (by decide) (by decide)
  · intro i
    simp [L, or_comm, or_left_comm]
    tauto
  · intro h
    simp [L]

lemma quotient_blocks (s r : ℕ) (hs : s = 9 * r + 1) :
    let t := 10 * s
    let R := 10 * r + 1
    (t + 2) / 6 * ((t + 2) / 6 - 1) = 2 * r + s * (7 * r + s * 2) ∧
    (t + 2) / 3 * ((t + 2) / 3 - 1) = 2 * R + t * R ∧
    (2 * t + 1) / 3 * ((2 * t + 1) / 3 - 1) = 2 * R + t * (4 * R) := by
  subst s
  dsimp only
  have h₁ : (10 * (9 * r + 1) + 2) / 6 = 15 * r + 2 := by omega
  have h₂ : (10 * (9 * r + 1) + 2) / 3 = 30 * r + 4 := by omega
  have h₃ : (2 * (10 * (9 * r + 1)) + 1) / 3 = 60 * r + 7 := by omega
  rw [h₁, h₂, h₃]
  simp only [show 15 * r + 2 - 1 = 15 * r + 1 by omega,
    show 30 * r + 4 - 1 = 30 * r + 3 by omega,
    show 60 * r + 7 - 1 = 60 * r + 6 by omega]
  exact ⟨by ring, by ring, by ring⟩

end OMA.A380974Proof

open OMA.A380974Proof

theorem OMA.solution : OMA.R_oeis_a380974_R1.H1 := by
  intro k
  let r := Nat.ofDigits 10 (List.replicate (2 + k) 1)
  have hs : 10^(2+k) = 9 * r + 1 := by
    simpa [r] using (nine_decimal_replicate (2+k) 1).symm
  have hn : 3 + k = (2 + k) + 1 := by omega
  have ht : (10 : ℕ)^(3+k) = 10 * 10^(2+k) := by rw [hn, pow_succ']
  have hr : Nat.ofDigits 10 (List.replicate (3+k) 1) = 10*r + 1 := by
    rw [hn, List.replicate_succ, Nat.ofDigits_cons]
    exact Nat.add_comm _ _
  obtain ⟨h₁, h₂, h₃⟩ := quotient_blocks (10^(2+k)) r hs
  dsimp only [OMA.S_oeis_a380974.P]
  refine ⟨?_, ?_, ?_, decimal_power_product (3+k) (by omega), ?_⟩
  · rw [ht, h₁]
    exact decimal_first_family (2+k) (by omega)
  · rw [ht, h₂]
    simpa only [ht, hr, one_mul] using
      decimal_two_runs (3+k) 2 1 (by omega) (by decide) (by decide) (by decide) (by decide)
  · rw [ht, h₃]
    simpa only [ht, hr] using
      decimal_two_runs (3+k) 2 4 (by omega) (by decide) (by decide) (by decide) (by decide)
  · simpa only [Nat.add_sub_cancel] using decimal_successor_product (3+k) (by omega)
