import OMAStatements.S_oeis_a328412

/-!
# Unbounded multiplicities and a prime-pattern reduction for A328412

The paper proves the prime-pair input for unboundedness with Maynard's theorem.
For exact multiplicities it gives an arithmetic counting formula for large
prime parameters and derives the prescribed patterns from Dickson's conjecture.
-/

namespace OMA.R_oeis_a328412_R2

open OMA.S_oeis_a328412
open scoped Classical

private def fiber (n : ℕ) : Set ℕ :=
  {m : ℕ | Nonempty ((ZMod m)ˣ ≃* Multiplicative (ZMod 2 × ZMod (2 * n)))}

private theorem totient_bound (m : ℕ) :
    m ≤ 2 * m.totient ^ 2 ∧ (Odd m → m ≤ m.totient ^ 2) := by
  induction m using Nat.recOnPrimeCoprime with
  | zero => simp
  | prime_pow p e hp =>
    cases e with
    | zero => simp
    | succ k =>
      rw [Nat.totient_prime_pow_succ hp]
      have hu : 1 ≤ p ^ k := Nat.one_le_pow _ _ hp.pos
      by_cases htwo : p = 2
      · subst p
        simp only [Nat.reduceSub, mul_one, pow_succ]
        constructor
        · nlinarith [Nat.mul_le_mul_right (2 ^ k) hu]
        · intro ho
          exact ((by decide : ¬ Odd 2) (Nat.odd_mul.mp ho).2).elim
      · have hp' : 3 ≤ p := by have := hp.two_le; omega
        have hsq : p ≤ (p - 1) ^ 2 := by
          have h : p = (p - 1) + 1 := by omega
          nlinarith [Nat.mul_le_mul_right (p - 1) (show 2 ≤ p - 1 by omega)]
        have hbound : p ^ (k + 1) ≤ (p ^ k * (p - 1)) ^ 2 := by
          calc
            p ^ (k + 1) = p ^ k * p := pow_succ _ _
            _ ≤ p ^ k * (p - 1) ^ 2 := Nat.mul_le_mul_left _ hsq
            _ ≤ (p ^ k * (p - 1)) ^ 2 := by
              rw [mul_pow]
              exact Nat.mul_le_mul_right _ (by nlinarith [Nat.mul_le_mul_right (p ^ k) hu])
        exact ⟨by omega, fun _ => hbound⟩
  | coprime a b _ _ hab ha hb =>
    rw [Nat.totient_mul hab, mul_pow]
    have hor : Odd a ∨ Odd b := by
      by_contra! h
      exact (Nat.not_coprime_of_dvd_of_dvd (by decide : 1 < 2)
        ((even_iff_two_dvd.mp (Nat.not_odd_iff_even.mp h.1)))
        ((even_iff_two_dvd.mp (Nat.not_odd_iff_even.mp h.2)))) hab
    constructor
    · rcases hor with h | h
      · calc
          a * b ≤ a.totient ^ 2 * (2 * b.totient ^ 2) := Nat.mul_le_mul (ha.2 h) hb.1
          _ = _ := by ring
      · calc
          a * b ≤ (2 * a.totient ^ 2) * b.totient ^ 2 := Nat.mul_le_mul ha.1 (hb.2 h)
          _ = _ := by ring
    · intro h
      exact Nat.mul_le_mul (ha.2 (Nat.odd_mul.mp h).1) (hb.2 (Nat.odd_mul.mp h).2)

theorem finite_fiber {n : ℕ} (hn : 0 < n) : (fiber n).Finite := by
  apply (Set.finite_le_nat (2 * (4 * n) ^ 2)).subset
  intro m hm
  by_cases hm0 : m = 0
  · simp [hm0]
  have : NeZero m := ⟨hm0⟩
  have : NeZero (2 * n) := ⟨by omega⟩
  obtain ⟨e⟩ := hm
  have hcard := Nat.card_congr e.toEquiv
  change Nat.card (ZMod m)ˣ = Nat.card (ZMod 2 × ZMod (2 * n)) at hcard
  rw [Nat.card_eq_fintype_card, ZMod.card_units_eq_totient, Nat.card_prod,
    Nat.card_eq_fintype_card, ZMod.card, Nat.card_eq_fintype_card, ZMod.card] at hcard
  change m ≤ 2 * (4 * n) ^ 2
  have he : m.totient = 4 * n := by omega
  simpa [he] using (totient_bound m).1

private noncomputable def primeUnits (a : ℕ) (hp : (2*a+1).Prime) (ha : 0 < a) :
    (ZMod (2*a+1))ˣ ≃* Multiplicative (ZMod (2*a)) := by
  haveI : Fact (2*a+1).Prime := ⟨hp⟩
  haveI : NeZero (2*a) := ⟨by omega⟩
  apply mulEquivOfCyclicCardEq
  change Nat.card (ZMod (2*a+1))ˣ = Nat.card (ZMod (2*a))
  rw [Nat.card_eq_fintype_card, ZMod.card_units_eq_totient, Nat.totient_prime hp,
    Nat.card_eq_fintype_card, ZMod.card]
  omega

theorem semiprime_units {a b : ℕ} (ho : Odd a) (hc : a.Coprime b)
    (hp : (2*a+1).Prime) (hq : (2*b+1).Prime) (hlt : a < b) :
    (2*a+1)*(2*b+1) ∈ fiber (a*b) := by
  have ha : 0 < a := ho.pos
  have hb : 0 < b := by omega
  have hd : (2*a+1).Coprime (2*b+1) :=
    (Nat.coprime_primes hp hq).mpr (by omega)
  let e := (Units.mapEquiv (ZMod.chineseRemainder hd).toMulEquiv).trans MulEquiv.prodUnits
  let g := ((primeUnits a hp ha).prodCongr (primeUnits b hq hb)).trans
    (MulEquiv.prodMultiplicative (ZMod (2*a)) (ZMod (2*b))).symm
  have hcop := ho.coprime_two_right.mul_right hc
  let r := ((ZMod.chineseRemainder ho.coprime_two_left).toAddEquiv.prodCongr
    (AddEquiv.refl (ZMod (2*b)))).trans AddEquiv.prodAssoc
  let s := (AddEquiv.refl (ZMod 2)).prodCongr (ZMod.chineseRemainder hcop).toAddEquiv.symm
  have iso := e.trans (g.trans (r.trans s).toMultiplicative)
  change Nonempty ((ZMod ((2*a+1)*(2*b+1)))ˣ ≃* Multiplicative (ZMod 2 × ZMod (2*(a*b))))
  rw [show 2*(a*b) = a*(2*b) by ring]
  exact ⟨iso⟩

/-- Prime pairs with a common product of coprime half-orders. The paper derives
arbitrarily large such families from Maynard's theorem. -/
def PrimePairs : Prop := ∀ K : ℕ, ∃ n : ℕ, 0 < n ∧ ∃ pairs : Finset (ℕ × ℕ),
  K < pairs.card ∧ ∀ z ∈ pairs, Odd z.1 ∧ z.1.Coprime z.2 ∧ z.1*z.2 = n ∧
    (2*z.1+1).Prime ∧ (2*z.2+1).Prime ∧ z.1 < z.2

theorem unbounded (h : PrimePairs) (K : ℕ) : ∃ n : ℕ, 1 ≤ n ∧ K < c n := by
  classical
  obtain ⟨n, hn, s, hcard, hs⟩ := h K
  let f : ℕ × ℕ → ℕ := fun z => (2*z.1+1)*(2*z.2+1)
  have hinj : Set.InjOn f (s : Set (ℕ × ℕ)) := by
    intro x hx y hy he
    obtain ⟨_, _, _, hx1, hx2, hxo⟩ := hs x hx
    obtain ⟨_, _, _, hy1, hy2, hyo⟩ := hs y hy
    change (2*x.1+1)*(2*x.2+1) = (2*y.1+1)*(2*y.2+1) at he
    have hdiv : 2*x.1+1 ∣ (2*y.1+1)*(2*y.2+1) := he ▸ dvd_mul_right _ _
    rcases hx1.dvd_mul.mp hdiv with h | h
    · have h1 := (Nat.prime_dvd_prime_iff_eq hx1 hy1).mp h
      rw [h1] at he
      have h2 := Nat.eq_of_mul_eq_mul_left hy1.pos he
      exact Prod.ext (by omega) (by omega)
    · have h1 := (Nat.prime_dvd_prime_iff_eq hx1 hy2).mp h
      rw [h1, Nat.mul_comm (2*y.1+1)] at he
      have h2 := Nat.eq_of_mul_eq_mul_left hy2.pos he
      omega
  have sub : (↑(s.image f) : Set ℕ) ⊆ fiber n := by
    intro m hm
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hm
    obtain ⟨ho, hc, heq, hp, hq, hlt⟩ := hs z hz
    rw [← heq]
    exact semiprime_units ho hc hp hq hlt
  have hh := Set.ncard_le_ncard sub (finite_fiber hn)
  rw [Set.ncard_coe_finset, Finset.card_image_of_injOn hinj] at hh
  exact ⟨n, hn, hcard.trans_le hh⟩

private def halfCount (d : ℕ) : ℕ :=
  ((Finset.range (4*d+1)).filter (fun u => Odd u ∧ IsPrimePow u ∧ u.totient = 2*d)).card

/-- Nontrivial unitary divisors whose complementary affine form is prime. -/
private def contributing (D r : ℕ) : Finset ℕ :=
  D.divisors.filter fun d => d ≠ 1 ∧ d.Coprime (D / d) ∧ (2*(D/d)*r+1).Prime

/-- The classification of rank-two unit groups at odd prime parameters.
The accompanying paper proves this identity and the separate small value. -/
def CountingLaw : Prop := c 4 = 1 ∧ ∀ D : ℕ, Odd D → ∃ X : ℕ,
  ∀ r : ℕ, X ≤ r → r.Prime → r.Coprime D →
    c (D*r) = (if (2*D*r+1).Prime then 3 else 0) +
      2 * ∑ d ∈ contributing D r, halfCount d

/-- An entirely arithmetic prime pattern, obtained from the stated version
of Dickson's conjecture by the progression construction in the paper. -/
def PrescribedPatterns : Prop := ∀ s : ℕ, ∀ extra : Bool,
  ∃ D : ℕ, Odd D ∧ ∃ chosen : Finset ℕ, chosen.card = s ∧
    (∀ d ∈ chosen, halfCount d = 1) ∧ ∀ X : ℕ, ∃ r : ℕ,
      X ≤ r ∧ r.Prime ∧ r.Coprime D ∧ contributing D r = chosen ∧
      ((2*D*r+1).Prime ↔ extra = true)

theorem realizes (law : CountingLaw) (pattern : PrescribedPatterns) (s : ℕ) (extra : Bool) :
    ∃ n : ℕ, 1 ≤ n ∧ c n = (if extra then 3 else 0) + 2*s := by
  obtain ⟨D, hD, chosen, hs, hweight, hr⟩ := pattern s extra
  obtain ⟨X, hX⟩ := law.2 D hD
  obtain ⟨r, hrX, hp, hc, hchosen, hprime⟩ := hr X
  refine ⟨D*r, Nat.mul_pos hD.pos hp.pos, ?_⟩
  rw [hX r hrX hp hc, hchosen, if_congr hprime rfl rfl]
  have hsum : ∑ d ∈ chosen, halfCount d = s := by
    calc
      _ = ∑ _d ∈ chosen, (1 : ℕ) := Finset.sum_congr rfl hweight
      _ = s := by simp [hs]
  rw [hsum]

theorem main (law : CountingLaw) (pattern : PrescribedPatterns) :
    (∀ v : ℕ, ∃ n : ℕ, 1 ≤ n ∧ c n = v) ∧ (∀ B : ℕ, ∃ n : ℕ, 1 ≤ n ∧ B < c n) := by
  have surj (v : ℕ) : ∃ n : ℕ, 1 ≤ n ∧ c n = v := by
    by_cases h : v % 2 = 0
    · obtain ⟨n, hn, hv⟩ := realizes law pattern (v/2) false
      exact ⟨n, hn, by simp at hv; omega⟩
    by_cases one : v = 1
    · exact ⟨4, by decide, law.1.trans one.symm⟩
    obtain ⟨n, hn, hv⟩ := realizes law pattern ((v-3)/2) true
    exact ⟨n, hn, by simp at hv; omega⟩
  refine ⟨surj, fun B => ?_⟩
  obtain ⟨n, hn, hval⟩ := surj (B+1)
  exact ⟨n, hn, by omega⟩

end OMA.R_oeis_a328412_R2
