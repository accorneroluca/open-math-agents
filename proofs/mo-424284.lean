import OMAStatements.S_mo_424284
/-!
For the three-element field, expanding both sums gives a polynomial in
the three values of f. This gives a direct check of Genbox's formalization.
-/
theorem OMA.solution : type_of% @OMA.S_mo_424284.main := by
  intro f
  have S (g : ZMod 3 → ℝ) : ∑ i, g i = g 0 + g 1 + g 2 := Fin.sum_univ_three g
  simp only [S]
  ring!
