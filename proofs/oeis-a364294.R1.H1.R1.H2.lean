import OMAReductions.R_oeis_a364294_R1_H1_R1

/- Large-product case of Antti Karttunen's OEIS A364294 conjecture,
isolated by @MBimrose and proved by @nunukim. The binary-run bound also
appears in @vick33's first reduction. Shortening by @accorneroluca, with Codex. -/

theorem OMA.solution : OMA.R_oeis_a364294_R1_H1_R1.H2 := by
  intro a i b j _ _ _ _ _ h
  apply ne_of_gt
  refine lt_of_lt_of_le ?_ (h.trans ?_)
  · have less : 2^i * (2^a + 1) - 1 < 2^i * (2^a + 2^a) := by
      refine lt_of_lt_of_le (Nat.sub_lt (by positivity) (by decide)) ?_
      exact Nat.mul_le_mul_left _ (Nat.add_le_add_left Nat.one_le_two_pow _)
    have step := Nat.mul_lt_mul_of_pos_left less (by positivity : 0 < 2^b)
    have bound := Nat.mul_le_mul_left (2^j) (Nat.succ_le_of_lt step)
    rw [show 2^j * (2^b * (2^i * (2^a + 2^a))) = 2^(a+b+i+j+1) by ring] at bound
    exact lt_of_lt_of_le (Nat.sub_lt (by positivity) (by decide)) bound
  · gcongr <;> apply Nat.add_two_le_nth_prime
