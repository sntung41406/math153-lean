# `∨` (or)

**Meaning.** `P ∨ Q` is the statement "`P` or `Q`": at least one part holds (possibly both).

**Example.**
```lean
import Mathlib

example {x : ℝ} (hx : x = 2) : x = 1 ∨ x = 2 := by
  right
  exact hx

example {x : ℝ} (hx : x = 2) : x = 2 ∨ x = 1 := Or.inl hx
```

**Use it when** only one of several alternatives needs to hold. Prove it with `left` or `right`. Inside a term, `Or.inl hp` proves `P ∨ Q` from `hp : P` (like `left`), and `Or.inr hq` proves it from `hq : Q` (like `right`). To use a hypothesis `h : P ∨ Q`, case-split with `obtain hp | hq := h`. Type `∨` as `\or`.

**Reference.** [Theorem Proving in Lean 4 — Propositions and Proofs](https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/)
