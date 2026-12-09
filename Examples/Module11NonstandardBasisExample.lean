-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/11-linear-algebra/Lean/Module 11 - Nonstandard basis example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (x y : ℝ) :
    ∃ a b : ℝ, ((x, y) : ℝ × ℝ) = a • ((1, 2) : ℝ × ℝ) + b • ((1, 1) : ℝ × ℝ) ∧
      ∀ a' b' : ℝ, ((x, y) : ℝ × ℝ) = a' • ((1, 2) : ℝ × ℝ) + b' • ((1, 1) : ℝ × ℝ) →
        a' = a ∧ b' = b := by
  refine ⟨y - x, 2 * x - y, ?_, ?_⟩
  · simp [Prod.ext_iff]
    constructor <;> ring
  · intro a' b' h
    simp [Prod.ext_iff] at h
    obtain ⟨h1, h2⟩ := h
    constructor <;> linarith
