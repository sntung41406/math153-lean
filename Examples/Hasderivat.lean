-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/HasDerivAt.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : HasDerivAt (fun x : ℝ => x ^ 3) 12 2 := by
  have h := hasDerivAt_pow 3 (2 : ℝ)
  norm_num at h
  exact h
