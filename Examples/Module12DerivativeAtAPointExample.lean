-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/12-differential-calculus/Lean/Module 12 - Derivative at a point example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Filter Topology

theorem sq_hasDerivAt_three : HasDerivAt (fun x : ℝ => x ^ 2) 6 3 := by
  have h := hasDerivAt_pow 2 (3 : ℝ)
  norm_num at h
  exact h

example : DifferentiableAt ℝ (fun x : ℝ => x ^ 2) 3 :=
  sq_hasDerivAt_three.differentiableAt

example : deriv (fun x : ℝ => x ^ 2) 3 = 6 :=
  sq_hasDerivAt_three.deriv

example : Tendsto (slope (fun x : ℝ => x ^ 2) 3) (𝓝[≠] 3) (𝓝 6) :=
  hasDerivAt_iff_tendsto_slope.mp sq_hasDerivAt_three
