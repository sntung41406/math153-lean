-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Filter.Tendsto.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Filter Topology

example : Tendsto (fun x : ℝ => 3 * x) (𝓝 2) (𝓝 6) := by
  have hc : Continuous (fun x : ℝ => 3 * x) := by fun_prop
  have h := hc.tendsto 2
  norm_num at h
  exact h
