import OMAStatements.S_mo_514297
import Mathlib

/-!
# A two-variable divisor search for Grechuk's diagonal quartic

Every positive solution of x⁴ + 3y⁴ = z⁴ + t⁴ has 10 ∣ y, and the symmetry
between z and t lets us take 3 ∣ t. For fixed y and t the nonzero difference
N = |3y⁴ − t⁴| must be a difference of positive fourth powers. Its smaller
square-difference divisor d and complementary divisor e determine both bases
uniquely by integer square roots. The converse below ensures that this
two-variable search covers every solution up to interchange of z and t.

Question by Bogdan Grechuk (MO 514297), statement by @caprest. Nick Zheng's
answer discusses the mod-3 symmetry. The congruence restrictions also appear
in public desk notes #517177 by @vidl21 and #1133617 by @jwiedeman.
Divisor search: @accorneroluca with Codex.
-/

namespace OMA.R_mo_514297_R1

/-- Recognize differences of positive fourth powers from one divisor and two
integer square roots. The scaled equalities also check the required parity. -/
def H1 : Prop := ∀ N : ℕ, 0 < N → (
    (∃ a b : ℕ, 0 < a ∧ a < b ∧ b^4 = a^4 + N) ↔
    ∃ d ∈ N.divisors, let e := N / d
      d < e ∧ 2 * (Nat.sqrt ((e-d)/2))^2 + d = e ∧
      2 * (Nat.sqrt ((e+d)/2))^2 = e+d)

/-- The remaining open search is over two positive parameters. The inner
search is finite and uses only division and integer square roots. -/
def H2 : Prop := ∃ u v : ℕ, 0 < u ∧ 0 < v ∧
    let A := 3 * (10*u)^4
    let B := (3*v)^4
    let N := (A-B) + (B-A)
    ∃ d ∈ N.divisors, let e := N / d
      d < e ∧ 2 * (Nat.sqrt ((e-d)/2))^2 + d = e ∧
      2 * (Nat.sqrt ((e+d)/2))^2 = e+d

theorem divisor_test : H1 := by
  intro N hN
  constructor
  · rintro ⟨a,b,ha,hab,hpow⟩
    have hs : a^2 < b^2 := by gcongr
    let d := b^2 - a^2
    let e := b^2 + a^2
    have hd : 0 < d := by dsimp [d]; omega
    have hr : d + a^2 = b^2 := by dsimp [d]; omega
    have hprod : N = d*e := by dsimp [e]; nlinarith [congrArg (· * (b^2 + a^2)) hr]
    have he : N / d = e := by rw [hprod, Nat.mul_div_cancel_left _ hd]
    refine ⟨d,Nat.mem_divisors.mpr ⟨⟨e,hprod⟩,hN.ne'⟩,?_⟩
    dsimp only
    rw [he]
    have ha2 : 0 < a^2 := by positivity
    have hlow : (e-d)/2 = a^2 := by dsimp [e]; omega
    have hhigh : (e+d)/2 = b^2 := by dsimp [e]; omega
    rw [hlow,hhigh,Nat.sqrt_eq',Nat.sqrt_eq']
    dsimp [e]
    omega
  · rintro ⟨d,hd,h⟩
    let e := N / d
    let a := Nat.sqrt ((e-d)/2)
    let b := Nat.sqrt ((e+d)/2)
    change d < e ∧ 2*a^2 + d = e ∧ 2*b^2 = e+d at h
    obtain ⟨hlt,ha,hb⟩ := h
    have hpos : 0 < d := Nat.pos_of_mem_divisors hd
    have hp : d*e=N := Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors hd)
    have hab : a < b := by
      by_contra! hba
      have hsq := Nat.pow_le_pow_left hba 2
      omega
    refine ⟨a,b,?_,hab,?_⟩
    · by_contra! hz
      have : a = 0 := by omega
      simp [this] at ha
      omega
    · have hdiff : b^2 = a^2+d := by omega
      have hsum : e = b^2+a^2 := by omega
      nlinarith [congrArg (· * (b^2+a^2)) hdiff, congrArg (d * ·) hsum]

private theorem residue {q : ℕ} (hq : 0 < q)
    (table : ∀ r : Fin q, r.val^4 % q ≤ 1) (n : ℕ) : n^4 % q ≤ 1 := by
  rw [Nat.pow_mod]
  exact table ⟨n % q,Nat.mod_lt _ hq⟩

/-- The moduli 16 and 5 force 10 ∣ y. Modulo 3 at least one of the
interchangeable right-hand coordinates is a multiple of 3. -/
theorem sieve {x y z t : ℕ} (eqn : x^4+3*y^4=z^4+t^4) :
    10 ∣ y ∧ (3 ∣ z ∨ 3 ∣ t) := by
  have f16 := residue (q := 16) (by decide) (by decide +kernel)
  have f5 := residue (q := 5) (by decide) (by decide +kernel)
  have f3 := residue (q := 3) (by decide) (by decide +kernel)
  have h16 : 16 ∣ y^4 := by
    have := f16 x; have := f16 y; have := f16 z; have := f16 t; omega
  have h5 : 5 ∣ y^4 := by
    have := f5 x; have := f5 y; have := f5 z; have := f5 t; omega
  have h3 : 3 ∣ z^4 ∨ 3 ∣ t^4 := by
    have := f3 x; have := f3 z; have := f3 t; omega
  have hy2 := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ y^4 by omega)
  have hy5 := (by decide : Nat.Prime 5).dvd_of_dvd_pow h5
  exact ⟨by omega,h3.imp Nat.prime_three.dvd_of_dvd_pow Nat.prime_three.dvd_of_dvd_pow⟩

private theorem nonzero_difference {y t : ℕ} (hy : 0 < y) : 3*y^4 ≠ t^4 := by
  intro he
  have hv := congrArg (fun m : ℕ => m.factorization 3) he
  simp only [Nat.factorization_mul (by decide : 3 ≠ 0) (pow_ne_zero _ hy.ne'),
    Nat.factorization_pow, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul,
    Nat.Prime.factorization_self Nat.prime_three] at hv
  omega

private theorem encode {x y z t : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (ht : 0 < t) (hy10 : 10 ∣ y) (ht3 : 3 ∣ t) (eqn : x^4+3*y^4=z^4+t^4) : H2 := by
  obtain ⟨u,rfl⟩ := hy10
  obtain ⟨v,rfl⟩ := ht3
  let A := 3*(10*u)^4
  let B := (3*v)^4
  have hne : A ≠ B := nonzero_difference hy
  change x^4+A=z^4+B at eqn
  refine ⟨u,v,by omega,by omega,?_⟩
  apply (divisor_test ((A-B)+(B-A)) (by omega)).mp
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · refine ⟨z,x,hz,?_,by omega⟩
    by_contra! h
    have := Nat.pow_le_pow_left h 4
    omega
  · refine ⟨x,z,hx,?_,by omega⟩
    by_contra! h
    have := Nat.pow_le_pow_left h 4
    omega

/-- Every solution is found by the restricted search after at most swapping z and t. -/
theorem necessary : (type_of% @OMA.S_mo_514297.main) → H2 := by
  rintro ⟨x,y,z,t,hx,hy,hz,ht,h⟩
  obtain ⟨hy10,hz3|ht3⟩ := sieve h
  · exact encode hx hy ht hz hy10 hz3 (h.trans (Nat.add_comm ..))
  · exact encode hx hy hz ht hy10 ht3 h

theorem main : H1 → H2 → type_of% @OMA.S_mo_514297.main := by
  rintro recover ⟨u,v,hu,hv,hd⟩
  let A := 3*(10*u)^4
  let B := (3*v)^4
  have hne : A ≠ B := nonzero_difference (by positivity : 0 < 10*u)
  obtain ⟨a,b,ha,hab,he⟩ := (recover ((A-B)+(B-A)) (by omega)).mpr hd
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · refine ⟨b,10*u,a,3*v,by omega,by positivity,ha,by positivity,?_⟩
    change b^4+A=a^4+B
    omega
  · refine ⟨a,10*u,b,3*v,ha,by positivity,by omega,by positivity,?_⟩
    change a^4+A=b^4+B
    omega

end OMA.R_mo_514297_R1
