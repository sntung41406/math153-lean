-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Continuous.tendsto.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Filter Topology

example : Tendsto (fun x : ℝ => x ^ 2) (𝓝 3) (𝓝 9) := by
  have hc : Continuous (fun x : ℝ => x ^ 2) := by fun_prop
  have h := hc.tendsto 3
  norm_num at h
  exact h
