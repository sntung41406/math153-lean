-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/12-differential-calculus/Lean/Module 12 - Computing derivatives example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : deriv (fun x : ℝ => x ^ 5) 6 = 5 * 6 ^ 4 := by simp

example : deriv (fun x : ℝ => x ^ 2 + x ^ 3) 2 = 16 := by
  have hf : DifferentiableAt ℝ (fun x : ℝ => x ^ 2) 2 := by fun_prop
  have hg : DifferentiableAt ℝ (fun x : ℝ => x ^ 3) 2 := by fun_prop
  rw [deriv_fun_add hf hg]
  norm_num
