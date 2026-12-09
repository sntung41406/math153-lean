-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/11-linear-algebra/Lean/Module 11 - Span of a line example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (x y : ℝ) :
    (∃ a b : ℝ, ((x, y) : ℝ × ℝ) = a • ((1, 2) : ℝ × ℝ) + b • ((2, 4) : ℝ × ℝ)) ↔ y = 2 * x := by
  constructor
  · intro h
    obtain ⟨a, b, hab⟩ := h
    simp [Prod.ext_iff] at hab
    obtain ⟨hx, hy⟩ := hab
    linarith
  · intro hy
    refine ⟨x, 0, ?_⟩
    simp [Prod.ext_iff]
    linarith
