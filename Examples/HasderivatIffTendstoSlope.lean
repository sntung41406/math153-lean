-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/hasDerivAt_iff_tendsto_slope.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Filter Topology

example (f : ℝ → ℝ) (a L : ℝ) (h : HasDerivAt f L a) :
    Tendsto (slope f a) (𝓝[≠] a) (𝓝 L) :=
  hasDerivAt_iff_tendsto_slope.mp h
