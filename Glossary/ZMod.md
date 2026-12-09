# `ZMod`

**Meaning.** For a positive natural number `n`, `ZMod n` is Mathlib's $\mathbb{Z}_n$, the integers modulo `n`. Its elements are written `0`, `1`, …, `n - 1`, and they play the roles of the congruence classes $[0], [1], \dots, [n-1]$. Addition and multiplication wrap around at `n`: in `ZMod 10`, `7 + 5 = 2` and `2 * 5 = 0`. `ZMod n` is a ring.

Writing `(x : ZMod n)` for an integer `x` sends `x` to its class modulo `n`. This is called a *cast*. For example, `((13 : ℤ) : ZMod 10) = 3`.

**Example.**
```lean
import Mathlib

example : (7 : ZMod 10) + 5 = 2 := by decide
example : ((13 : ℤ) : ZMod 10) = 3 := by decide
```

**Use it when** you compute in $\mathbb{Z}_n$, or send integers to their classes modulo `n`. For specific elements, [`decide`](decide.md) checks equations by computation. To say that two integers are congruent without leaving `ℤ`, use [`Int.ModEq`](Int.ModEq.md) instead.

**Reference.** [Mathlib documentation — `ZMod`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/ZMod/Defs.html#ZMod)
