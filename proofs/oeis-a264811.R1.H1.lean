import OMAReductions.R_oeis_a264811_R1

/- A descent check for the two possible phases of the alternating
Collatz map. Every starting value up to 10000 descends to a smaller
one or reaches a checked point of an orbit with period dividing six. -/

open OMA.S_oeis_a264811

private def advance (s : ℕ × Bool) : ℕ × Bool :=
  if s.1 % 2 = 0 then (s.1 / 2, s.2)
  else if s.2 then (5*s.1+1, false) else (3*s.1+1, true)

/- Each odd update produces an even number. Combine it with one division
by two, so each shortened update removes one binary digit. After seven
updates the low seven bits and the phase determine the affine formula. -/
private def half (s : ℕ × Bool) : ℕ × Bool :=
  if s.1 % 2 = 0 then (s.1/2, s.2)
  else if s.2 then ((5*s.1+1)/2, false) else ((3*s.1+1)/2, true)

private def phaseMultiplierA264811 (s : ℕ × Bool) : ℕ :=
  if s.1 % 2 = 0 then 1 else if s.2 then 5 else 3

private theorem half_shift (s : ℕ × Bool) (q : ℕ) :
    half (s.1 + 2*q,s.2) = ((half s).1 + phaseMultiplierA264811 s*q,(half s).2) := by
  obtain ⟨x,b⟩ := s
  have par : (x + 2*q) % 2 = x % 2 := by omega
  cases b <;> by_cases h : x % 2 = 0 <;> simp [half, phaseMultiplierA264811, par, h] <;> omega

private def affine : ℕ → ℕ × Bool → ℕ × (ℕ × Bool)
  | 0, s => (1, s)
  | d+1, s => ((affine d (half s)).1 * phaseMultiplierA264811 s, (affine d (half s)).2)

private theorem affine_shift (d : ℕ) (s : ℕ × Bool) (q : ℕ) :
    (half^[d]) (s.1+2^d*q,s.2) =
      ((affine d s).2.1 + (affine d s).1*q,(affine d s).2.2) := by
  induction d generalizing s q with
  | zero => simp [affine]
  | succ d ih =>
    have pow : 2^(d+1)*q = 2*(2^d*q) := by ring
    rw [Function.iterate_succ_apply, pow, half_shift]
    rw [show phaseMultiplierA264811 s * (2^d*q) = 2^d*(phaseMultiplierA264811 s*q) by ring, ih]
    simp only [affine, Nat.mul_assoc]

private def coefficients : Nat := 0x46502a300e100e100e100e1004b00e1004b02a3004b002d0465002d004b002d000f000f000f02a3004b000f004b000f000f02a300e1002d0465002d000f000f0d2f02a3000f000f046500e1000f00e100e10d2f004b000f046502a3004b000f046500e1000502a300e1000f00e1000f004b002d0465002d0d2f00e10005000f004b02a3046500e10465000f000f000f004b00e100e100e10d2f002d000f00e100e1002d00e102a3000f0003000f0003000f00e100e100e141eb00e1000f000300e1002d00e1002d0d2f00e1000500e100e10d2f004b000f004b002d004b000f004b02a3004b002d0465002d0465002d000f00e1046500e100e10d2f0005000300e100e1004b02a3004b002d00e1002d000f0d2f00e1000f00e100e1000f000f004b002d004b00e100e1002d00e1002d00050d2f0465000f0d2f00e10005002d046500e1004b002d00e102a3004b02a3046502a3000f000300e100e1000f000300e1002d000f00e1004b002d004b002d00e100e10d2f00e1046502a3000f000300e10d2f00e1002d00e1002d004b002d00e102a30465002d0465000f0005002d004b00e1004b0d2f004b000f004b000f004b02a3004b002d0d2f02a3004b000f046500e1004b00e10465002d000f002d004b278d00e1002d00e100e100e1002d00e100e1000f00e100e100e100e100e1004b02a300e102a3046502a300010001
private def offsets : Nat := 0x8c6054501c101c001bb01be009401be00920519009000590858005700920059001d001c001d04eb008a001c008a001c001d04c50195005307ca0051001d001c1703049d001b001a07860184001b0184017d162c007e001a07400461007e001a0722016e0008044301670018016700180076004706ca0047141501580008001a007003f3068c0150066e001600170016006c01420141014612710041001701460137003f013703990015000500150005001501260125012853e401200015000501190039011900390ffb011400060114010d0f94005800120056003500580012005402f90056003304ca003304ca0033001100ee049800ee00e70d940006000500e100e0004a029f0048002d00dd002d000f0c4a00d1000e00cb00ce000f000e00420029004200c200bf002900bf002900040aa60380000c0a3100b000040029034600a80038002300a101eb003801eb030801cd000b000300930094000b0003008d001d000b008a002c001d002c001d0083007e0731007e024c0167000b00030071068c006f001700690017002400170065012501dc001501c0000600020015001c0056001c04ca001a0006001a0006001a00d10016000f039900bf001a0006011400380012003800ee000b0005000b000e07310029000b002300240029000b001d001c0003001a0015001a0015001a00060029000b0029001a001500010000

private def field (table i : Nat) : Nat := (table / 2^(16*i)) % 65536

private def entry (r : Nat) (b : Bool) : Nat × (Nat × Bool) :=
  let i := 2*r + (if b then 1 else 0)
  let off := field offsets i
  (field coefficients i,(off/2,decide (off%2 = 1)))

private theorem entry_correct (r : ℕ) (hr : r < 128) (b : Bool) :
    entry r b = affine 7 (r,b) := by
  have cert : (List.range 128).all (fun i =>
      (entry i false == affine 7 (i,false)) && (entry i true == affine 7 (i,true))) = true := by
    decide +kernel
  have both := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp cert r (List.mem_range.mpr hr))
  cases b
  · exact of_decide_eq_true (by simpa using both.1)
  · exact of_decide_eq_true (by simpa using both.2)

private def hop (s : ℕ × Bool) : ℕ × Bool :=
  let e := entry (s.1 % 128) s.2
  (e.2.1 + e.1*(s.1/128),e.2.2)

private theorem hop_eq (s : ℕ × Bool) : hop s = (half^[7]) s := by
  obtain ⟨x,b⟩ := s
  have h := affine_shift 7 (x%128,b) (x/128)
  change (half^[7]) (x%128+2^7*(x/128),b) = _ at h
  have index : x%128+2^7*(x/128) = x := by norm_num; omega
  rw [index] at h
  unfold hop
  simp only [entry_correct (x%128) (by omega) b]
  exact h.symm

private def anchor (s : ℕ × Bool) : Bool :=
  s.1 == 0 || s.1 == 7 || (s.1 == 5 && s.2)

private def hopCode (c : Nat) : Nat :=
  let i := c%256
  2 * field coefficients i * (c/256) + field offsets i

private def strictNat (n : Nat) (k : Nat → Bool) : Bool :=
  match n with | 0 => k 0 | j+1 => k (j+1)

@[simp] private theorem strictNat_eq (n : Nat) (k : Nat → Bool) : strictNat n k = k n := by
  cases n <;> rfl

private def goalCode (bound c : Nat) : Bool := c < 2*bound || c < 2 || c == 11 || c == 14 || c == 15

private def walk (bound : Nat) : Nat → Nat → Bool
  | 0, _ => false
  | fuel+1, c => if goalCode bound c then true else strictNat (hopCode c) (walk bound fuel)

private def row (n : Nat) : Bool := walk n 1140 (2*n) && walk n 1140 (2*n+1)

private def pack (s : Nat × Bool) : Nat := 2*s.1 + (if s.2 then 1 else 0)

private theorem hopCode_eq (s : Nat × Bool) : hopCode (pack s) = pack (hop s) := by
  obtain ⟨x,b⟩ := s
  let t : Nat := if b then 1 else 0
  have hr : (2*x+t)%256 = 2*(x%128)+t := by cases b <;> simp [t] <;> omega
  have hd : (2*x+t)/256 = x/128 := by cases b <;> simp [t] <;> omega
  let i := 2*(x%128)+t
  let off := field offsets i
  have hoff : 2*(off/2) + (if decide (off%2=1) then 1 else 0) = off := by
    split <;> rename_i h <;> simp at h <;> omega
  change 2*field coefficients ((2*x+t)%256)*((2*x+t)/256) + field offsets ((2*x+t)%256) =
    2*(off/2 + field coefficients i*(x/128)) + (if decide (off%2=1) then 1 else 0)
  rw [hr, hd]
  change 2*field coefficients i*(x/128) + off = _
  simp only [Nat.mul_add, Nat.mul_assoc]
  omega

private theorem goalCode_sound (n : Nat) (s : Nat × Bool) (h : goalCode n (pack s) = true) :
    s.1 < n ∨ anchor s = true := by
  obtain ⟨x,b⟩ := s
  cases b <;> simp_all [goalCode, pack, anchor] <;> omega

private def Settles (s : ℕ × Bool) : Prop :=
  ∃ k : ℕ, (step^[k+6]) s = (step^[k]) s

private theorem anchor_settles (s : ℕ × Bool) (hs : anchor s = true) : Settles s := by
  obtain ⟨x, b⟩ := s
  cases b with
  | false =>
    have h : x = 0 ∨ x = 7 := by simpa [anchor] using hs
    rcases h with rfl | rfl <;> exact ⟨0, by decide +kernel⟩
  | true =>
    have h : (x = 0 ∨ x = 7) ∨ x = 5 := by simpa [anchor] using hs
    rcases h with (rfl | rfl) | rfl <;> exact ⟨0, by decide +kernel⟩

private theorem settles_before (s : ℕ × Bool) (h : Settles (advance s)) : Settles s := by
  have align : advance s = step s := by simp only [advance, step, Nat.even_iff]
  obtain ⟨k, hk⟩ := h
  refine ⟨k+1, ?_⟩
  rw [show k+1+6 = (k+6)+1 by omega, Function.iterate_succ_apply step (k+6) s,
    Function.iterate_succ_apply step k s, ← align]
  exact hk

private theorem settles_before_half (s : ℕ × Bool) (h : Settles (half s)) : Settles s := by
  obtain ⟨x,b⟩ := s
  by_cases he : x%2 = 0
  · apply settles_before
    simpa [half, advance, he] using h
  · apply settles_before
    apply settles_before
    have h3 : (3*x+1)%2 = 0 := by omega
    have h5 : (5*x+1)%2 = 0 := by omega
    cases b <;> simpa [advance, half, he, h3, h5] using h

private theorem settles_before_many (d : ℕ) (s : ℕ × Bool) (h : Settles ((half^[d]) s)) :
    Settles s := by
  induction d generalizing s with
  | zero => exact h
  | succ d ih =>
    apply settles_before_half
    exact ih (half s) h

private theorem walk_sound (n : ℕ) (smaller : ∀ x < n, ∀ b, Settles (x, b))
    (fuel : ℕ) (s : ℕ × Bool) (ok : walk n fuel (pack s) = true) : Settles s := by
  induction fuel generalizing s with
  | zero => simp [walk] at ok
  | succ fuel ih =>
    by_cases h : goalCode n (pack s) = true
    · rcases goalCode_sound n s h with h | h
      · exact smaller s.1 h s.2
      · exact anchor_settles s h
    have next : Settles (hop s) := by
      apply ih
      rw [← hopCode_eq]
      simpa [walk, h] using ok
    rw [hop_eq] at next
    exact settles_before_many 7 s next

private def window (j : ℕ) : Bool :=
  (List.range 1000).all fun i => row (1000*j+i)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_0 : window 0 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_1 : window 1 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_2 : window 2 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_3 : window 3 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_4 : window 4 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_5 : window 5 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_6 : window 6 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_7 : window 7 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_8 : window 8 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
private theorem checked_9 : window 9 = true := by decide +kernel

private theorem checked_block (j : ℕ) (h : j < 10) : window j = true := by
  interval_cases j
  · exact checked_0
  · exact checked_1
  · exact checked_2
  · exact checked_3
  · exact checked_4
  · exact checked_5
  · exact checked_6
  · exact checked_7
  · exact checked_8
  · exact checked_9

set_option maxRecDepth 100000 in
private theorem final_row : row 10000 = true := by decide +kernel

private theorem checked (n : ℕ) (hn : n ≤ 10000) : row n = true := by
  by_cases e : n = 10000
  · subst n
    exact final_row
  have hw := checked_block (n/1000) (by omega)
  have hr := List.all_eq_true.mp hw (n%1000) (List.mem_range.mpr (by omega))
  have index : 1000 * (n/1000) + n%1000 = n := by omega
  exact Eq.mp (congrArg (fun i => row i = true) index) hr

private theorem all_settle (n : ℕ) (hb : n ≤ 10000) (b : Bool) : Settles (n, b) := by
  induction n using Nat.strong_induction_on generalizing b with
  | h n ih =>
    have hc := checked n hb
    have both := Bool.and_eq_true_iff.mp hc
    apply walk_sound n (fun x hx flag => ih x hx (by omega) flag) 1140
    cases b
    · simpa [pack] using both.1
    · simpa [pack] using both.2

theorem OMA.solution : OMA.R_oeis_a264811_R1.H1 := by
  intro n _ hb
  obtain ⟨N, hcycle⟩ := all_settle n hb false
  refine Or.inr ⟨N, 6, by decide, ?_⟩
  intro k hk
  let d := k-N
  have he : d+N = k := by dsimp [d]; omega
  change ((step^[k+6]) (n,false)).1 = ((step^[k]) (n,false)).1
  rw [← he, Nat.add_assoc, Function.iterate_add_apply step d (N+6), hcycle,
    ← Function.iterate_add_apply]
