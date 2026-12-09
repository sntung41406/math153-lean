-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/fun_prop.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : Continuous (fun x : ℝ => x ^ 3 + 2 * x) := by fun_prop

example : DifferentiableAt ℝ (fun x : ℝ => x ^ 3 + 2 * x) 1 := by fun_prop
