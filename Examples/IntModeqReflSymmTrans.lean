-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Int.ModEq.refl-symm-trans.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (a b c : ℤ) (h1 : a ≡ b [ZMOD 5]) (h2 : c ≡ b [ZMOD 5]) :
    a ≡ c [ZMOD 5] :=
  h1.trans h2.symm
