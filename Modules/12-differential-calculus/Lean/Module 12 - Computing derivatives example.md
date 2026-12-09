# Module 12 - Computing derivatives example

## Statement

Compute $\dfrac{d}{dx}[x^5]$ at $x=6$, and $\dfrac{d}{dx}[x^2+x^3]$ at $x=2$, checking that both summands are differentiable before using the sum rule.

## Code

```lean
import Mathlib

example : deriv (fun x : ℝ => x ^ 5) 6 = 5 * 6 ^ 4 := by simp

example : deriv (fun x : ℝ => x ^ 2 + x ^ 3) 2 = 16 := by
  have hf : DifferentiableAt ℝ (fun x : ℝ => x ^ 2) 2 := by fun_prop
  have hg : DifferentiableAt ℝ (fun x : ℝ => x ^ 3) 2 := by fun_prop
  rw [deriv_fun_add hf hg]
  norm_num
```

## Walkthrough

- [`deriv`](../../../Glossary/deriv.md) `f x` is the derivative function `deriv f`, evaluated at `x`. No differentiability proof is needed to *write* it: if `f` isn't differentiable at `x`, then `deriv f x` is defined to be `0`.
- The first example is the power rule: $\frac{d}{dx}x^5 = 5x^4$, so at $x=6$ the value is $5\cdot 6^4$. Mathlib's power rule for `deriv` is a [`simp`](../../../Glossary/simp.md) lemma, so `simp` computes this directly. A power function is differentiable everywhere, so here the default value `0` never comes up.
- The second example uses the sum rule, and makes its hypotheses visible. [`have`](../../../Glossary/have.md) states and proves the two facts the sum rule needs: `hf` says $x^2$ is [`DifferentiableAt`](../../../Glossary/DifferentiableAt.md) `ℝ` at `2`, and `hg` says the same for $x^3$. [`fun_prop`](../../../Glossary/fun_prop.md) proves both, using the same kind of rules as for continuity.
- [`deriv_fun_add`](../../../Glossary/deriv_fun_add.md) `hf hg` is the sum rule: `deriv (fun y => f y + g y) x = deriv f x + deriv g x`. It needs `hf` and `hg` as arguments, so it cannot be used without first checking that both summands are differentiable. [`rw`](../../../Glossary/rw.md) uses it to split the goal into `deriv (fun x => x ^ 2) 2 + deriv (fun x => x ^ 3) 2 = 16`.
- [`norm_num`](../../../Glossary/norm_num.md) finishes: it uses the power rule to compute the two derivatives, $2 \cdot 2 = 4$ and $3 \cdot 2^2 = 12$, and checks $4 + 12 = 16$.
- Mathematics in Lean states the sum rule as `deriv_add`, for the sum `f + g` of two functions. Mathlib has both forms with the same hypotheses: `deriv_add` for `f + g`, and `deriv_fun_add` for a function written as `fun y => f y + g y`, as in our goal.

## Back-link

- [Module 12 – Differential Calculus](../12-Differential%20Calculus.md)
