import OMAReductions.R_LamLitt_lam_litt_variants_integrality_implies_algebraicity_R1

/-!
# A rational kernel from modular kernel vectors

Finite-dimensional step of @UCHAkerman's reduction of the Lam–Litt
conjecture. This proof is by @accorneroluca, with Codex.

Select independent rational rows spanning all the rows. If there is no
nonzero rational kernel, their matrix defines an injection, so at least
as many rows as columns are available. Choose a square independent minor.
A prime above the absolute determinant and every selected row index
preserves its invertibility, contradicting the modular kernel hypothesis.
-/

open Matrix

theorem OMA.solution : OMA.R_LamLitt_lam_litt_variants_integrality_implies_algebraicity_R1.H2 := by
  classical
  intro ι _ A modular
  by_contra noKernel
  let row : ℕ → ι → ℚ := fun r j => A r j
  obtain ⟨κ, a, _, span, independent⟩ := exists_linearIndependent' ℚ row
  let : Finite κ := independent.finite_of_isNoetherian
  let : Fintype κ := Fintype.ofFinite κ
  let B : Matrix κ ι ℚ := fun i => row (a i)
  have inj : Function.Injective B.mulVecLin := by
    apply LinearMap.ker_eq_bot.mp
    apply Matrix.ker_mulVecLin_eq_bot_iff.mpr
    intro c hc
    by_contra hne
    apply noKernel
    refine ⟨c, hne, ?_⟩
    intro r
    have mem : row r ∈ Submodule.span ℚ (Set.range (row ∘ a)) := by
      rw [span]
      exact Submodule.subset_span ⟨r, rfl⟩
    change row r ⬝ᵥ c = 0
    refine Submodule.span_induction (p := fun v _ => v ⬝ᵥ c = 0) ?_ ?_ ?_ ?_ mem
    · rintro _ ⟨i, rfl⟩
      exact congrFun hc i
    · exact zero_dotProduct c
    · intro x y _ _ hx hy
      rw [add_dotProduct, hx, hy, zero_add]
    · intro q x _ hx
      rw [smul_dotProduct, hx, smul_zero]
  have cards : Fintype.card ι ≤ Fintype.card κ := by
    simpa using LinearMap.finrank_le_finrank_of_injective inj
  obtain ⟨pick⟩ := Function.Embedding.nonempty_of_card_le cards
  let M : Matrix ι ι ℤ := fun i => A (a (pick i))
  have hunit : IsUnit ((Int.castRingHom ℚ).mapMatrix M) :=
    Matrix.linearIndependent_rows_iff_isUnit.mp (independent.comp pick pick.injective)
  have det_ne : M.det ≠ 0 := by
    intro h
    apply (((Int.castRingHom ℚ).mapMatrix M).isUnit_iff_isUnit_det.mp hunit).ne_zero
    rw [← RingHom.map_det, h, map_zero]
  let bound := Finset.univ.sup (fun i : ι => a (pick i)) + M.det.natAbs + 1
  obtain ⟨p, hp, prime, v, hv, rows⟩ := modular bound
  let : Fact p.Prime := ⟨prime⟩
  have modUnit : IsUnit ((Int.castRingHom (ZMod p)).mapMatrix M) := by
    apply ((Int.castRingHom (ZMod p)).mapMatrix M).isUnit_iff_isUnit_det.mpr
    apply isUnit_iff_ne_zero.mpr
    rw [← RingHom.map_det]
    intro h
    have dvd := Int.natCast_dvd.mp ((ZMod.intCast_zmod_eq_zero_iff_dvd M.det p).mp h)
    have le := Nat.le_of_dvd (Int.natAbs_pos.mpr det_ne) dvd
    dsimp [bound] at hp
    omega
  apply hv
  apply Matrix.mulVec_injective_of_isUnit modUnit
  rw [Matrix.mulVec_zero]
  funext i
  have le := Finset.le_sup (f := fun i : ι => a (pick i)) (Finset.mem_univ i)
  exact rows (a (pick i)) (by dsimp [bound]; omega)
