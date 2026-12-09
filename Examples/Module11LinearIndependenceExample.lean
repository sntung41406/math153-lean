-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/11-linear-algebra/Lean/Module 11 - Linear independence example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {a b : ℝ} (h : a • ((1, 0) : ℝ × ℝ) + b • ((0, 1) : ℝ × ℝ) = (0, 0)) :
    a = 0 ∧ b = 0 := by
  simpa [Prod.ext_iff] using h

example : ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧
    a • ((1, 2) : ℝ × ℝ) + b • ((2, 4) : ℝ × ℝ) = (0, 0) := by
  refine ⟨2, -1, Or.inl (by norm_num), ?_⟩
  norm_num [Prod.ext_iff]
