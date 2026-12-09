-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Equiv.swap.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Equiv

example : (swap 0 1 : Perm (Fin 3)) 0 = 1 := by decide
example : (swap 0 1 : Perm (Fin 3)) 2 = 2 := by decide
