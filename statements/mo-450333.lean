import Mathlib.Analysis.Complex.Circle
import Mathlib.Topology.Homotopy.Equiv

/-!
# Free loops of flat torus mapping tori

Source: https://mathoverflow.net/questions/450333
Formalization and explicit family: accorneroluca with Codex.

The source asks for computable free-loop homotopy types beyond tori, negatively
curved manifolds, and their products, with particular interest in even dimensions.
Take the mapping torus of negation on an r-torus and cross it with an s-torus.
The cases (r,s) = (1,0) and (2,1) give the Klein bottle and an orientable
closed flat four-manifold. These examples have virtually abelian, nonabelian
fundamental groups. The statement specifies every component, including its
conjugacy-class index. It uses the actual compact-open continuous mapping space.
-/

namespace OMA.S_mo_450333

open scoped ContinuousMap

abbrev Cover (r : ℕ) := (Fin r → ℝ) × ℝ

/-- Take the quotient by integer translations in the first r coordinates and
the glide (x,t) ↦ (−x,t+1). The quotient topology is induced from the cover. -/
def deckStep (r : ℕ) (x y : Cover r) : Prop :=
  (∃ v : Fin r → ℤ, y = ((fun i => x.1 i + (v i : ℝ)), x.2)) ∨
    y = (-x.1, x.2 + 1)

abbrev Torus (d : ℕ) := Fin d → Circle
abbrev Flat (r s : ℕ) := Quot (deckStep r) × Torus s

abbrev NonzeroVector (r : ℕ) := {v : Fin r → ℤ // v ≠ 0}
abbrev UpToSign (r : ℕ) :=
  Quot (fun a b : NonzeroVector r => b.val = -a.val)

/-- The integer index enumerates even or odd glide exponents. The s-vector
records winding in the torus factor. For odd glide exponents the remaining
index is a vector modulo two. All index spaces have discrete topology. -/
abbrev Components (r s : ℕ) :=
  ((ℤ × (Fin s → ℤ)) × Flat r s) ⊕
    (((ℤ × (Fin s → ℤ)) × UpToSign r) × Torus (r + 1 + s)) ⊕
    (((ℤ × (Fin s → ℤ)) × (Fin r → Fin 2)) × Torus (1 + s))

theorem main : ∀ (r s : ℕ), 0 < r →
    Nonempty (C(Circle, Flat r s) ≃ₕ Components r s) := by
  sorry

end OMA.S_mo_450333
