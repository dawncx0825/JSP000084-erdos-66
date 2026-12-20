module

public import JSP084.Statement
public import FormalConjectures.ErdosProblems.«66»

/-!
# JSP-000084 / Erdős problem 66: final theorems

Everything here is a short corollary of `Erdos66.prescribed_ncard` and
`Erdos66.prescribed_sumRep`.
This file only restates those results against the Mathlib-only statements of
`JSP084.Statement` and against the current Formal Conjectures variant.
-/

@[expose] public section

namespace JSP084

open Filter AdditiveCombinatorics
open scoped Topology

/-- Every positive limit is attained. -/
theorem prescribed : PrescribedStatement :=
  Erdos66.prescribed_ncard

/-- JSP-000084, in Mathlib-only terms. -/
theorem jsp_000084 : Statement := by
  obtain ⟨A, _, _, h⟩ := prescribed 1 one_pos
  exact ⟨A, 1, one_ne_zero, h⟩

/-- The project count `r` is the Formal Conjectures `sumRep`, for every set and every sum. -/
theorem r_eq_sumRep (A : Set ℕ) (n : ℕ) : r A n = sumRep A n :=
  (Erdos66.sumRep_eq_ncard A n).symm

/-- The Mathlib-only statement and the Formal Conjectures statement are the same proposition. -/
theorem statement_iff : Statement ↔
    ∃ (A : Set ℕ) (c : ℝ), c ≠ 0 ∧
      Tendsto (fun n ↦ (sumRep A n : ℝ) / Real.log n) atTop (𝓝 c) := by
  simp only [Statement, r_eq_sumRep]

/-- The limit-one variant, as stated in Formal Conjectures since 17 December 2026
(`Erdos66.erdos_66.variants.limit_one`). -/
theorem limit_one :
    ∃ A : Set ℕ, Tendsto (fun n ↦ (sumRep A n : ℝ) / Real.log n) atTop (𝓝 1) := by
  obtain ⟨A, _, _, h⟩ := Erdos66.prescribed_sumRep 1 one_pos
  exact ⟨A, h⟩

end JSP084
