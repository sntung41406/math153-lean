-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/09-relations/Lean/Module 9 - Divisibility properties example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example : ∀ a : ℕ, a ∣ a := by
  intro a
  exact ⟨1, by ring⟩

example : ¬ ∀ a b : ℕ, a ∣ b → b ∣ a := by
  intro h
  obtain ⟨k, hk⟩ := h 1 2 ⟨2, by ring⟩
  omega

example : ∀ a b : ℕ, a ∣ b → b ∣ a → a = b := by
  intro a b hab hba
  exact Nat.dvd_antisymm hab hba

example : ∀ a b c : ℕ, a ∣ b → b ∣ c → a ∣ c := by
  intro a b c hab hbc
  obtain ⟨k, hk⟩ := hab
  obtain ⟨l, hl⟩ := hbc
  exact ⟨k * l, by rw [hl, hk]; ring⟩
