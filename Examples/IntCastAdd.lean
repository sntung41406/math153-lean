-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Int.cast_add.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (x y : ℤ) : ((x + y : ℤ) : ZMod 5) = (x : ZMod 5) + (y : ZMod 5) :=
  Int.cast_add x y
