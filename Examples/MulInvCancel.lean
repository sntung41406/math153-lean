-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/mul_inv_cancel.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {G : Type*} [Group G] (a b : G) : a * (b * b⁻¹) = a := by
  rw [mul_inv_cancel, mul_one]
