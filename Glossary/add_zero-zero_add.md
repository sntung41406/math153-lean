# `add_zero` and `zero_add`

**Meaning.** The two halves of the identity law for `+`:

- `add_zero a : a + 0 = a` ($0$ on the right)
- `zero_add a : 0 + a = a` ($0$ on the left)

They hold in `ℕ`, `ℤ`, `ℝ`, and any [`AddGroup`](Group-AddGroup-AddCommGroup.md). The multiplicative form of `add_zero` is [`mul_one`](mul_one.md).

**Example.**
```lean
import Mathlib

example (a : ℤ) : a + 0 = a := add_zero a
example (a : ℤ) : 0 + a = a := zero_add a
```

**Use it when** you check the identity axiom for `+`, or you want to remove a `+ 0` from an expression with [`rw`](rw.md).

**Reference.** [Mathlib documentation — `add_zero`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#add_zero), [`zero_add`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#zero_add)
