-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/smul_add-add_smul.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (a : ℝ) (u v : ℝ × ℝ) : a • (u + v) = a • u + a • v := smul_add a u v

example {V : Type*} [AddCommGroup V] [Module ℝ V] (a b : ℝ) (u v : V) :
    (a + b) • (u + v) = a • u + a • v + (b • u + b • v) := by
  rw [add_smul, smul_add, smul_add]
