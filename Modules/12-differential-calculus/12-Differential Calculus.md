# Module 12 – Differential Calculus

> **Scope note:** Topology and the general Banach-space/Fréchet treatment were dropped from the syllabus as out of reach for a first-year audience. This note stays in the elementary single-variable case (real-valued functions of a real variable) covered in the first section of Mathematics in Lean's Differential Calculus chapter; it does not introduce the general normed-space material that depends on Topology.

## Learning goals

By the end of this lecture, you can:
- State the $\varepsilon$–$\delta$ definition of a limit, prove a simple limit by choosing $\delta$, and read the Lean form of a limit, `Tendsto f (𝓝[≠] a) (𝓝 L)`.
- Explain continuity at a point as "the limit equals the value", and get continuity at one point from continuity everywhere.
- Compute a derivative from the difference quotient, and tell apart `HasDerivAt`, `DifferentiableAt` and `deriv` in Lean.
- Apply the sum rule for derivatives, and explain why it needs both summands to be differentiable.

## Motivation

"Getting arbitrarily close" is intuitive on paper but needs a precise meaning before Lean can check anything about it. This lecture follows one path: **limit → continuity → derivative at a point → derivative function**. Limits pin down "arbitrarily close". Continuity and the derivative are then two specific things built out of limits: continuity says a function doesn't jump, and the derivative says how fast it changes. Mathlib proves the rules for derivatives once, so computing a derivative becomes almost as mechanical as algebra.

## Definition

### Limits

Let $f$ be a function defined at every point near $a$, except possibly at $a$ itself. We say $f(x) \to L$ as $x \to a$ (the **limit** of $f$ at $a$ is $L$) when:

> for every $\varepsilon > 0$ there is a $\delta > 0$ such that $|f(x) - L| < \varepsilon$ for every $x$ with $0 < |x - a| < \delta$.

Here $\varepsilon$ says how close the output must be to $L$, and $\delta$ says how close the input must be to $a$ to guarantee that. The condition $0 < |x - a|$ means $x \ne a$: the limit only looks at inputs *near* $a$, never at $a$ itself. So the value $f(a)$ does not matter, and $f$ need not even be defined at $a$. A set of inputs $0 < |x-a| < \delta$ is called a **punctured** interval around $a$: an interval with its center removed.

**Example.** Show that $2x+1 \to 7$ as $x \to 3$.

**Proof.** Let $\varepsilon > 0$, and choose $\delta = \varepsilon/2$. If $0 < |x - 3| < \delta$, then
$$|(2x+1) - 7| = |2x - 6| = 2|x-3| < 2\delta = \varepsilon.$$
So $|(2x+1) - 7| < \varepsilon$, as required. (To find $\delta$, start from the end: $|(2x+1)-7| = 2|x-3|$, and this is less than $\varepsilon$ exactly when $|x-3| < \varepsilon/2$.)

**Limits in Lean.** Mathlib does not write out $\varepsilon$ and $\delta$ each time. Instead, it describes "inputs close to $a$" with a **neighborhood filter**. For real numbers, it is enough to think of it this way:

- `𝓝 a` (Lean name `nhds a`) stands for "all $x$ close to $a$". A property holds for all $x$ in `𝓝 a` when there is a $\delta > 0$ such that it holds for every $x$ with $|x - a| < \delta$.
- `𝓝[≠] a` stands for "all $x$ close to $a$, except $a$ itself". The same, but only for $x$ with $0 < |x - a| < \delta$: a punctured interval.

The statement `Tendsto f (𝓝[≠] a) (𝓝 L)` then reads: for every $\varepsilon$-interval around $L$, every $x$ in some punctured $\delta$-interval around $a$ has $f(x)$ in that $\varepsilon$-interval. This is the definition above. The input uses the punctured filter `𝓝[≠] a`, because a limit ignores $x = a$. The output uses the ordinary filter `𝓝 L`, because $f(x)$ is allowed to equal $L$.

The Lean proof of the example does not construct $\delta$. It uses a fact from the next subsection: a continuous function approaches its value at the point.

See this proof formalized in Lean: [Module 12 - Limit example](Lean/Module%2012%20-%20Limit%20example.md)

### Continuity

$f$ is **continuous at $a$** when its limit there equals its value: $\displaystyle\lim_{x\to a} f(x) = f(a)$. Written out:

> for every $\varepsilon > 0$ there is a $\delta > 0$ such that $|f(x) - f(a)| < \varepsilon$ for every $x$ with $|x - a| < \delta$.

Here we do not need to exclude $x = a$, because at $x = a$ the distance $|f(a) - f(a)|$ is $0$. So continuity uses ordinary neighborhoods on both sides: in Lean, $f$ is continuous at $a$ when `Tendsto f (𝓝 a) (𝓝 (f a))`. Informally, the graph has no jump, hole, or break at $a$. $f$ is **continuous** (everywhere) when it is continuous at every point.

This explains the Lean proof of the limit example. $f(x) = 2x+1$ is continuous, so $f(x) \to f(3) = 7$ for all $x$ near $3$. In particular this holds for all $x$ near $3$ with $x \ne 3$, which is the limit statement.

**Example.** Show that $f(x) = x^2$ is continuous everywhere, and in particular at $x = 3$.

**Proof.** We use two standard facts about continuity:

1. The identity function $x \mapsto x$ is continuous at every point: given $\varepsilon > 0$, take $\delta = \varepsilon$.
2. If two functions are continuous at $a$, then so is their product.

Since $x^2 = x \cdot x$ is the product of two copies of the identity function, fact 2 shows that $x^2$ is continuous at every point $a$. In particular it is continuous at $3$, so $x^2 \to 9$ as $x \to 3$.

The same argument, together with the fact that sums of continuous functions are continuous, shows that every polynomial is continuous everywhere.

See this proof formalized in Lean: [Module 12 - Continuity example](Lean/Module%2012%20-%20Continuity%20example.md)

### The derivative at a point

The **derivative** of $f$ at $a$ is the limit of the difference quotient,
$$f'(a) = \lim_{h\to 0} \frac{f(a+h)-f(a)}{h},$$
when this limit exists. It is the slope of the graph at $a$: the instantaneous rate of change of $f$. If the limit exists, $f$ is **differentiable at $a$**. The quotient is not defined at $h = 0$, so this is a limit where the excluded point really matters: it uses a punctured interval around $0$.

**Example.** Show that $f(x) = x^2$ has derivative $6$ at $x = 3$.

**Proof.** For $h \ne 0$,
$$\frac{(3+h)^2 - 3^2}{h} = \frac{9 + 6h + h^2 - 9}{h} = \frac{6h + h^2}{h} = 6 + h.$$
As $h \to 0$, $6 + h \to 6$: given $\varepsilon > 0$, take $\delta = \varepsilon$, since $|(6+h) - 6| = |h| < \varepsilon$ whenever $0 < |h| < \delta$. So $f'(3) = 6$.

Lean has three different ways to talk about this result:

- `HasDerivAt f 6 3` says "$f$ has derivative $6$ at $3$". It states both that the limit exists and what its value is.
- `DifferentiableAt ℝ f 3` says "$f$ is differentiable at $3$". It states that the limit exists, without naming its value. The `ℝ` says we mean differentiable as a function of a real variable.
- `deriv f 3` is a number: the derivative of $f$ at $3$. Lean defines `deriv f a` for *every* function and every point. It equals the derivative when $f$ is differentiable at $a$, and it is $0$ when $f$ is not.

One `HasDerivAt` proof gives the other two facts: $f$ is differentiable at $3$, and `deriv f 3 = 6`. The other direction can fail: `deriv f a = 0` alone does not tell you that $f$ is differentiable at $a$, because $0$ is also the default value.

See this proof formalized in Lean: [Module 12 - Derivative at a point example](Lean/Module%2012%20-%20Derivative%20at%20a%20point%20example.md)

**Further reading: the sine function.** The same three ideas apply to functions whose derivatives you know from calculus. Since $\sin' = \cos$, the sine function has derivative $\cos 0 = 1$ at $0$. Mathematics in Lean, Section 12.1, opens with this example in Lean: Mathlib proves $\sin' = \cos$ once, and the example simplifies $\cos 0$ to $1$.

### The derivative function and the sum rule

Letting the point vary gives the **derivative function** $f'$, with $f'(x)$ the derivative of $f$ at $x$. In Lean this is `deriv f`, a function from `ℝ` to `ℝ`. The familiar differentiation rules are proved once in Mathlib and then applied. Two of them are:

- **Power rule.** For every natural number $n \ge 1$, the function $x^n$ is differentiable everywhere, with derivative $n x^{n-1}$. For $n = 0$, the function $x^0 = 1$ is constant, with derivative $0$.
- **Sum rule.** *If* $f$ and $g$ are both differentiable at $a$, then $f + g$ is differentiable at $a$ and $(f+g)'(a) = f'(a) + g'(a)$.

The sum rule has a hypothesis: both summands must be differentiable at the point. The Common pitfalls section shows what goes wrong without it.

**Example.** Show that $\dfrac{d}{dx}\!\left[x^5\right] = 5 \cdot 6^4$ at $x=6$, and $\dfrac{d}{dx}\!\left[x^2+x^3\right] = 16$ at $x=2$.

**Proof.** By the power rule, $\frac{d}{dx}x^5 = 5x^4$, which is $5\cdot 6^4$ at $x=6$.

For the sum, first check the hypothesis of the sum rule. By the power rule, $x^2$ is differentiable at $2$ with derivative $2 \cdot 2 = 4$, and $x^3$ is differentiable at $2$ with derivative $3 \cdot 2^2 = 12$. Since both summands are differentiable at $2$, the sum rule applies: the derivative of $x^2 + x^3$ at $2$ is $4 + 12 = 16$.

See this proof formalized in Lean: [Module 12 - Computing derivatives example](Lean/Module%2012%20-%20Computing%20derivatives%20example.md)

## Common pitfalls

- **Confusing "continuous" with "differentiable."** Every differentiable function is continuous, but not the reverse — $|x|$ is continuous everywhere yet has no derivative at $0$ (the graph has a sharp corner, so no single "slope" fits there).
- **Forgetting `deriv` defaults to $0$, and dropping the sum rule's hypotheses.** `deriv f x = 0` doesn't necessarily mean $f$'s slope is zero at $x$ — it might mean $f$ has no derivative there at all. This also shows why the sum rule needs both summands to be differentiable. Take $f(x) = |x| + x$ at $0$. Its difference quotient is
  $$\frac{f(0+h) - f(0)}{h} = \frac{|h| + h}{h} = \begin{cases} 0 & \text{if } h < 0, \\ 2 & \text{if } h > 0. \end{cases}$$
  So the slope is $0$ from the left and $2$ from the right. No single number is approached, so $f$ is not differentiable at $0$, and Lean's `deriv f 0` is $0$. Now add the values that `deriv` reports for the two summands separately: $|x|$ is not differentiable at $0$, so `deriv` gives $0$ for it, while $x$ has derivative $1$. Their sum is $0 + 1 = 1 \ne 0$. The sum rule fails here because one summand, $|x|$, is not differentiable at $0$. Always pair a `deriv` computation with a differentiability fact when the distinction matters.
- **Treating a limit statement as automatically true.** $f(x) \to L$ as $x\to a$ is a real claim that can fail — e.g. $\frac{1}{x}$ has no limit as $x \to 0$, since it grows without bound on one side and without bound (negatively) on the other.
- **Assuming pointwise facts extend to a whole interval for free.** Knowing $f$ is differentiable *at* a specific point says nothing about nearby points; theorems like the Mean Value Theorem (out of scope here, but worth knowing exists) need differentiability on a whole interval, not just isolated points.

## References

- Avigad, Jeremy, Patrick Massot, et al. *Mathematics in Lean*, Chapter 12: Differential Calculus, Section 12.1 (Elementary Differential Calculus). <https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html> — the source for the difference between `HasDerivAt`, `DifferentiableAt` and `deriv`, for the default value of `deriv`, and for the sum rule's differentiability hypotheses. This note skips the section's local extrema, Rolle's theorem and Mean Value Theorem, and all of Section 12.2 (normed spaces, continuous linear maps, Fréchet differentiability), as out of scope per the syllabus scope note above.
- OpenStax. *Calculus Volume 1*. <https://openstax.org/details/books/calculus-volume-1> — a free undergraduate textbook; Chapters 2–3 cover limits (including the $\varepsilon$–$\delta$ definition), continuity, and derivatives at the level of this lecture.
