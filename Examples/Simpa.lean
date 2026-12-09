-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/simpa.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {x y : ℝ} (h : x + 0 = y * 1) : x = y := by
  simpa using h
