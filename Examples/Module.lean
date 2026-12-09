-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Module.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {V : Type*} [AddCommGroup V] [Module ℝ V] (a b : ℝ) (u v : V) :
    (a + b) • (u + v) = a • u + a • v + (b • u + b • v) := by
  rw [add_smul, smul_add, smul_add]
