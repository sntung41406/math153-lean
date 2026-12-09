-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/HasDerivAt.differentiableAt-deriv.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (f : ℝ → ℝ) (a L : ℝ) (h : HasDerivAt f L a) :
    DifferentiableAt ℝ f a :=
  h.differentiableAt

example (f : ℝ → ℝ) (a L : ℝ) (h : HasDerivAt f L a) :
    deriv f a = L :=
  h.deriv
