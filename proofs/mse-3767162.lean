import OMAStatements.S_mse_3767162

/-!
Following iakovnv and nerotulip90, clear the two denominators. For a prime
actually dividing n, n is already nonzero, and that same prime divides the
cleared numerator. The square multiplier changes its valuation by an even number.
-/
theorem OMA.solution : type_of% @OMA.S_mse_3767162.main := by
  rintro n ⟨a, b, h⟩
  have cleared : (n : ℚ) * (a.den * b.den)^2 = (a.num * b.den)^2 + (b.num * a.den)^2 := by
    rw [h, ← a.mul_den_eq_num, ← b.mul_den_eq_num]; ring
  have parity := Nat.eq_sq_add_sq_iff.1 ⟨(a.num * b.den).natAbs, (b.num * a.den).natAbs,
    by zify; simp only [sq_abs]; exact_mod_cast cleared⟩
  obtain ⟨x, y, e⟩ := Nat.eq_sq_add_sq_iff.2 fun q hq h3 => by
    obtain ⟨prime, dvd, hn⟩ := Nat.mem_primeFactors.1 hq
    have : Fact q.Prime := ⟨prime⟩
    have even := parity q (prime.mem_primeFactors (dvd_mul_of_dvd_left dvd _) (by positivity)) h3
    rw [padicValNat.mul hn (by positivity)] at even
    simpa [parity_simps] using even
  exact ⟨x, y, by exact_mod_cast e⟩
