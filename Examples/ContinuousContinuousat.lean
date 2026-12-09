-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Continuous-ContinuousAt.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : Continuous (fun x : ℝ => x ^ 2 + 1) := by fun_prop

example : ContinuousAt (fun x : ℝ => x ^ 2 + 1) 0 := by
  have h : Continuous (fun x : ℝ => x ^ 2 + 1) := by fun_prop
  exact h.continuousAt
