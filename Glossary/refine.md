# `refine`

**Meaning.** `refine` proves the goal with a term that has holes, written `?_`. Each hole becomes a new goal. For a goal `∃ a b, P a b ∧ Q a b`, `refine ⟨2, 3, ?_, ?_⟩` supplies the witnesses `2` and `3` and leaves two goals, `P 2 3` and `Q 2 3`.

**Example.**
```lean
import Mathlib

example (x : ℝ) : ∃ a b : ℝ, a + b = x ∧ a - b = 0 := by
  refine ⟨x / 2, x / 2, ?_, ?_⟩
  · ring
  · ring
```

**Use it when** you can give most of a proof at once — for example several witnesses for [`∃`](exists.md) — and want to prove the remaining parts as separate goals. For a single witness, [`use`](use.md) does the same job.

**Reference.** [Lean documentation — `refine`](https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.refine)
