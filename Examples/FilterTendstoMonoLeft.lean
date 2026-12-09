-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Filter.Tendsto.mono_left.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Filter Topology

example (f : ℝ → ℝ) (L : ℝ) (h : Tendsto f (𝓝 0) (𝓝 L)) :
    Tendsto f (𝓝[≠] 0) (𝓝 L) :=
  h.mono_left nhdsWithin_le_nhds
