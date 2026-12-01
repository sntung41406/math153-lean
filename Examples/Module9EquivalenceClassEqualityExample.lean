-- GENERATED FILE — do not edit by hand.
-- Extracted from Modules/09-relations/Lean/Module 9 - Equivalence class equality example.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {α : Type*} (R : α → α → Prop)
    (hrefl : ∀ x, R x x)
    (hsymm : ∀ x y, R x y → R y x)
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (a b : α) :
    {x | R a x} = {x | R b x} ↔ R a b := by
  constructor
  · intro h
    have hb : b ∈ {x | R b x} := hrefl b
    rw [← h] at hb
    exact hb
  · intro hab
    ext x
    constructor
    · intro hax
      exact htrans b a x (hsymm a b hab) hax
    · intro hbx
      exact htrans a b x hab hbx
