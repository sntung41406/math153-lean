-- GENERATED FILE — do not edit by hand.
-- Extracted from Glossary/add_left_cancel.md by scripts/extract_lean_examples.py.
-- Edit the Markdown source and re-run the publication pipeline instead.

import Mathlib

example {V : Type*} [AddCommGroup V] [Module ℝ V] (u v : V) (h : u + v = u + 0) : v = 0 :=
  add_left_cancel h
