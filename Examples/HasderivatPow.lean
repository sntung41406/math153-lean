-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/hasDerivAt_pow.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : HasDerivAt (fun x : ℝ => x ^ 4) 4 1 := by
  have h := hasDerivAt_pow 4 (1 : ℝ)
  norm_num at h
  exact h
