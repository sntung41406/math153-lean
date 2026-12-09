# `add_neg_cancel` and `neg_add_cancel`

**Meaning.** The two halves of the inverse law for `+`, with `-a` as the inverse of `a`:

- `add_neg_cancel a : a + -a = 0`
- `neg_add_cancel a : -a + a = 0`

They hold in any [`AddGroup`](Group-AddGroup-AddCommGroup.md), such as `ℤ`, `ℚ` or `ℝ`, but not in `ℕ`, which has no negatives. The multiplicative form of `add_neg_cancel` is [`mul_inv_cancel`](mul_inv_cancel.md). Older Lean code calls these lemmas `add_right_neg` and `add_left_neg`.

**Example.**
```lean
import Mathlib

example (a : ℤ) : a + -a = 0 := add_neg_cancel a
example (a : ℤ) : -a + a = 0 := neg_add_cancel a
```

**Use it when** you check the inverse axiom for `+`, or you want to cancel `a` against `-a` with [`rw`](rw.md).

**Reference.** [Mathlib documentation — `add_neg_cancel`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#add_neg_cancel), [`neg_add_cancel`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#neg_add_cancel)
