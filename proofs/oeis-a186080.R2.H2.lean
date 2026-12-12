import OMAReductions.R_oeis_a186080_R2

/-!
# The three longer decimal widths cannot occur

A palindromic root whose fourth power is palindromic forces a path through
the prefix tree. The kernel exhausts the three trees at depths 7, 94, and 2.
-/

namespace PalindromeWidth

theorem digit_at (k i : ℕ) (hi : i < (Nat.digits 10 k).length) :
    k / 10^i % 10 = (Nat.digits 10 k)[i] := by
  have hd : (Nat.digits 10 k)[i] < 10 :=
    Nat.digits_lt_base (by decide) (List.getElem_mem hi)
  rw [Nat.self_div_pow_eq_ofDigits_drop i k (by decide), List.drop_eq_getElem_cons hi,
    Nat.ofDigits_cons, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hd]

theorem reflected_digit {k d i : ℕ} (hlen : (Nat.digits 10 k).length = d+1)
    (hpal : (Nat.digits 10 k).reverse = Nat.digits 10 k) (hi : i ≤ d) :
    k / 10^(d-i) % 10 = k / 10^i % 10 := by
  rw [digit_at k (d-i) (by omega), digit_at k i (by omega)]
  have H := List.getElem_reverse (l := Nat.digits 10 k) (i := i)
    (by simpa only [List.length_reverse] using (show i < (Nat.digits 10 k).length by omega))
  simpa only [hpal, hlen, Nat.add_sub_cancel] using H.symm

theorem high_step {k d i : ℕ} (hlen : (Nat.digits 10 k).length = d+1)
    (hpal : (Nat.digits 10 k).reverse = Nat.digits 10 k) (hi : i ≤ d) :
    10*(k / 10^(d+1-i)) + k / 10^i % 10 = k / 10^(d-i) := by
  rw [← reflected_digit hlen hpal hi, show d+1-i = d-i+1 by omega, pow_succ,
    ← Nat.div_div_eq_div_mul]
  exact Nat.div_add_mod _ _

theorem residue_fourth_digit (k i : ℕ) :
    (k % 10^(i+1))^4 / 10^i % 10 = k^4 / 10^i % 10 := by
  rw [← Nat.mod_mul_right_div_self, ← Nat.mod_mul_right_div_self, ← pow_succ]
  exact congrArg (· / 10^i) ((Nat.mod_modEq k (10^(i+1))).pow 4)

theorem overlap_bounds (k w v A M E : ℕ) (hA : 0 < A) (hM : 0 < M) (hE : 0 < E)
    (hw : k/A = w) (hv : k^4/(A^4*M^3*E) = v) :
    w^4 < (v+1)*M^3*E ∧ v*M^3*E < (w+1)^4 := by
  have hB : 0 < A^4*M^3*E := Nat.mul_pos (Nat.mul_pos (Nat.pow_pos hA) (Nat.pow_pos hM)) hE
  have wlow : w*A ≤ k := hw ▸ Nat.div_mul_le_self k A
  have whigh : k < (w+1)*A := (Nat.div_lt_iff_lt_mul hA).mp (by omega)
  have vlow : v*(A^4*M^3*E) ≤ k^4 := hv ▸ Nat.div_mul_le_self _ _
  have vhigh : k^4 < (v+1)*(A^4*M^3*E) := (Nat.div_lt_iff_lt_mul hB).mp (by omega)
  constructor
  · apply Nat.lt_of_mul_lt_mul_right (a := A^4)
    calc w^4*A^4 = (w*A)^4 := (mul_pow _ _ _).symm
      _ ≤ k^4 := Nat.pow_le_pow_left wlow 4
      _ < (v+1)*(A^4*M^3*E) := vhigh
      _ = (v+1)*M^3*E*A^4 := by ring
  · apply Nat.lt_of_mul_lt_mul_right (a := A^4)
    calc v*M^3*E*A^4 = v*(A^4*M^3*E) := by ring
      _ ≤ k^4 := vlow
      _ < ((w+1)*A)^4 := Nat.pow_lt_pow_left whigh (by decide)
      _ = (w+1)^4*A^4 := mul_pow _ _ _

theorem leading_prefix_ge {n D i : ℕ} (hlen : (Nat.digits 10 n).length = D+1)
    (hi : i ≤ D) : 10^i ≤ n / 10^(D-i) := by
  apply (Nat.le_div_iff_mul_le (by positivity)).mpr
  rw [← pow_add, show i+(D-i) = D by omega]
  exact (Nat.lt_digits_length_iff (by decide : 1 < 10) n).mp (by omega)

/-- Every genuine root follows a retaining child. At full root width the
finite leaf test catches it, and every longer root would outlive the fuel. -/
theorem branch_sound (e k d : ℕ)
    (hL : (Nat.digits 10 k).length = d+1)
    (hW : (Nat.digits 10 (k^4)).length = 4*d+e+1)
    (hpal : (Nat.digits 10 k).reverse = Nat.digits 10 k)
    (hpow : (Nat.digits 10 (k^4)).reverse = Nat.digits 10 (k^4))
    (F : ℕ → ℕ → ℕ → ℕ → ℕ → Bool)
    (zero : ∀ M p r v, F 0 M p r v = false)
    (step : ∀ f M p r v b w rr vv : ℕ, b < 10 →
      w = 10*p+b → rr = r+b*M → vv = 10*v+rr^4/M%10 →
      M ≤ w → M ≤ vv → w^4 < (vv+1)*(M^3*10^e) → vv*(M^3*10^e) < (w+1)^4 →
      F (f+1) M p r v = true →
      (¬(w=rr ∧ 10^e*M^4 ≤ w^4 ∧ w^4 < 10*(10^e*M^4) ∧
        (Nat.digits 10 (w^4)).reverse = Nat.digits 10 (w^4))) ∧
        F f (10*M) w rr vv = true)
    (fuel : ℕ) (root : F fuel 1 0 0 0 = true) : False := by
  have root_lt : k < 10^(d+1) :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) k).mp hL.le
  have pow_lt : k^4 < 10^(4*d+e+1) :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) (k^4)).mp hW.le
  have trace : ∀ f i : ℕ, i ≤ d →
      F f (10^i) (k/10^(d+1-i)) (k%10^i) (k^4/10^(4*d+e+1-i)) ≠ true := by
    intro f
    induction f with
    | zero => intro i hi; simp [zero]
    | succ f ih =>
      intro i hi cert
      have hiW : i ≤ 4*d+e := by omega
      have wstep := (high_step hL hpal hi).symm
      have rstep : k % 10^(i+1) = k % 10^i + (k/10^i%10)*10^i := by
        rw [Nat.mod_pow_succ, Nat.mul_comm]
      have vstep : k^4/10^(4*d+e-i) =
          10*(k^4/10^(4*d+e+1-i))+(k%10^(i+1))^4/10^i%10 := by
        rw [residue_fourth_digit]; exact (high_step hW hpow hiW).symm
      have scale : (10^(d-i))^4*(10^i)^3*10^e = 10^(4*d+e-i) := by
        rw [← pow_mul, ← pow_mul, ← pow_add, ← pow_add]
        congr 1; omega
      obtain ⟨lo,up⟩ := overlap_bounds k (k/10^(d-i)) (k^4/10^(4*d+e-i))
        (10^(d-i)) (10^i) (10^e) (by positivity) (by positivity) (by positivity)
        rfl (by rw [scale])
      obtain ⟨no,more⟩ := step f _ _ _ _ (k/10^i%10) _ _ _ (Nat.mod_lt _ (by decide))
        wstep rstep vstep (leading_prefix_ge hL hi) (leading_prefix_ge hW hiW)
        (by simpa only [Nat.mul_assoc] using lo) (by simpa only [Nat.mul_assoc] using up) cert
      by_cases last : i=d
      · subst i
        have full : 10^e*(10^d)^4 = 10^(4*d+e) := by
          rw [← pow_mul, ← pow_add]; congr 1; omega
        have pow_lower : 10^(4*d+e) ≤ k^4 :=
          (Nat.lt_digits_length_iff (by decide : 1 < 10) _).mp (by omega)
        apply no
        simp only [Nat.sub_self, pow_zero, Nat.div_one, Nat.mod_eq_of_lt root_lt, full]
        exact ⟨True.intro, pow_lower, by simpa only [pow_succ'] using pow_lt, hpow⟩
      · apply ih (i+1) (by omega)
        simpa only [pow_succ', show d+1-(i+1) = d-i by omega,
          show 4*d+e+1-(i+1) = 4*d+e-i by omega] using more
  apply trace fuel 0 (Nat.zero_le _)
  simpa only [pow_zero, Nat.sub_zero, Nat.mod_one, Nat.div_eq_of_lt root_lt,
    Nat.div_eq_of_lt pow_lt] using root

private def safeRoot (e place w r : Nat) : Bool :=
  if w != r then true else
    let p := w ^ 4
    let lower := 10 ^ e * place ^ 4
    p < lower || 10 * lower ≤ p || (Nat.digits 10 p != (Nat.digits 10 p).reverse)

private def check (e : Nat) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, _, _, _ => false
  | fuel + 1, place, pref, reversed, leading =>
    (List.range 10).all fun digit =>
      let w := 10 * pref + digit
      let r := reversed + digit * place
      let v := 10 * leading + r ^ 4 / place % 10
      let scale := place ^ 3 * 10 ^ e
      if w < place || v < place || (v + 1) * scale ≤ w ^ 4 || (w + 1) ^ 4 ≤ v * scale
      then true
      else safeRoot e place w r && check e fuel (10 * place) w r v

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem extra_length_one : check 1 7 1 0 0 0 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem extra_length_three : check 3 2 1 0 0 0 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem extra_length_two : check 2 94 1 0 0 0 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_exhaustion {e : ℕ} (he : e=1 ∨ e=2 ∨ e=3) :
    ∃ F : ℕ → ℕ → ℕ → ℕ → ℕ → Bool,
      (∀ M p r v, F 0 M p r v = false) ∧
      (∀ f M p r v b w rr vv : ℕ, b < 10 →
        w = 10*p+b → rr = r+b*M → vv = 10*v+rr^4/M%10 →
        M ≤ w → M ≤ vv → w^4 < (vv+1)*(M^3*10^e) → vv*(M^3*10^e) < (w+1)^4 →
        F (f+1) M p r v = true →
        (¬(w=rr ∧ 10^e*M^4 ≤ w^4 ∧ w^4 < 10*(10^e*M^4) ∧
          (Nat.digits 10 (w^4)).reverse = Nat.digits 10 (w^4))) ∧
          F f (10*M) w rr vv = true) ∧
      ∃ fuel, F fuel 1 0 0 0 = true := by
  let F := check e
  refine ⟨F, fun _ _ _ _ => rfl, ?_, ?_⟩
  · intro f M p r v b w rr vv hb hw hr hv hM hV hlo hhi cert
    change (List.range 10).all _ = true at cert
    have hc := List.all_eq_true.mp cert b (List.mem_range.mpr hb)
    change (if (10*p+b) < M || 10*v+(r+b*M)^4/M%10 < M ||
      (10*v+(r+b*M)^4/M%10+1)*(M^3*10^e) ≤ (10*p+b)^4 ||
      (10*p+b+1)^4 ≤ (10*v+(r+b*M)^4/M%10)*(M^3*10^e) then true else
        (if (10*p+b) != (r+b*M) then true else
          (10*p+b)^4 < 10^e*M^4 || 10*(10^e*M^4) ≤ (10*p+b)^4 ||
            (Nat.digits 10 ((10*p+b)^4) != (Nat.digits 10 ((10*p+b)^4)).reverse)) &&
        F f (10*M) (10*p+b) (r+b*M) (10*v+(r+b*M)^4/M%10)) = true at hc
    rw [← hw, ← hr, ← hv] at hc
    simp only [not_lt.mpr hM, not_lt.mpr hV, not_le.mpr hlo, not_le.mpr hhi,
      decide_false, Bool.false_or, Bool.false_eq_true, if_false, Bool.and_eq_true] at hc
    refine ⟨?_, hc.2⟩
    rintro ⟨rfl,hl,hrng,hpal⟩
    have hfalse := hc.1
    simp [not_lt.mpr hl, not_le.mpr hrng, hpal] at hfalse
  · rcases he with rfl | rfl | rfl
    · exact ⟨7, extra_length_one⟩
    · exact ⟨94, extra_length_two⟩
    · exact ⟨2, extra_length_three⟩

theorem fourth_length_bounds {k d : ℕ} (hL : (Nat.digits 10 k).length = d+1) :
    4*d+1 ≤ (Nat.digits 10 (k^4)).length ∧
      (Nat.digits 10 (k^4)).length ≤ 4*d+4 := by
  have hlo : 10^d ≤ k :=
    (Nat.lt_digits_length_iff (by decide : 1 < 10) k).mp (by omega)
  have hhi : k < 10^(d+1) :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) k).mp hL.le
  constructor
  · apply (Nat.lt_digits_length_iff (by decide : 1 < 10) (k^4)).mpr
    rw [Nat.mul_comm 4 d, pow_mul]
    exact Nat.pow_le_pow_left hlo 4
  · apply (Nat.digits_length_le_iff (by decide : 1 < 10) (k^4)).mpr
    rw [show 4*d+4 = (d+1)*4 by omega, pow_mul]
    exact Nat.pow_lt_pow_left hhi (by decide)

theorem fourth_length_canonical {k d : ℕ} (hL : (Nat.digits 10 k).length = d+1)
    (hp : (Nat.digits 10 k).reverse = Nat.digits 10 k)
    (hp4 : (Nat.digits 10 (k^4)).reverse = Nat.digits 10 (k^4)) :
    (Nat.digits 10 (k^4)).length = 4*d+1 := by
  obtain ⟨hl,hu⟩ := fourth_length_bounds hL
  by_contra hn
  let e := (Nat.digits 10 (k^4)).length - (4*d+1)
  have he : e=1 ∨ e=2 ∨ e=3 := by dsimp [e]; omega
  have hW : (Nat.digits 10 (k^4)).length = 4*d+e+1 := by dsimp [e]; omega
  obtain ⟨F,z,s,f,h⟩ := finite_exhaustion he
  exact branch_sound e k d hL hW hp hp4 F z s f h

/-- All positive palindromic roots with palindromic fourth powers are classified. -/
theorem palindromic_root_classification (k d : ℕ) (hk : 0 < k)
    (hp : (Nat.digits 10 k).Palindrome) (hf : (Nat.digits 10 (k^4)).Palindrome)
    (hl : (Nat.digits 10 k).length = d+1) : k = 1 ∨ k = 10^d+1 :=
  OMA.R_oeis_a186080_R2.same_length_classifies k d hk hp hf hl
    (fourth_length_canonical hl hp.reverse_eq hf.reverse_eq)

end PalindromeWidth

theorem OMA.solution : OMA.R_oeis_a186080_R2.H2 := by
  intro k d hL hp hp4
  exact PalindromeWidth.fourth_length_canonical hL hp hp4
