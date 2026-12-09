# Module 12 - Continuity example

## Statement

Prove $f(x) = x^2$ is continuous everywhere on $\mathbb{R}$, and deduce that it is continuous at $x=3$.

## Code

```lean
import Mathlib

example : Continuous (fun x : ℝ => x ^ 2) := by fun_prop

example : ContinuousAt (fun x : ℝ => x ^ 2) 3 := by
  have h : Continuous (fun x : ℝ => x ^ 2) := by fun_prop
  exact h.continuousAt
```

## Walkthrough

- [`Continuous f`](../../../Glossary/Continuous-ContinuousAt.md) says $f$ is continuous at *every* point; `ContinuousAt f a` says it is continuous at the single point `a`. `ContinuousAt f a` is defined as `Tendsto f (𝓝 a) (𝓝 (f a))`: the limit at `a` equals the value `f a`, with ordinary neighborhoods on both sides.
- [`fun_prop`](../../../Glossary/fun_prop.md) is Mathlib's tactic for goals like "this function is continuous" (and, later, "this function is differentiable"). It splits the function into simple pieces and applies one rule for each piece. Lean writes $x^2$ as the power `x ^ 2`, not as the product `x * x`, so here `fun_prop` uses the continuity rule for powers: a power of a continuous function is continuous, and the identity `fun x => x` is continuous. The hand proof uses $x \cdot x$ and the rule for products instead; both routes give the same result.
- The second example follows the hand proof's "in particular". [`have`](../../../Glossary/have.md) states the global fact as `h`, proved again by `fun_prop`. Then [`h.continuousAt`](../../../Glossary/Continuous-ContinuousAt.md) specializes it to the point `3`: a function continuous everywhere is continuous at each point. [`exact`](../../../Glossary/exact.md) closes the goal with this result.

## Back-link

- [Module 12 – Differential Calculus](../12-Differential%20Calculus.md)
