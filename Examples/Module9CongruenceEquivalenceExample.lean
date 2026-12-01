-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/09-relations/Lean/Module 9 - Congruence equivalence example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example (n : ℤ) : ∀ x : ℤ, x ≡ x [ZMOD n] := by
  intro x
  exact Int.ModEq.refl x

example (n : ℤ) : ∀ x y : ℤ, x ≡ y [ZMOD n] → y ≡ x [ZMOD n] := by
  intro x y h
  exact h.symm

example (n : ℤ) : ∀ x y z : ℤ, x ≡ y [ZMOD n] → y ≡ z [ZMOD n] → x ≡ z [ZMOD n] := by
  intro x y z hxy hyz
  exact hxy.trans hyz

example (n : ℤ) : ∀ x y z : ℤ, x ≡ y [ZMOD n] → y ≡ z [ZMOD n] → x ≡ z [ZMOD n] := by
  intro x y z hxy hyz
  rw [Int.modEq_iff_dvd] at hxy hyz ⊢
  obtain ⟨k, hk⟩ := hxy
  obtain ⟨l, hl⟩ := hyz
  exact ⟨k + l, by linarith⟩
