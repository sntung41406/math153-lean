# Module 10 – Groups and Rings

## Learning goals

By the end of this lecture, you can:
- State the group axioms, check them for a concrete operation such as $(\mathbb{Z}, +)$, and show that a group like $S_3$ is not abelian.
- Derive simple consequences of the group axioms directly — e.g. that $(ab)^{-1} = b^{-1}a^{-1}$ — using only the axioms, not familiar number facts.
- Check that a subset is a subgroup and that a map is a homomorphism, including the parity map $\mathbb{Z} \to \mathbb{Z}_2$.
- Define a ring, compute in $\mathbb{Z}_n$, and tell apart elements with no multiplicative inverse from zero divisors.

## Motivation

Addition of integers, composition of symmetries, and multiplication of nonzero rationals feel like completely different operations, yet proofs about them keep rediscovering the same handful of facts (there's an identity, everything has an inverse, order of operations doesn't matter for grouping). A **group** names exactly the axioms that make those facts true, so a single proof about *any* group applies to integers, symmetries, and rotations all at once. Rings extend the idea to structures with two operations, like $\mathbb{Z}$'s addition and multiplication together.

## Definition

### Groups

A **group** is a set $G$ with an operation $\circ$ satisfying:

- **Closure**: $x, y \in G \implies x \circ y \in G$
- **Associativity**: $(x \circ y) \circ z = x \circ (y \circ z)$
- **Identity**: there is $e \in G$ with $x \circ e = e \circ x = x$ for all $x$
- **Inverses**: every $x \in G$ has $x^{-1} \in G$ with $x \circ x^{-1} = x^{-1} \circ x = e$

A group is **abelian** (or commutative) if additionally $x \circ y = y \circ x$ for all $x,y$; otherwise it's non-abelian, meaning *order matters*.

**Example.** Show that the integers under addition, $(\mathbb{Z}, +)$, form an abelian group.

**Proof.** We check the four axioms, and then commutativity.

- **Closure.** The sum of two integers is an integer.
- **Associativity.** $(a + b) + c = a + (b + c)$ for all integers $a, b, c$.
- **Identity.** $e = 0$ works: $a + 0 = 0 + a = a$.
- **Inverses.** The inverse of $a$ is $-a$: $a + (-a) = (-a) + a = 0$.
- **Commutativity.** $a + b = b + a$, so the group is abelian.

When the operation is $+$, we use **additive notation**: we write $x + y$ for $x \circ y$, $0$ for the identity, and $-x$ for the inverse of $x$. Additive notation is normally used only for abelian groups. For a general group, we write $xy$ (or $x \cdot y$) for $x \circ y$, $e$ or $1$ for the identity, and $x^{-1}$ for the inverse.

See this proof formalized in Lean: [Module 10 - Integer addition group example](Lean/Module%2010%20-%20Integer%20addition%20group%20example.md)

Not every group is abelian. Label the corners of an equilateral triangle $1, 2, 3$. A symmetry of the triangle moves the corners onto corners, so it is described by where it sends the labels $1, 2, 3$. There are 6 symmetries: the do-nothing symmetry $e$, two rotations, and three reflections. They form a group $S_3$ under composition. We write $(1\,2)$ for the reflection that swaps $1$ and $2$ and fixes $3$, and $(2\,3)$ for the reflection that swaps $2$ and $3$ and fixes $1$.

In a composition $\sigma \circ \tau$, the **rightmost symmetry acts first**: $(\sigma \circ \tau)(x) = \sigma(\tau(x))$, as for composition of functions.

**Example.** Show that $(1\,2) \circ (2\,3) \neq (2\,3) \circ (1\,2)$, so $S_3$ is not abelian.

**Proof.** Two symmetries are equal only if they send every corner to the same place, so it is enough to find one corner where they differ. Follow corner $1$.

- In $(1\,2) \circ (2\,3)$, first $(2\,3)$ sends $1$ to $1$, then $(1\,2)$ sends $1$ to $2$. So the composite sends $1$ to $2$.
- In $(2\,3) \circ (1\,2)$, first $(1\,2)$ sends $1$ to $2$, then $(2\,3)$ sends $2$ to $3$. So the composite sends $1$ to $3$.

The two composites send corner $1$ to different places, so they are different symmetries. Following the other corners in the same way shows that $(1\,2) \circ (2\,3)$ is the rotation $1 \mapsto 2 \mapsto 3 \mapsto 1$, while $(2\,3) \circ (1\,2)$ is the opposite rotation $1 \mapsto 3 \mapsto 2 \mapsto 1$.

See this proof formalized in Lean: [Module 10 - Non-abelian group example](Lean/Module%2010%20-%20Non-abelian%20group%20example.md)

### Consequences of the axioms

The four axioms do not decide everything about a particular group: $(\mathbb{Z}, +)$ is abelian and $S_3$ is not. But a fact proved from *just those four axioms* holds in every group at once — no extra assumptions about numbers or symmetries needed. We write the group operation as $ab$ and the identity as $e$.

**Theorem.** In any group, if $ab = e$, then $b = a^{-1}$. In words: a right inverse of $a$ must be the inverse $a^{-1}$.

**Proof.** Using the identity, inverse, and associativity axioms, and then $ab = e$:
$$b = eb = (a^{-1}a)b = a^{-1}(ab) = a^{-1}e = a^{-1}.$$

**Example.** Show that in any group, $(ab)^{-1} = b^{-1}a^{-1}$ (the "socks and shoes" property — undoing $a$ then $b$ means undoing $b$ first, then $a$).

**Proof.** We show $(ab)(b^{-1}a^{-1}) = e$, one axiom per step:

$$\begin{aligned}
(ab)(b^{-1}a^{-1}) &= a(bb^{-1})a^{-1} && \text{associativity (regroup the brackets)} \\
&= a\,e\,a^{-1} && \text{inverses: } bb^{-1} = e \\
&= aa^{-1} && \text{identity: } ae = a \\
&= e && \text{inverses: } aa^{-1} = e
\end{aligned}$$

So $b^{-1}a^{-1}$ is a right inverse of $ab$. By the theorem above, applied to the element $ab$, it is the inverse: $(ab)^{-1} = b^{-1}a^{-1}$.

See this proof formalized in Lean: [Module 10 - Inverse of a product example](Lean/Module%2010%20-%20Inverse%20of%20a%20product%20example.md)

### Subgroups

A nonempty subset $H \subseteq G$ is a **subgroup** if it's itself a group under $G$'s operation — equivalently, if it contains the identity and is closed under both the operation and taking inverses.

The short list of conditions is enough because associativity comes for free. It holds for *all* elements of $G$, so in particular it holds for the elements of $H$.

**Example.** Show the even integers form a subgroup of $(\mathbb{Z}, +)$.

**Proof.** Recall from Module 3 that $a$ is even when $a = 2j$ for some integer $j$; we call $j$ a witness. We check each condition by giving a witness.

- **Identity.** $0 = 2 \cdot 0$, so $0$ is even, with witness $0$.
- **Closure.** If $a = 2j$ and $b = 2k$, then $a + b = 2(j + k)$, so $a + b$ is even, with witness $j + k$.
- **Inverses.** If $a = 2k$, then $-a = 2(-k)$, so $-a$ is even, with witness $-k$.
- **Associativity.** $(a + b) + c = a + (b + c)$ holds for all integers, so it holds for even integers.

See this proof formalized in Lean: [Module 10 - Subgroup example](Lean/Module%2010%20-%20Subgroup%20example.md)

### Homomorphisms

Given groups $(G,\diamond)$ and $(H,\circ)$, a map $\phi : G \to H$ is a **homomorphism** if it preserves the operation: $\phi(x \diamond y) = \phi(x) \circ \phi(y)$ for all $x,y$. A homomorphism lets you study $G$'s structure by transporting it into $H$.

To give an example, we need a second group. Fix a positive integer $n$. Recall from Module 9 that congruence modulo $n$ splits $\mathbb{Z}$ into $n$ classes $[0], [1], \dots, [n-1]$. Write $\mathbb{Z}_n$ for the set of these classes. We add two classes by adding representatives:
$$[a] + [b] = [a + b].$$

This rule does not depend on which representatives we pick. Suppose $[a] = [a']$ and $[b] = [b']$. By Module 9, $[a] = [a']$ means $a \equiv a'$, and $[b] = [b']$ means $b \equiv b' \pmod n$. By Module 3, congruence is preserved by addition, so $a + b \equiv a' + b' \pmod n$. So $[a + b] = [a' + b']$: both choices give the same class.

For $n = 2$ there are two classes: $[0]$, the even integers, and $[1]$, the odd integers. We write them as $0$ and $1$. The addition table of $\mathbb{Z}_2$ is
$$0 + 0 = 0, \quad 0 + 1 = 1, \quad 1 + 0 = 1, \quad 1 + 1 = 0,$$
where the last entry is $[1] + [1] = [2] = [0]$. $(\mathbb{Z}_2, +)$ is a group: $0$ is the identity, each element is its own inverse, and associativity comes from $\mathbb{Z}$, since $([a] + [b]) + [c] = [(a + b) + c] = [a + (b + c)] = [a] + ([b] + [c])$.

**Example.** Define $\phi : \mathbb{Z} \to \mathbb{Z}_2$ by $\phi(x) = 0$ if $x$ is even, $1$ if $x$ is odd (the parity map). Show $\phi(x+y) = \phi(x) + \phi(y)$.

**Proof.** There are four cases, depending on the parity of $x$ and $y$.

- **$x$ even, $y$ even.** $x + y$ is even, so $\phi(x + y) = 0$. Also $\phi(x) + \phi(y) = 0 + 0 = 0$.
- **$x$ odd, $y$ odd.** $x + y$ is even, so $\phi(x + y) = 0$. Also $\phi(x) + \phi(y) = 1 + 1 = 0$.
- **$x$ even, $y$ odd.** $x + y$ is odd, so $\phi(x + y) = 1$. Also $\phi(x) + \phi(y) = 0 + 1 = 1$.
- **$x$ odd, $y$ even.** $x + y$ is odd, so $\phi(x + y) = 1$. Also $\phi(x) + \phi(y) = 1 + 0 = 1$.

The two sides agree in every case. Another way to see this: $\phi(x)$ is the class $[x]$, so $\phi(x + y) = [x + y] = [x] + [y] = \phi(x) + \phi(y)$ is exactly the rule for adding classes.

The integers that $\phi$ sends to $0$ form the **kernel** of $\phi$. Here they are exactly the even integers — the subgroup from the previous example.

See this proof formalized in Lean: [Module 10 - Homomorphism example](Lean/Module%2010%20-%20Homomorphism%20example.md)

### Rings

A **ring** is a set $R$ with two operations, $+$ and $\cdot$, such that:

- $(R, +)$ is an abelian group, with identity $0$;
- multiplication is associative: $(ab)c = a(bc)$;
- multiplication distributes over addition on both sides: $a(b + c) = ab + ac$ and $(a + b)c = ac + bc$;
- there is a multiplicative identity $1$, with $1a = a1 = a$.

Unlike a group, elements of a ring need *not* have multiplicative inverses.

**Example.** Show that $\mathbb{Z}$, with the usual $+$ and $\cdot$, is a ring.

**Proof.** $(\mathbb{Z}, +)$ is an abelian group with identity $0$, by the first example of this module. Multiplication of integers is associative, and both distributive laws hold; for instance, $2(3 + 4) = 14 = 2 \cdot 3 + 2 \cdot 4$ and $(2 + 3) \cdot 4 = 20 = 2 \cdot 4 + 3 \cdot 4$. The integer $1$ is the multiplicative identity, since $1 \cdot a = a \cdot 1 = a$. So $0$ is the identity for $+$, and $1$ is the identity for $\cdot$.

In a ring, two nonzero elements can multiply to $0$. If $a \neq 0$ and $b \neq 0$ but $ab = 0$, then $a$ and $b$ are **zero divisors**. To see an example, we multiply classes in $\mathbb{Z}_n$ by multiplying representatives:
$$[a][b] = [ab].$$
This rule does not depend on the representatives either. If $[a] = [a']$ and $[b] = [b']$, then $a \equiv a'$ and $b \equiv b' \pmod n$, and by Module 3, congruence is preserved by multiplication, so $ab \equiv a'b' \pmod n$ and $[ab] = [a'b']$. With this multiplication, and the addition from the previous section, $\mathbb{Z}_n$ is a ring. Each ring law passes from $\mathbb{Z}$ to the classes in the same way as associativity of $+$ did for $\mathbb{Z}_2$: compute both sides with representatives and use the law in $\mathbb{Z}$. For example, the first distributive law holds because
$$[a]\,([b] + [c]) = [a(b + c)] = [ab + ac] = [a][b] + [a][c].$$
The identity for $+$ is $[0]$, the inverse of $[a]$ is $[-a]$, and the identity for $\cdot$ is $[1]$.

**Example.** Show that $[2]$ and $[5]$ are zero divisors in $\mathbb{Z}_{10}$.

**Proof.** $[2] \neq [0]$, since $2 - 0 = 2$ is not a multiple of $10$. In the same way, $[5] \neq [0]$. But $[2][5] = [10] = [0]$, since $10 - 0 = 10 \cdot 1$. So $[2]$ and $[5]$ are nonzero, and their product is $0$.

See this proof formalized in Lean: [Module 10 - Zero divisors example](Lean/Module%2010%20-%20Zero%20divisors%20example.md)

An element $a$ of a ring has a **multiplicative inverse** if $ab = ba = 1$ for some $b$. Having no multiplicative inverse and being a zero divisor are different properties.

**Example.** Show that $2 \in \mathbb{Z}$ has no multiplicative inverse in $\mathbb{Z}$, but is not a zero divisor.

**Proof.**

- **No inverse.** For every integer $b$, $2b$ is even, so $2b \neq 1$.
- **Not a zero divisor.** Let $b$ be a nonzero integer. Then $|2b| = 2|b| \geq 2$, so $2b \neq 0$. So no nonzero $b$ gives $2b = 0$.

## Common pitfalls

- **Assuming every group is abelian.** Number systems under $+$ or $\times$ are abelian, but most groups built from symmetries or permutations (like $S_3$) are not — always check both orders before assuming $xy=yx$.
- **Forgetting inverses have to be checked, not assumed.** A subset closed under the operation isn't automatically a subgroup — $(\mathbb{N}, +)$ is closed under addition but isn't a group, since positive integers have no additive inverse in $\mathbb{N}$.
- **Confusing "has no inverse" with "is a zero divisor."** In $\mathbb{Z}_{10}$, $[2]$ has no multiplicative inverse *and* is a zero divisor, but these are different properties in general. In $\mathbb{Z}$, the element $2$ has no multiplicative inverse but is not a zero divisor (see the last example of the Rings section).
- **Expecting $\phi(x \diamond y) = \phi(x) \circ \phi(y)$ to hold for an arbitrary map.** Being a homomorphism is a real constraint, not automatic — most maps between two groups do *not* preserve the operation.

## References

- Meyer, David. *A Few Notes on Group, Ring and Field Theory*, Sections 2 (Definitions: the symmetries of a triangle), 6 (Group Homomorphism: the parity map) and 8 (Rings, Ideals and Homomorphisms: zero divisors in $\mathbb{Z}_{10}$). <https://davidmeyer.github.io/qc/groups.pdf>
- Avigad, Jeremy, Patrick Massot, et al. *Mathematics in Lean*, Sections 9.1.2 (Groups and their morphisms), 9.1.3 (Subgroups), 9.1.4 (Concrete groups) and 9.2.1 (Rings, their units, morphisms and subrings). These sections show how Mathlib packages groups, subgroups, and rings as bundled structures; this module checks the same conditions directly. <https://leanprover-community.github.io/mathematics_in_lean/C09_Groups_and_Rings.html>
