-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/10-groups-and-rings/Lean/Module 10 - Non-abelian group example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

open Equiv

example : ¬ ∀ σ τ : Perm (Fin 3), σ * τ = τ * σ := by
  intro h
  have h0 : (swap 0 1 * swap 1 2 : Perm (Fin 3)) 0 = (swap 1 2 * swap 0 1 : Perm (Fin 3)) 0 :=
    congrArg (fun σ : Perm (Fin 3) ↦ σ 0) (h (swap 0 1) (swap 1 2))
  have h1 : (swap 0 1 * swap 1 2 : Perm (Fin 3)) 0 = 1 := by decide
  have h2 : (swap 1 2 * swap 0 1 : Perm (Fin 3)) 0 = 2 := by decide
  rw [h1, h2] at h0
  exact (by decide : (1 : Fin 3) ≠ 2) h0
