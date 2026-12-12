import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
import Mathlib.RingTheory.Finiteness.Basic

/-!
Finite-dimensional control of the displacements of *every word* in
finitely many finite-rank perturbations of the identity.

The analytic application is to Yemon Choi's question on unitarizing
bounded thin groups, MathOverflow 455066.
-/

namespace ThinGroups

variable {K E : Type*} [Field K] [AddCommGroup E] [Module K E]

/-- Linear automorphisms acting identically modulo a subspace. -/
def fixesModulo (W : Submodule K E) : Subgroup (E ≃ₗ[K] E) where
  carrier := {g | ∀ x, g x - x ∈ W}
  one_mem' := by intro x; simp
  mul_mem' {g h} hg hh := by
    intro x
    change g (h x) - x ∈ W
    simpa only [sub_add_sub_cancel] using W.add_mem (hg (h x)) (hh x)
  inv_mem' {g} hg := by
    intro x
    change g.symm x - x ∈ W
    simpa using W.neg_mem (hg (g.symm x))

private theorem commonEnvelope (F : Finset (E ≃ₗ[K] E))
    (hF : ∀ g ∈ F, ∃ W : Submodule K E, W.FG ∧ ∀ x, g x - x ∈ W) :
    ∃ W : Submodule K E, W.FG ∧ ∀ g ∈ F, ∀ x, g x - x ∈ W := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨⊥, Submodule.fg_bot, by simp⟩
  | @insert g F _ ih =>
    obtain ⟨U, hU, hgu⟩ := hF g (by simp)
    obtain ⟨V, hV, hfv⟩ := ih (fun f hf => hF f (Finset.mem_insert_of_mem hf))
    refine ⟨U ⊔ V, hU.sup hV, ?_⟩
    intro f hf x
    rcases Finset.mem_insert.mp hf with rfl | hf
    · exact (le_sup_left : U ≤ U ⊔ V) (hgu x)
    · exact (le_sup_right : V ≤ U ⊔ V) (hfv f hf x)

/-- One finite-dimensional space contains the displacements of all the
elements of the generated subgroup, uniformly in the length of the word. -/
theorem finiteRankOrbit (F : Finset (E ≃ₗ[K] E))
    (hF : ∀ g ∈ F, ∃ W : Submodule K E, W.FG ∧ ∀ x, g x - x ∈ W) :
    ∃ W : Submodule K E, W.FG ∧
      ∀ g ∈ Subgroup.closure (F : Set (E ≃ₗ[K] E)), ∀ x, g x - x ∈ W := by
  obtain ⟨W, hW, hg⟩ := commonEnvelope F hF
  have h : Subgroup.closure (F : Set (E ≃ₗ[K] E)) ≤ fixesModulo W :=
    (Subgroup.closure_le _).mpr (fun _ hx => hg _ hx)
  exact ⟨W, hW, fun _ hg => h hg⟩

#print axioms finiteRankOrbit

end ThinGroups
