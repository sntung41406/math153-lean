-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/09-relations/Lean/Module 9 - Equivalence class example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : {x : ℤ | 1 ≡ x [ZMOD 3]} = {x : ℤ | 4 ≡ x [ZMOD 3]} := by
  have h14 : (1 : ℤ) ≡ 4 [ZMOD 3] := by
    show (1 : ℤ) % 3 = 4 % 3
    norm_num
  ext x
  constructor
  · intro hx
    exact h14.symm.trans hx
  · intro hx
    exact h14.trans hx
