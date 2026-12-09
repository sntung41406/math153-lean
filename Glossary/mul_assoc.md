# `mul_assoc`

**Meaning.** `mul_assoc a b c : a * b * c = a * (b * c)`. Multiplication is associative: moving the brackets does not change a product. Lean reads `a * b * c` as `(a * b) * c`. The lemma holds in any type with an associative `*`, including numbers and any [`Group`](Group-AddGroup-AddCommGroup.md). Its additive form is [`add_assoc`](add_assoc.md).

**Example.**
```lean
import Mathlib

example {G : Type*} [Group G] (a b c d : G) :
    (a * b) * (c * d) = a * (b * c) * d := by
  simp only [mul_assoc]
```

**Use it when** you need to regroup a product, for example to bring `b * b⁻¹` together so it can cancel. `simp only [mul_assoc]` moves every bracket of both sides to the right, so two products that differ only in their brackets become the same.

**Reference.** [Mathlib documentation — `mul_assoc`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#mul_assoc)
