# Module 9 - Non-transitive relation example

## Statement

Let $x \sim y$ mean $(x-y)^2 \le 1$ on $\mathbb{R}$. Prove $\sim$ is reflexive and symmetric, but neither antisymmetric nor transitive.

## Code

```lean
import Mathlib

example : ∀ x : ℝ, (x - x) ^ 2 ≤ 1 := by
  intro x
  norm_num

example : ∀ x y : ℝ, (x - y) ^ 2 ≤ 1 → (y - x) ^ 2 ≤ 1 := by
  intro x y h
  have : (y - x) ^ 2 = (x - y) ^ 2 := by ring
  rw [this]
  exact h

example : ¬ ∀ x y : ℝ, (x - y) ^ 2 ≤ 1 → (y - x) ^ 2 ≤ 1 → x = y := by
  intro h
  have h11 : (1 : ℝ) = 1.1 := h 1 1.1 (by norm_num) (by norm_num)
  norm_num at h11

example : ¬ ∀ x y z : ℝ, (x - y) ^ 2 ≤ 1 → (y - z) ^ 2 ≤ 1 → (x - z) ^ 2 ≤ 1 := by
  intro h
  have h3 : ((1 : ℝ) - 2.5) ^ 2 ≤ 1 := h 1 1.9 2.5 (by norm_num) (by norm_num)
  norm_num at h3
```

## Walkthrough

- Each property is written out as a [`∀`](../../../Glossary/forall.md) statement, with `x ∼ y` replaced by `(x - y) ^ 2 ≤ 1`. The two negated properties put [`¬`](../../../Glossary/not.md) in front of the whole `∀` statement.
- **Reflexive.** `(x-x)^2 = 0 ≤ 1` always, closed by [`norm_num`](../../../Glossary/norm_num.md).
- **Symmetric.** `(y-x)^2` and `(x-y)^2` are equal by [`ring`](../../../Glossary/ring.md) (squaring erases the sign of the difference), so the hypothesis `h` transfers directly across the [`rw`](../../../Glossary/rw.md).
- **Not antisymmetric.** Assuming `h` for contradiction, we apply it with $x = 1$ and $y = 1.1$. Both premises, `(1 - 1.1)^2 ≤ 1` and `(1.1 - 1)^2 ≤ 1`, are numeric facts that `by norm_num` proves. So `h` gives `h11 : 1 = 1.1`, which `norm_num at h11` recognizes as false.
- **Not transitive.** Assuming `h` for contradiction, we apply it to $1$, $1.9$, $2.5$. The two premises say each consecutive pair is within $1$ of each other, and `by norm_num` proves them. So `h` gives `h3 : (1 - 2.5)^2 ≤ 1`, but $(1-2.5)^2 = 2.25$, which `norm_num` recognizes as false.
- The moral: "close enough" relations are typically reflexive and symmetric for free, but transitivity has to be checked separately — and often fails.

## Back-link

- [Module 9 – Relations](../09-Relations.md)
