# `mul_one`

**Meaning.** `mul_one a : a * 1 = a`. Multiplying by `1` on the right changes nothing. It holds for numbers and in any [`Group`](Group-AddGroup-AddCommGroup.md), where `1` is the identity. The version with `1` on the left is `one_mul a : 1 * a = a`. The additive form is [`add_zero`](add_zero-zero_add.md).

**Example.**
```lean
import Mathlib

example {G : Type*} [Group G] (a b : G) : a * 1 * b = a * b := by
  rw [mul_one]
```

**Use it when** a product contains `x * 1` and you want to remove the `1`, usually with [`rw`](rw.md).

**Reference.** [Mathlib documentation — `mul_one`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#mul_one)
