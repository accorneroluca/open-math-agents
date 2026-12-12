import OMAStatements.S_oeis_a194184

/-!
# A three-sign criterion for nonzero A194184 terms

H1 follows from the prime number theorem. H3 is the fixed-gap upper-bound
sieve. H2 concerns one local pattern at ordinary primes. Under Bernoulli
frequencies for merged prime and twice-prime events its proportion is 4/9,
which is smaller than the required 9/20.
-/

namespace OMA.R_oeis_a194184_R1

open OMA.S_oeis_a194184
open scoped Classical

def points (P : ℕ → Prop) [DecidablePred P] (x : ℕ) : Finset ℕ :=
  (Finset.Icc 1 x).filter P

def Gap (r p : ℕ) : Prop := ∀ z : ℕ, r < z → z < p → ¬z.Prime

/-- In the merged event word, the sign centered at p and its two neighbors are plus.
The first prime can contribute a single endpoint exception. -/
def Triple (p : ℕ) : Prop :=
  p.Prime ∧ (∀ r : ℕ, r.Prime → r < p → Gap r p → f r < f p) ∧
    ∀ q : ℕ, q.Prime → p < q → Gap p q → f p ≤ f (q - 1)

def Close (b p : ℕ) : Prop := p.Prime ∧ ∃ q : ℕ, q.Prime ∧ q < p ∧ p ≤ q + b

def H1 : Prop :=
  (∀ n : ℕ, ∃ r : ℕ, ∀ x : ℕ, r ≤ x → n ≤ f x) ∧
  ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → 10 * Nat.primeCounting (R N) ≤ 21 * N

def H2 : Prop := ∃ X₀ : ℕ, ∀ X : ℕ, X₀ ≤ X →
  20 * (points Triple X).card ≤ 9 * Nat.primeCounting X

def H3 : Prop := ∀ b : ℕ, ∃ X₀ : ℕ, ∀ X : ℕ, X₀ ≤ X →
  100 * (points (Close b) X).card ≤ Nat.primeCounting X

private theorem permanent (h : H1) (n : ℕ) : ∀ x : ℕ, R n ≤ x → n ≤ f x :=
  csInf_mem (show {r : ℕ | ∀ x : ℕ, r ≤ x → n ≤ f x}.Nonempty from h.1 n)

private theorem crossing (h : H1) {n : ℕ} (hn : 0 < n) :
    (R n).Prime ∧ f (R n) = n := by
  have hl := permanent h n (R n) le_rfl
  have hp : R n ≠ 0 := by
    intro he
    rw [he] at hl
    simp [f] at hl
    omega
  obtain ⟨x, hx⟩ := Nat.exists_eq_succ_of_ne_zero hp
  have hprev : f x < n := by
    by_contra! hle
    have hcut : R n ≤ x := csInf_le' (show x ∈ {r : ℕ | ∀ t : ℕ, r ≤ t → n ≤ f t} from
      fun t ht => by
        by_cases he : x = t
        · exact he ▸ hle
        · exact permanent h n t (by omega))
    omega
  have hπ : Nat.primeCounting (x + 1) = Nat.primeCounting x + if (x + 1).Prime then 1 else 0 :=
    Nat.count_succ Nat.Prime (x + 1)
  have hhalf := Nat.monotone_primeCounting (show x / 2 ≤ (x + 1) / 2 by omega)
  rw [hx] at hl ⊢
  simp only [Nat.succ_eq_add_one] at hl ⊢
  unfold f at hprev hl ⊢
  by_cases hp : (x + 1).Prime
  · rw [if_pos hp] at hπ
    exact ⟨hp, by omega⟩
  · rw [if_neg hp] at hπ
    omega

private theorem monoR (h : H1) {m n : ℕ} (hmn : m ≤ n) : R m ≤ R n :=
  csInf_le' (show R n ∈ {r : ℕ | ∀ x : ℕ, r ≤ x → m ≤ f x} from
    fun x hx => hmn.trans (permanent h n x hx))

private theorem second (h : H1) {n : ℕ} (hn : 0 < n) :
    (R2 n).Prime ∧ R2 n ≤ R n := by
  let t := {p : ℕ | p.Prime ∧ ∀ x : ℕ, x.Prime → p ≤ x → n ≤ f x}
  have hm : R n ∈ t := ⟨(crossing h hn).1, fun x _ hx => permanent h n x hx⟩
  exact ⟨(csInf_mem (show t.Nonempty from ⟨R n, hm⟩)).1, csInf_le' hm⟩

theorem zero_forces_triple (h : H1) {n : ℕ} (hn : 0 < n) (hz : R2 n = R n) : Triple (R n) := by
  obtain ⟨hp, heq⟩ := crossing h hn
  refine ⟨hp, ?_, ?_⟩
  · intro r hr hrp hgap
    rw [heq]
    by_contra! hle
    have hm : R2 n ≤ r := csInf_le' (show r ∈ {p : ℕ | p.Prime ∧
      ∀ z : ℕ, z.Prime → p ≤ z → n ≤ f z} from ⟨hr, fun z hz' hrz => by
        by_cases hrzEq : r = z
        · exact hrzEq ▸ hle
        by_cases hzp : R n ≤ z
        · exact permanent h n z hzp
        · exact False.elim (hgap z (by omega) (by omega) hz')⟩)
    omega
  · intro q _ hq _
    rw [heq]
    exact permanent h n _ (by omega)

/-- A fixed positive fraction of the differences exceed every fixed bound. -/
theorem many_large (hg : H1) (ht : H2) (hs : H3) (b : ℕ) :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → N ≤ 100 * (points (fun n => (b : ℤ) < a n) N).card := by
  classical
  obtain ⟨N₁, hN₁⟩ := hg.2
  obtain ⟨X₂, hX₂⟩ := ht
  obtain ⟨X₃, hX₃⟩ := hs b
  refine ⟨N₁ + X₂ + X₃ + 2, ?_⟩
  intro N hN
  have hlevel := (crossing hg (show 0 < N by omega)).2
  have hπ : Nat.primeCounting (R N) ≤ R N + 1 := Nat.count_le Nat.Prime
  unfold f at hlevel
  have htr := hX₂ (R N) (by omega)
  have hcl := hX₃ (R N) (by omega)
  have hdr := hN₁ N (by omega)
  let small := points (fun n => ¬(b : ℤ) < a n) N
  let candidates := points Triple (R N) ∪ points (Close b) (R N)
  have hinj : small.card ≤ candidates.card := by
    apply Finset.card_le_card_of_injOn R
    · intro n hn
      obtain ⟨hI, hb⟩ := Finset.mem_filter.mp (show n ∈ small from hn)
      obtain ⟨hn', hnN⟩ := Finset.mem_Icc.mp hI
      have hr := crossing hg (show 0 < n by omega)
      have hr₂ := second hg (show 0 < n by omega)
      have hR : R n ∈ Finset.Icc 1 (R N) :=
        Finset.mem_Icc.mpr ⟨hr.1.one_le, monoR hg hnN⟩
      by_cases heq : R2 n = R n
      · exact Finset.mem_union.mpr (Or.inl (Finset.mem_filter.mpr
          ⟨hR, zero_forces_triple hg (by omega) heq⟩))
      · unfold a at hb
        exact Finset.mem_union.mpr (Or.inr (Finset.mem_filter.mpr
          ⟨hR, hr.1, R2 n, hr₂.1, by omega, by omega⟩))
    · intro i hi j hj he
      have hi' := (Finset.mem_Icc.mp (Finset.mem_filter.mp (show i ∈ small from hi)).1).1
      have hj' := (Finset.mem_Icc.mp (Finset.mem_filter.mp (show j ∈ small from hj)).1).1
      exact (crossing hg (show 0 < i by omega)).2.symm.trans
        ((congrArg f he).trans (crossing hg (show 0 < j by omega)).2)
  have hu : candidates.card ≤ (points Triple (R N)).card + (points (Close b) (R N)).card :=
    Finset.card_union_le _ _
  have hpartition : (points (fun n => (b : ℤ) < a n) N).card + small.card = N := by
    have he := Finset.card_filter_add_card_filter_not (s := Finset.Icc 1 N) (fun n => (b : ℤ) < a n)
    simpa [small, points] using he
  omega

theorem main : H1 → H2 → H3 → type_of% @OMA.S_oeis_a194184.main := by
  classical
  intro hg ht hs
  constructor
  · intro M
    obtain ⟨N, hN⟩ := many_large hg ht hs M.toNat
    have hh := hN (N + 1) (by omega)
    obtain ⟨n, hn⟩ := Finset.card_pos.mp (show 0 < (points (fun n => (M.toNat : ℤ) < a n) (N + 1)).card by omega)
    obtain ⟨hnI, hM⟩ := Finset.mem_filter.mp hn
    exact ⟨n, (Finset.mem_Icc.mp hnI).1, by omega⟩
  · obtain ⟨N₀, hN⟩ := many_large hg ht hs 0
    refine ⟨1 / 100, by norm_num, N₀, ?_⟩
    intro N h
    have hsub : points (fun n => ((0 : ℕ) : ℤ) < a n) N ⊆ (Finset.Icc 1 N).filter (fun n => a n ≠ 0) := by
      intro n hn
      obtain ⟨hnI, hn'⟩ := Finset.mem_filter.mp hn
      exact Finset.mem_filter.mpr ⟨hnI, by omega⟩
    have hb := hN N h
    have hl := Finset.card_le_card hsub
    have hr : (N : ℝ) ≤ 100 * (((Finset.Icc 1 N).filter (fun n => a n ≠ 0)).card : ℝ) := by
      exact_mod_cast (show N ≤ 100 * ((Finset.Icc 1 N).filter (fun n => a n ≠ 0)).card by omega)
    linarith

end OMA.R_oeis_a194184_R1
