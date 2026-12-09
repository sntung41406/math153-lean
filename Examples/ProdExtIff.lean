-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Prod.ext_iff.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (a b c d : ℝ) (h : ((a, b) : ℝ × ℝ) = (c, d)) : a = c ∧ b = d :=
  Prod.ext_iff.mp h
