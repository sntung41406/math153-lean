# Module 10 - Homomorphism example

## Statement

Let $\phi : \mathbb{Z} \to \mathbb{Z}_2$ be the parity map, which sends $x$ to its class $[x]$. Prove $\phi(x+y) = \phi(x) + \phi(y)$.

## Code

```lean
import Mathlib

example (x y : ℤ) : ((x + y : ℤ) : ZMod 2) = (x : ZMod 2) + (y : ZMod 2) :=
  Int.cast_add x y

example : ((4 : ℤ) : ZMod 2) = 0 := by decide
example : ((5 : ℤ) : ZMod 2) = 1 := by decide
```

## Walkthrough

- **The group $\mathbb{Z}_2$.** [`ZMod 2`](../../../Glossary/ZMod.md) is Mathlib's $\mathbb{Z}_2$. It has exactly two elements, `0` and `1`, which play the roles of the classes $[0]$ (even) and $[1]$ (odd). Its addition follows the table in the note; in particular `1 + 1 = 0`.
- **The parity map is a cast.** The notation `(x : ZMod 2)` turns the integer `x` into an element of `ZMod 2`. This is called a *cast*. It sends `x` to its class: `0` when `x` is even, `1` when `x` is odd. So the cast is the parity map $\phi$. The last two examples check this on numbers: `4` (even) goes to `0`, and `5` (odd) goes to `1`.
- **Preserving the operation.** The first example's left side `((x + y : ℤ) : ZMod 2)` adds in `ℤ` first, then casts: it is $\phi(x + y)$. The right side casts first, then adds in `ZMod 2`: it is $\phi(x) + \phi(y)$.
- [`Int.cast_add`](../../../Glossary/Int.cast_add.md) `m n : ((m + n : ℤ) : R) = m + n` says exactly this for any ring `R`: casting a sum gives the sum of the casts. With `R = ZMod 2`, it is the homomorphism property. This is the same fact as the note's one-line argument: $\phi(x + y) = [x + y] = [x] + [y]$ is the rule for adding classes. The four parity cases of the paper proof are all covered by this one lemma.

## Back-link

- [Module 10 – Groups and Rings](../10-Groups%20and%20Rings.md)
