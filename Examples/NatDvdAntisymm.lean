-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/Nat.dvd_antisymm.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {m n : ℕ} (h1 : m ∣ n) (h2 : n ∣ m) : m = n := Nat.dvd_antisymm h1 h2
