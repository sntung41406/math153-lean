# `add_comm`

**Meaning.** `add_comm a b : a + b = b + a`. Addition is commutative: the order of the two terms does not matter. It holds in `ℕ`, `ℤ`, `ℝ`, and any [`AddCommGroup`](Group-AddGroup-AddCommGroup.md), which is exactly what makes such a group abelian.

**Example.**
```lean
import Mathlib

example (a b : ℤ) : a + b = b + a := add_comm a b
```

**Use it when** you check that an additive group is abelian, or you need to swap two terms of a sum with [`rw`](rw.md). Give the arguments, as in `rw [add_comm a b]`, to say which sum to swap.

**Reference.** [Mathlib documentation — `add_comm`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#add_comm)
