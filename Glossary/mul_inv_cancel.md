# `mul_inv_cancel`

**Meaning.** `mul_inv_cancel a : a * a⁻¹ = 1` in any [`Group`](Group-AddGroup-AddCommGroup.md). It is the inverse axiom, with the inverse on the right. The version with the inverse on the left is `inv_mul_cancel a : a⁻¹ * a = 1`. The additive form is [`add_neg_cancel`](add_neg_cancel-neg_add_cancel.md). Older Lean code calls this lemma `mul_right_inv`.

**Example.**
```lean
import Mathlib

example {G : Type*} [Group G] (a b : G) : a * (b * b⁻¹) = a := by
  rw [mul_inv_cancel, mul_one]
```

**Use it when** a product contains `x * x⁻¹` and you want to replace it with `1`, usually with [`rw`](rw.md).

**Reference.** [Mathlib documentation — `mul_inv_cancel`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#mul_inv_cancel)
