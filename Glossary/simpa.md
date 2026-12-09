# `simpa`

**Meaning.** `simpa using h` simplifies both the hypothesis (or term) `h` and the goal with [`simp`](simp.md), then closes the goal with the simplified `h`. It fails if they do not match after simplifying. Facts in brackets are used too: `simpa [Prod.ext_iff] using h`.

**Example.**
```lean
import Mathlib

example {x y : ℝ} (h : x + 0 = y * 1) : x = y := by
  simpa using h
```

**Use it when** a hypothesis or a known theorem says what the goal says, up to routine simplification. Here `x + 0` becomes `x` and `y * 1` becomes `y`. Like `simp`, it does not show which facts it used.

**Reference.** [Lean documentation — `simpa`](https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.simpa)
