-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/11-linear-algebra/Lean/Module 11 - Linear combination example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : (2 : ℝ) • ((1, 2) : ℝ × ℝ) + (3 : ℝ) • ((1, 1) : ℝ × ℝ) = ((5, 7) : ℝ × ℝ) := by
  norm_num [Prod.ext_iff]
