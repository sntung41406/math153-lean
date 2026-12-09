-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/add_neg_cancel-neg_add_cancel.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (a : ℤ) : a + -a = 0 := add_neg_cancel a
example (a : ℤ) : -a + a = 0 := neg_add_cancel a
