-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/09-relations/Lean/Module 9 - Non-transitive relation example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : ∀ x : ℝ, (x - x) ^ 2 ≤ 1 := by
  intro x
  norm_num

example : ∀ x y : ℝ, (x - y) ^ 2 ≤ 1 → (y - x) ^ 2 ≤ 1 := by
  intro x y h
  have : (y - x) ^ 2 = (x - y) ^ 2 := by ring
  rw [this]
  exact h

example : ¬ ∀ x y : ℝ, (x - y) ^ 2 ≤ 1 → (y - x) ^ 2 ≤ 1 → x = y := by
  intro h
  have h11 : (1 : ℝ) = 1.1 := h 1 1.1 (by norm_num) (by norm_num)
  norm_num at h11

example : ¬ ∀ x y z : ℝ, (x - y) ^ 2 ≤ 1 → (y - z) ^ 2 ≤ 1 → (x - z) ^ 2 ≤ 1 := by
  intro h
  have h3 : ((1 : ℝ) - 2.5) ^ 2 ≤ 1 := h 1 1.9 2.5 (by norm_num) (by norm_num)
  norm_num at h3
