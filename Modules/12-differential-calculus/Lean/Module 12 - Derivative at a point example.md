# Module 12 - Derivative at a point example

## Statement

Prove $f(x) = x^2$ has derivative $6$ at $x = 3$. Deduce that $f$ is differentiable at $3$, that `deriv f 3 = 6`, and that the difference quotient tends to $6$.

## Code

```lean
import Mathlib

open Filter Topology

theorem sq_hasDerivAt_three : HasDerivAt (fun x : ℝ => x ^ 2) 6 3 := by
  have h := hasDerivAt_pow 2 (3 : ℝ)
  norm_num at h
  exact h

example : DifferentiableAt ℝ (fun x : ℝ => x ^ 2) 3 :=
  sq_hasDerivAt_three.differentiableAt

example : deriv (fun x : ℝ => x ^ 2) 3 = 6 :=
  sq_hasDerivAt_three.deriv

example : Tendsto (slope (fun x : ℝ => x ^ 2) 3) (𝓝[≠] 3) (𝓝 6) :=
  hasDerivAt_iff_tendsto_slope.mp sq_hasDerivAt_three
```

## Walkthrough

- `open Filter Topology` lets us write `Tendsto` and the notation `𝓝` and `𝓝[≠]`, as in the limit example.
- [`HasDerivAt`](../../../Glossary/HasDerivAt.md) `f 6 3` reads "$f$ has derivative $6$ at the point $3$". The arguments come in the order: function, derivative, point. We prove it once, as a [`theorem`](../../../Glossary/theorem.md) named `sq_hasDerivAt_three`, so that the three examples below can use it.
- The proof uses Mathlib's power rule, [`hasDerivAt_pow`](../../../Glossary/hasDerivAt_pow.md): for a natural number $n \ge 1$, the function $x^n$ has derivative $n x^{n-1}$ at every point $x$. (Lean's version also covers `n = 0`: there `n - 1` is subtraction of natural numbers, so `0 - 1 = 0`, and the formula gives `0 * x ^ 0 = 0`, the derivative of the constant $x^0 = 1$.) [`have`](../../../Glossary/have.md) names the case $n = 2$, $x = 3$, so `h : HasDerivAt (fun x => x ^ 2) (↑2 * 3 ^ (2 - 1)) 3`. Here `↑2` is the natural number `2` viewed as a real number.
- The derivative in `h` is written `↑2 * 3 ^ (2 - 1)`, not `6`. [`norm_num`](../../../Glossary/norm_num.md), used as `norm_num at h`, computes it to `6`, and [`exact`](../../../Glossary/exact.md) closes the goal with `h`.
- The next two examples use the one theorem. [`.differentiableAt`](../../../Glossary/HasDerivAt.differentiableAt-deriv.md) turns it into [`DifferentiableAt`](../../../Glossary/DifferentiableAt.md) `ℝ f 3`, which forgets the value $6$ and keeps only "the derivative exists". [`.deriv`](../../../Glossary/HasDerivAt.differentiableAt-deriv.md) turns it into [`deriv`](../../../Glossary/deriv.md) `f 3 = 6`. This equation is safe to use because `HasDerivAt` proves that $6$ is the real derivative, not the default value `0` that `deriv` returns at points where $f$ is not differentiable.
- The last example connects the Lean definition to the hand calculation. [`slope`](../../../Glossary/slope.md) `f 3 t` is the difference quotient $\dfrac{f(t) - f(3)}{t - 3}$, for $t \ne 3$. [`hasDerivAt_iff_tendsto_slope`](../../../Glossary/hasDerivAt_iff_tendsto_slope.md) says that `HasDerivAt f 6 3` holds exactly when this quotient tends to $6$ as $t \to 3$ with $t \ne 3$, over the [punctured neighborhood filter](../../../Glossary/nhds-nhdsWithin.md) `𝓝[≠] 3` from the limit example. Its [`.mp`](../../../Glossary/iff.md) direction (left to right) turns our theorem into this limit statement.
- To compare with the hand proof, set $t = 3 + h$. Then $t \ne 3$ exactly when $h \ne 0$, and for those $t$
  $$\frac{t^2 - 9}{t - 3} = \frac{(3+h)^2 - 9}{h} = 6 + h,$$
  the same quotient as in the main note.

## Back-link

- [Module 12 – Differential Calculus](../12-Differential%20Calculus.md)
