-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/inv_eq_of_mul_eq_one_right.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {G : Type*} [Group G] (a : G) : (a⁻¹)⁻¹ = a := by
  apply inv_eq_of_mul_eq_one_right
  rw [inv_mul_cancel]
