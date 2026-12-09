-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/12-differential-calculus/Lean/Module 12 - Limit example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Filter Topology

example : Tendsto (fun x : ℝ => 2 * x + 1) (𝓝[≠] 3) (𝓝 7) := by
  have hcont : Continuous (fun x : ℝ => 2 * x + 1) := by fun_prop
  have h := hcont.tendsto 3
  norm_num at h
  exact h.mono_left nhdsWithin_le_nhds
