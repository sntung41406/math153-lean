-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/refine.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (x : ℝ) : ∃ a b : ℝ, a + b = x ∧ a - b = 0 := by
  refine ⟨x / 2, x / 2, ?_, ?_⟩
  · ring
  · ring
