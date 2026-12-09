# Module 10 - Zero divisors example

## Statement

Prove $[2]$ and $[5]$ are zero divisors in the ring $\mathbb{Z}_{10}$: both are nonzero, but their product is $0$.

## Code

```lean
import Mathlib

example : (2 : ZMod 10) * 5 = 0 := by decide
example : (2 : ZMod 10) ≠ 0 := by decide
example : (5 : ZMod 10) ≠ 0 := by decide
```

## Walkthrough

- [`ZMod 10`](../../../Glossary/ZMod.md) is Mathlib's $\mathbb{Z}_{10}$, with elements `0`, `1`, …, `9` standing for the classes $[0], [1], \dots, [9]$. So `(2 : ZMod 10)` is the class $[2]$.
- `(2 : ZMod 10) * 5 = 0` is the product check $[2][5] = [10] = [0]$.
- `(2 : ZMod 10) ≠ 0` and `(5 : ZMod 10) ≠ 0` are the two nonzero checks. All three are needed: a zero divisor must be nonzero, so the product check alone does not prove the claim.
- `ZMod 10` has only ten elements, so [`decide`](../../../Glossary/decide.md) can compute each side and compare. Each check is a small closed computation, as on paper.

## Back-link

- [Module 10 – Groups and Rings](../10-Groups%20and%20Rings.md)
