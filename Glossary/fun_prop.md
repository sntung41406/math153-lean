# `fun_prop`

**Meaning.** `fun_prop` proves that a function has a property such as being continuous ([`Continuous`](Continuous-ContinuousAt.md)) or differentiable at a point ([`DifferentiableAt`](DifferentiableAt.md)). It splits the function into simple pieces — the identity `fun x => x`, constants, sums, products, powers — and applies one rule for each piece, such as "a sum of continuous functions is continuous".

**Example.**
```lean
import Mathlib

example : Continuous (fun x : ℝ => x ^ 3 + 2 * x) := by fun_prop

example : DifferentiableAt ℝ (fun x : ℝ => x ^ 3 + 2 * x) 1 := by fun_prop
```

**Use it when** the goal says that a function built from simple pieces is continuous or differentiable, as a polynomial is. It does not compute anything: to find the *value* of a derivative, use a rule such as [`hasDerivAt_pow`](hasDerivAt_pow.md) or [`simp`](simp.md).

**Reference.** [Mathlib documentation — `fun_prop`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/FunProp/Elab.html#Mathlib.Meta.FunProp.funPropTacStx)
