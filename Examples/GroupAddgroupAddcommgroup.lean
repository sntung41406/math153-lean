-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Group-AddGroup-AddCommGroup.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {G : Type*} [Group G] (a : G) : a * 1 * a⁻¹ = 1 := by
  rw [mul_one, mul_inv_cancel]

example {A : Type*} [AddCommGroup A] (a b : A) : a + b + -a = b := by
  rw [add_comm a b, add_assoc, add_neg_cancel, add_zero]
