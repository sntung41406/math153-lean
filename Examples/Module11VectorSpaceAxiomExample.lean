-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/11-linear-algebra/Lean/Module 11 - Vector space axiom example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (a : ℝ) (u v : ℝ × ℝ) : a • (u + v) = a • u + a • v :=
  smul_add a u v

example (a b : ℝ) (u : ℝ × ℝ) : (a + b) • u = a • u + b • u :=
  add_smul a b u

example {V : Type*} [AddCommGroup V] [Module ℝ V] (v : V) : (0 : ℝ) • v = 0 := by
  have h : (0 : ℝ) • v = (0 : ℝ) • v + (0 : ℝ) • v := by
    rw [← add_smul, zero_add]
  have h' : (0 : ℝ) • v + 0 = (0 : ℝ) • v + (0 : ℝ) • v := by
    rw [add_zero]
    exact h
  exact (add_left_cancel h').symm
