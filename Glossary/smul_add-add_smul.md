# `smul_add` and `add_smul`

**Meaning.** The two distributive laws of a vector space, with [`•`](smul.md) for scalar multiplication:

- `smul_add a u v : a • (u + v) = a • u + a • v` (one scalar, a sum of vectors)
- `add_smul a b u : (a + b) • u = a • u + b • u` (a sum of scalars, one vector)

Mathlib proves them once for every [`Module`](Module.md), so they hold in `ℝ × ℝ` and in every real vector space.

**Example.**
```lean
import Mathlib

example (a : ℝ) (u v : ℝ × ℝ) : a • (u + v) = a • u + a • v := smul_add a u v

example {V : Type*} [AddCommGroup V] [Module ℝ V] (a b : ℝ) (u v : V) :
    (a + b) • (u + v) = a • u + a • v + (b • u + b • v) := by
  rw [add_smul, smul_add, smul_add]
```

**Use it when** you expand a scalar multiple of a sum, or a sum of scalars times a vector. With [`rw`](rw.md) `[← add_smul]` you can also go the other way, and collect `a • u + b • u` into `(a + b) • u`.

**Reference.** [Mathlib documentation — `smul_add`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/GroupWithZero/Action/Defs.html#smul_add), [`add_smul`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Module/Defs.html#add_smul)
