-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/mul_assoc.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {G : Type*} [Group G] (a b c d : G) :
    (a * b) * (c * d) = a * (b * c) * d := by
  simp only [mul_assoc]
