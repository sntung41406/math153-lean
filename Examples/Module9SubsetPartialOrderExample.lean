-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/09-relations/Lean/Module 9 - Subset partial order example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : ∀ A : Set ℕ, A ⊆ A := by
  intro A x hx
  exact hx

example : ∀ A B : Set ℕ, A ⊆ B → B ⊆ A → A = B := by
  intro A B hAB hBA
  ext x
  constructor
  · intro hx
    exact hAB hx
  · intro hx
    exact hBA hx

example : ∀ A B C : Set ℕ, A ⊆ B → B ⊆ C → A ⊆ C := by
  intro A B C hAB hBC x hx
  exact hBC (hAB hx)

example : ¬ ({0} : Set ℕ) ⊆ {1} ∧ ¬ ({1} : Set ℕ) ⊆ {0} := by
  constructor
  · intro h
    have h0 : (0 : ℕ) ∈ ({1} : Set ℕ) := h (by simp)
    norm_num at h0
  · intro h
    have h1 : (1 : ℕ) ∈ ({0} : Set ℕ) := h (by simp)
    norm_num at h1
