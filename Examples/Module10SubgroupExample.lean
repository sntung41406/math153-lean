-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/10-groups-and-rings/Lean/Module 10 - Subgroup example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : (0 : ℤ) ∈ {n : ℤ | Even n} := ⟨0, by ring⟩

example : ∀ a b : ℤ, a ∈ {n : ℤ | Even n} → b ∈ {n : ℤ | Even n} →
    a + b ∈ {n : ℤ | Even n} := by
  rintro a b ⟨j, hj⟩ ⟨k, hk⟩
  exact ⟨j + k, by rw [hj, hk]; ring⟩

example : ∀ a : ℤ, a ∈ {n : ℤ | Even n} → -a ∈ {n : ℤ | Even n} := by
  rintro a ⟨k, hk⟩
  exact ⟨-k, by rw [hk]; ring⟩
