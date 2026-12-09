-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/deriv_fun_add.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : deriv (fun x : ℝ => x ^ 2 + x) 1 = 3 := by
  have hf : DifferentiableAt ℝ (fun x : ℝ => x ^ 2) 1 := by fun_prop
  have hg : DifferentiableAt ℝ (fun x : ℝ => x) 1 := by fun_prop
  rw [deriv_fun_add hf hg]
  norm_num
