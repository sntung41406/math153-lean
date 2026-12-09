# `Group`, `AddGroup` and `AddCommGroup`

**Meaning.** These are Mathlib's names for "this type is a group". Writing `[Group G]` in a statement assumes that the type `G` is a group, and then the statement holds for every group.

- `Group G`: a group written with `*`, identity `1`, and inverse `x⁻¹` (multiplicative notation).
- `AddGroup G`: a group written with `+`, identity `0`, and inverse `-x` (additive notation).
- `AddCommGroup G`: an `AddGroup` in which `+` is also commutative, that is, an abelian group written additively.

The two notations are the same mathematics. Mathlib states each group law twice, once in each notation, with matching names: `mul_assoc` and [`add_assoc`](add_assoc.md), [`mul_inv_cancel`](mul_inv_cancel.md) and [`add_neg_cancel`](add_neg_cancel-neg_add_cancel.md). Mathlib already knows that `ℤ`, `ℚ` and `ℝ` are each an `AddCommGroup` under addition. `ℤ` is not a `Group`, because its operation is `+`, not `*`.

**Example.**
```lean
import Mathlib

example {G : Type*} [Group G] (a : G) : a * 1 * a⁻¹ = 1 := by
  rw [mul_one, mul_inv_cancel]

example {A : Type*} [AddCommGroup A] (a b : A) : a + b + -a = b := by
  rw [add_comm a b, add_assoc, add_neg_cancel, add_zero]
```

**Use it when** you want to prove a fact for every group at once. Use `[Group G]` for a group written with `*`, and `[AddCommGroup A]` for an abelian group written with `+`. The proof can then use only the group laws, not facts about particular numbers.

**Reference.** [Mathlib documentation — `Group`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#Group), [`AddGroup`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#AddGroup), [`AddCommGroup`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#AddCommGroup)
