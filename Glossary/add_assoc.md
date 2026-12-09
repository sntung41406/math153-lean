# `add_assoc`

**Meaning.** `add_assoc a b c : a + b + c = a + (b + c)`. Addition is associative: moving the brackets does not change a sum. Lean reads `a + b + c` as `(a + b) + c`. The lemma holds in any type with an associative `+`, such as `ℕ`, `ℤ`, `ℝ`, or any [`AddGroup`](Group-AddGroup-AddCommGroup.md). Its multiplicative form is [`mul_assoc`](mul_assoc.md).

**Example.**
```lean
import Mathlib

example (a b c : ℤ) : (a + b) + c = a + (b + c) := add_assoc a b c
```

**Use it when** you check the associativity axiom for `+`, or you need to move brackets in a sum. To move all brackets at once, `simp only [add_assoc]` is often easier than rewriting one step at a time.

**Reference.** [Mathlib documentation — `add_assoc`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#add_assoc)
