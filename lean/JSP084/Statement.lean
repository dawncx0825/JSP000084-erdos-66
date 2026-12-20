module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.Order.Filter.AtTopBot.Defs
public import Mathlib.Topology.Defs.Filter

/-!
# JSP-000084 / Erdős problem 66: the statement, in Mathlib terms only

"Can an integer set have a number of two-element sum representations growing
asymptotically like a logarithm?"  This file imports nothing but Mathlib, so the
statements can be read and checked without trusting any project definition.
-/

@[expose] public section

namespace JSP084

open Filter
open scoped Topology

/-- `r A n` is the number of ordered pairs `(a, b)` with `a, b ∈ A` and `a + b = n`.
A pair with `a = b` is counted once. This is `1_A ∗ 1_A (n)`. -/
noncomputable def r (A : Set ℕ) (n : ℕ) : ℕ :=
  {p : ℕ × ℕ | p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 + p.2 = n}.ncard

/-- The question as catalogued: some set has `r A n / log n` converging to a nonzero limit. -/
def Statement : Prop :=
  ∃ (A : Set ℕ) (c : ℝ), c ≠ 0 ∧ Tendsto (fun n : ℕ ↦ (r A n : ℝ) / Real.log n) atTop (𝓝 c)

/-- The stronger form proved in the source: every positive limit is attained, by an
infinite set of positive integers. -/
def PrescribedStatement : Prop :=
  ∀ c : ℝ, 0 < c → ∃ A : Set ℕ, A.Infinite ∧ (∀ a ∈ A, 0 < a) ∧
    Tendsto (fun n : ℕ ↦ (r A n : ℝ) / Real.log n) atTop (𝓝 c)

end JSP084
