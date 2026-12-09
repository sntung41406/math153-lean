-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/mul_one.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {G : Type*} [Group G] (a b : G) : a * 1 * b = a * b := by
  rw [mul_one]
