module

import JSP084.Main
import Erdos66.Coloring

/-! Statements re-checked against explicit types, and the axioms each result depends on. -/

open Filter
open scoped Topology

example : ∃ (A : Set ℕ) (c : ℝ), c ≠ 0 ∧
    Tendsto (fun n ↦ (AdditiveCombinatorics.sumRep A n : ℝ) / Real.log n) atTop (𝓝 c) :=
  Erdos66.erdos_66

example : ∃ (A : Set ℕ) (c : ℝ), c ≠ 0 ∧ Tendsto (fun n : ℕ ↦
    (({p : ℕ × ℕ | p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 + p.2 = n}.ncard : ℝ)) / Real.log n) atTop (𝓝 c) :=
  JSP084.jsp_000084

example : ∀ c : ℝ, 0 < c → ∃ A : Set ℕ, A.Infinite ∧ (∀ a ∈ A, 0 < a) ∧ Tendsto (fun n : ℕ ↦
    (({p : ℕ × ℕ | p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 + p.2 = n}.ncard : ℝ)) / Real.log n) atTop (𝓝 c) :=
  JSP084.prescribed

#print axioms Erdos66.erdos_66
#print axioms JSP084.jsp_000084
#print axioms JSP084.prescribed
#print axioms JSP084.statement_iff
#print axioms JSP084.limit_one
#print axioms Erdos66.prescribed_unordered
#print axioms Erdos66.prescribed_strict
#print axioms Erdos66.symmetric_coloring
