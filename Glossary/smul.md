# `•` (scalar multiplication)

**Meaning.** `a • v` is the scalar multiple of a vector `v` by a scalar `a`, written $av$ on paper. Lean uses `•` instead of `*` because the two sides have different types: in `(2 : ℝ) • ((1, 3) : ℝ × ℝ)` the scalar is a real number and the vector is a pair. On `ℝ × ℝ`, `•` multiplies each coordinate: `a • (x, y) = (a * x, a * y)`. Type `•` as `\smul`.

**Example.**
```lean
import Mathlib

example : (2 : ℝ) • ((1, 3) : ℝ × ℝ) = ((2, 6) : ℝ × ℝ) := by
  norm_num [Prod.ext_iff]
```

**Use it when** you write a linear combination such as `a • u + b • v`. To compute with specific pairs, split the equation into coordinates with [`Prod.ext_iff`](Prod.ext_iff.md). To reason about any vector space, use the axioms, such as [`smul_add` and `add_smul`](smul_add-add_smul.md).

**Reference.** [Lean documentation — `HSMul`](https://leanprover-community.github.io/mathlib4_docs/Init/Prelude.html#HSMul)
