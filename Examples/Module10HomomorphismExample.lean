-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/10-groups-and-rings/Lean/Module 10 - Homomorphism example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (x y : ℤ) : ((x + y : ℤ) : ZMod 2) = (x : ZMod 2) + (y : ZMod 2) :=
  Int.cast_add x y

example : ((4 : ℤ) : ZMod 2) = 0 := by decide
example : ((5 : ℤ) : ZMod 2) = 1 := by decide
