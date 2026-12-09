-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/smul.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : (2 : ℝ) • ((1, 3) : ℝ × ℝ) = ((2, 6) : ℝ × ℝ) := by
  norm_num [Prod.ext_iff]
