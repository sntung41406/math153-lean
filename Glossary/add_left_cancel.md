# `add_left_cancel`

**Meaning.** `add_left_cancel : a + b = a + c → b = c`. If two sums have the same term `a` on the left, that term can be removed. It holds in `ℤ`, `ℝ`, and every [`AddGroup`](Group-AddGroup-AddCommGroup.md), including every vector space. Mathlib generates it from its multiplicative form, `mul_left_cancel`.

**Example.**
```lean
import Mathlib

example {V : Type*} [AddCommGroup V] [Module ℝ V] (u v : V) (h : u + v = u + 0) : v = 0 :=
  add_left_cancel h
```

**Use it when** you have an equation with the same term on the left of both sides. If the term is on the left of only one side, first rewrite the other side into that shape, for example `z` into `z + 0` with [`add_zero`](add_zero-zero_add.md).

**Reference.** [Mathlib documentation — `add_left_cancel`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#add_left_cancel)
