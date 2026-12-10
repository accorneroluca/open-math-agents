import OMAStatements.S_oeis_a338378

/-!
# A338378: continuation forces alternation

The sequence and conjecture are from OEIS A338378. Robert Israel observed
the parity pattern. Every even brilliant number is at most 14: it has a
factor 2, and the other factor must be a one-digit prime. The first two
terms are 4 and 6. Every fresh later semiprime is at least 9, so every
subsequent adjacent sum exceeds 14. Consequently the whole parity and
injectivity conclusions follow from existence of each greedy choice.
-/

namespace OMA.R_oeis_a338378_R2

open OMA.S_oeis_a338378

private def candidates (l : List ℕ) : Set ℕ :=
  {m | IsSemiprime m ∧ m ∉ l ∧ IsBrilliant (l.headD 0 + m)}

private abbrev Continues : Prop := ∀ k, (candidates (terms k)).Nonempty

private noncomputable def value (k : ℕ) := (terms k).headD 0

private theorem single_digit_prime {p : ℕ} (hp : p.Prime) (h : (Nat.digits 10 p).length = 1) :
    p ≤ 7 := by
  have : p < 10 := by simpa [h] using (Nat.lt_base_pow_length_digits (m := p) (by decide : 1 < 10))
  interval_cases p <;> first | decide | norm_num at hp

private theorem large_brilliant_odd {m : ℕ} (hm : IsBrilliant m) (large : 14 < m) :
    m % 2 = 1 := by
  obtain ⟨p, q, hp, hq, rfl, digits⟩ := hm
  rcases hp.eq_two_or_odd with rfl | oddp
  · have := single_digit_prime hq (digits.symm.trans (by decide))
    omega
  rcases hq.eq_two_or_odd with rfl | oddq
  · have := single_digit_prime hp (digits.trans (by decide))
    omega
  simp [Nat.mul_mod, oddp, oddq]

private theorem small {m : ℕ} (hm : IsSemiprime m) (bound : m < 9) : m = 4 ∨ m = 6 := by
  change m.primeFactorsList.length = 2 at hm
  interval_cases m <;> simp_all

private theorem prior {i k : ℕ} (hi : i ≤ k) : value i ∈ terms k := by
  induction k with
  | zero =>
    obtain rfl : i = 0 := by omega
    change 4 ∈ [4]
    simp
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le hi with rfl | h
    · simp [value, terms]
    · exact List.mem_cons.mpr (Or.inr (ih (by omega)))

private theorem chosen (h : Continues) (k : ℕ) : value (k+1) ∈ candidates (terms k) :=
  csInf_mem (h k)

private theorem second : value 1 = 6 := by
  have six : 6 ∈ candidates (terms 0) := by
    refine ⟨?_, by decide, 2, 5, by decide, by decide, rfl, by decide⟩
    change (6 : ℕ).primeFactorsList.length = 2
    simp
  have upper : value 1 ≤ 6 := Nat.sInf_le six
  have choice : value 1 ∈ candidates (terms 0) := csInf_mem ⟨6, six⟩
  rcases small choice.1 (by omega) with eq | eq
  · exact False.elim (choice.2.1 (by rw [eq]; decide))
  · exact eq

private theorem injective (h : Continues) : Function.Injective value := by
  have apart {i j : ℕ} (hij : i < j) : value i ≠ value j := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
    intro eq
    exact (chosen h k).2.1 (eq ▸ prior (show i ≤ k by omega))
  intro i j eq
  rcases lt_trichotomy i j with lt | rfl | lt
  · exact False.elim (apart lt eq)
  · rfl
  · exact False.elim (apart lt eq.symm)

private theorem semiprime (h : Continues) : ∀ k, IsSemiprime (value k)
  | 0 => by
    change (4 : ℕ).primeFactorsList.length = 2
    simp
  | k+1 => (chosen h k).1

private theorem continues_of_semiprime_values
    (maps : Set.MapsTo a {n : ℕ | 1 ≤ n} {m : ℕ | IsSemiprime m}) : Continues := by
  intro k
  by_contra empty
  have zero : a (k+2) = 0 := by
    change sInf (candidates (terms k)) = 0
    simp [Set.not_nonempty_iff_eq_empty.mp empty]
  have semi : IsSemiprime (a (k+2)) := maps (show 1 ≤ k+2 by omega)
  rw [zero] at semi
  exact (by simp : ¬ (0 : ℕ).primeFactorsList.length = 2) semi

/-- There is a fresh semiprime forming a brilliant sum with the newest stored term. -/
def H1 : Prop := ∀ k, ∃ m, IsSemiprime m ∧ m ∉ terms k ∧ IsBrilliant ((terms k).headD 0 + m)

/-- Every semiprime occurs at a positive index. -/
def H2 : Prop := Set.SurjOn a {n : ℕ | 1 ≤ n} {m : ℕ | IsSemiprime m}

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a338378.main := by
  intro h coverage
  have high {j : ℕ} (hj : 2 ≤ j) : 9 ≤ value j := by
    by_contra! low
    rcases small (semiprime h j) low with eq | eq
    · have := injective h (show value j = value 0 from eq)
      omega
    · have := injective h (eq.trans second.symm)
      omega
  have parity (k : ℕ) : value (k+1) % 2 = (k+2) % 2 := by
    induction k with
    | zero => rw [second]
    | succ k ih =>
      have lower : 6 ≤ value (k+1) := by
        cases k with
        | zero => exact second.ge
        | succ k => exact le_trans (by decide : 6 ≤ 9) (high (by omega))
      have nextBound := high (show 2 ≤ k+2 by omega)
      have odd := large_brilliant_odd (chosen h (k+1)).2.2 (by change 14 < value (k+1) + value (k+2); omega)
      change (value (k+1) + value (k+2)) % 2 = 1 at odd
      change value (k+2) % 2 = (k+3) % 2
      omega
  refine ⟨?_, ?_, ?_, coverage⟩
  · intro n hn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    simpa [a, value, Nat.add_assoc] using parity k
  · intro n _
    exact semiprime h (n-1)
  · intro i hi j hj eq
    change 1 ≤ i at hi
    change 1 ≤ j at hj
    change value (i-1) = value (j-1) at eq
    have := injective h eq
    omega

/-- The permutation conjecture alone implies Israel's parity observation. -/
theorem parity_of_permutation
    (perm : Set.BijOn a {n : ℕ | 1 ≤ n} {m : ℕ | IsSemiprime m}) :
    ∀ n : ℕ, 2 ≤ n → a n % 2 = n % 2 :=
  (main (continues_of_semiprime_values perm.mapsTo) perm.surjOn).1

end OMA.R_oeis_a338378_R2
