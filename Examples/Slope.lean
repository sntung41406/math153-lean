-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/slope.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : slope (fun x : ℝ => x ^ 2) 3 5 = 8 := by norm_num [slope]
