-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/10-groups-and-rings/Lean/Module 10 - Integer addition group example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : ℤ → ℤ → ℤ := fun a b ↦ a + b

example (a b c : ℤ) : (a + b) + c = a + (b + c) := add_assoc a b c

example (a : ℤ) : a + 0 = a := add_zero a
example (a : ℤ) : 0 + a = a := zero_add a

example (a : ℤ) : a + -a = 0 := add_neg_cancel a
example (a : ℤ) : -a + a = 0 := neg_add_cancel a

example (a b : ℤ) : a + b = b + a := add_comm a b
