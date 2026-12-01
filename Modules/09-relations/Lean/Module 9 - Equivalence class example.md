# Module 9 - Equivalence class example

## Statement

Prove $\{x \in \mathbb{Z} \mid 1 \equiv x \pmod 3\} = \{x \in \mathbb{Z} \mid 4 \equiv x \pmod 3\}$, i.e. $[1] = [4]$ for congruence mod $3$.

## Code

```lean
import Mathlib

example : {x : ℤ | 1 ≡ x [ZMOD 3]} = {x : ℤ | 4 ≡ x [ZMOD 3]} := by
  have h14 : (1 : ℤ) ≡ 4 [ZMOD 3] := by
    show (1 : ℤ) % 3 = 4 % 3
    norm_num
  ext x
  constructor
  · intro hx
    exact h14.symm.trans hx
  · intro hx
    exact h14.trans hx
```

## Walkthrough

- The two sets follow the note's convention $[a] = \{x \mid a \sim x\}$: the representative comes first, so $[1]$ is `{x : ℤ | 1 ≡ x [ZMOD 3]}`.
- `h14` records the key fact that links the two classes: $1 \equiv 4 \pmod 3$ (both leave remainder $1$). [`Int.ModEq n a b`](../../../Glossary/Int.ModEq.md) is defined as `a % n = b % n`, so [`show`](../../../Glossary/show.md) restates the goal in that unfolded form for [`norm_num`](../../../Glossary/norm_num.md) to check.
- [`ext`](../../../Glossary/ext.md) `x` reduces the set equality to an iff: `1 ≡ x [ZMOD 3] ↔ 4 ≡ x [ZMOD 3]`, and [`constructor`](../../../Glossary/constructor.md) splits it into two directions.
- Forward: given `hx : 1 ≡ x [ZMOD 3]`, the chain starts with `h14.symm : 4 ≡ 1 [ZMOD 3]`, and [`.trans`](../../../Glossary/Int.ModEq.refl-symm-trans.md) `hx` continues it to `4 ≡ x [ZMOD 3]`.
- Backward: given `hx : 4 ≡ x [ZMOD 3]`, the chain starts with `h14 : 1 ≡ 4 [ZMOD 3]`, and `.trans hx` gives `1 ≡ x [ZMOD 3]`.
- This is the general pattern for equivalence classes: to show $[a] = [b]$, it's enough to show $a \sim b$ and then let symmetry and transitivity do the rest. The next example proves this for every equivalence relation.

## Back-link

- [Module 9 – Relations](../09-Relations.md)
