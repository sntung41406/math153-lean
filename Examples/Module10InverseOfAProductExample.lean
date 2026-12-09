-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/10-groups-and-rings/Lean/Module 10 - Inverse of a product example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {G : Type*} [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
  have h : (a * b) * (b⁻¹ * a⁻¹) = 1 := by
    calc (a * b) * (b⁻¹ * a⁻¹) = a * (b * b⁻¹) * a⁻¹ := by simp only [mul_assoc]
      _ = a * 1 * a⁻¹ := by rw [mul_inv_cancel]
      _ = a * a⁻¹ := by rw [mul_one]
      _ = 1 := mul_inv_cancel a
  exact inv_eq_of_mul_eq_one_right h
