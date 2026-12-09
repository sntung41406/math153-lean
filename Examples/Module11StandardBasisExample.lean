-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/11-linear-algebra/Lean/Module 11 - Standard basis example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (v : ℝ × ℝ) : ∃ a b : ℝ, v = a • ((1, 0) : ℝ × ℝ) + b • ((0, 1) : ℝ × ℝ) := by
  obtain ⟨x, y⟩ := v
  refine ⟨x, y, ?_⟩
  norm_num [Prod.ext_iff]
